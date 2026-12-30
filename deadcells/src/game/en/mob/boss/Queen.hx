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

enum __ClosureCtx_15065 {
    Ctx(arg0: Array<Float>, arg1: en.mob.boss.Queen);
}

enum __ClosureCtx_15071 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: Array<Float>, arg3: Float, arg4: en.mob.boss.Queen, arg5: (Void -> { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }));
}

enum __ClosureCtx_15078 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.boss.Queen);
}

enum __ClosureCtx_15081 {
    Ctx(arg0: en.mob.boss.Queen, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_15090 {
    Ctx(arg0: en.mob.boss.Queen, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: Array<Dynamic>);
}

enum __ClosureCtx_15097 {
    Ctx(arg0: en.mob.boss.Queen, arg1: Array<Dynamic>, arg2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_15102 {
    Ctx(arg0: en.mob.boss.Queen, arg1: Array<Dynamic>);
}

enum __ClosureCtx_15105 {
    Ctx(arg0: en.mob.boss.Queen, arg1: Float);
}

enum __ClosureCtx_15122 {
    Ctx(arg0: en.mob.boss.Queen, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: ((Int) -> Bool));
}

enum __ClosureCtx_15132 {
    Ctx(arg0: String, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.Queen);
}

enum __ClosureCtx_15135 {
    Ctx(arg0: Array<Int>, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.mob.boss.Queen);
}

enum __ClosureCtx_15164 {
    Ctx(arg0: tool.InventItem, arg1: en.mob.boss.Queen);
}

enum __ClosureCtx_15166 {
    Ctx(arg0: (((Void -> Void)) -> Void), arg1: en.mob.boss.Queen);
}

class Queen extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Queen);
    public static var __eclids: Array<Int> = [53828, 44161, 32068, 38538];

    public var middlePoint: tool.CPoint;
    public var attackDealtMemory: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
    public var attackReceivedMemory: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
    public var initialAttackDone: Bool;
    public var nbQuickStrike: Int;
    public var nbCombo: Int;
    public var nbTeleport: Int;
    public var comboEnderDone: Bool;
    public var shieldAnnoyanceLevel: Int;
    public var attackChain: Array<tool.skill.OldMobSkill>;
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
    public var preventFallingFromBump: Bool;
    public var firewaveAtk: tool.skill.OldMobSkill;
    public var lungeAttack: tool.skill.OldMobSkill;
    public var lungeAttackArea: tool.Area;
    public var comboAttack: tool.skill.OldMobSkill;
    public var overshieldAttack: tool.skill.OldMobSkill;
    public var grabAttack: tool.skill.OldMobSkill;
    public var throwHeroSkill: OldSkill;
    public var shockWaveAtk: tool.skill.OldMobSkill;
    public var tauntAtk: tool.skill.OldMobSkill;
    public var grabbedHero: en.Hero;
    public var backDashSkill: tool.skill.OldMobSkill;
    public var repelBulletSkill: tool.skill.OldMobSkill;
    public var repelBulletSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var parrySkill: OldSkill;
    public var parrySkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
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
    public var jumpSpeed: Float;
    public var lastCutReady: Bool;
    public var safeSpot: { var centerX: Float; var centerY: Float; };
    public var headPool: ParticlePool;
    public var headNormalSb: HSpriteBatch;
    public var headAddSb: HSpriteBatch;
    public var headBlack: Int;
    public var eye: HSprite;
    public var eyeLeft: HSprite;
    public var eyeRight: HSprite;
    public var eyeDir: Float;
    public var lastHeadPos: tool.FPoint;
    public var eyeOffsetX: Float;
    public var eyeOffsetY: Float;
    public var bossRushModifiers: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; };
    public var ambiantChannel: hxd.snd.Channel;
    public var registeredFx: Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>;
    public var isAntiShieldCombo: Bool;
    public var isInPlaceForCutScreen: Bool;
    public var focusedActive: en.Active;
    public var focusedGrenade: en.Grenade;
    public var focusedPet: Entity;
    public var delayedBreachFrom: tool.atk.AttackData;
    public var sbQueenFx: HSpriteBatch;
    public var lastChargeRatio: Float;
    public var lastHandX: Float;
    public var lastHandY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastHandY = -1.0;
        this.lastHandX = -1.0;
        this.lastChargeRatio = 0.0;
        this.delayedBreachFrom = null;
        this.isInPlaceForCutScreen = false;
        this.isAntiShieldCombo = false;
        this.registeredFx = ([] : Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>);
        this.eyeOffsetY = 0.0;
        this.eyeOffsetX = 0.0;
        this.jumpSpeed = 1.0;
        this.grabbedHero = null;
        this.preventFallingFromBump = false;
        this.attackChain = ([] : Array<tool.skill.OldMobSkill>);
        super(lvl, x, y, "Queen", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 26.400000000000002;
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        this.offsetCamY = -50;
        this.allowHitOverlapAnims = false;
        this.bossRushModifiers = { enabled: false, sliceOnEverySwordHit: false, slicePhaseCdMul: 1.0, sliceDamageMul: 0.5, invincibilityOnSlicePhase: false };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Queen {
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
                var var9: Float = 1.0 - step;
                return var9 * var9 * var9 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.33 + 3.0 * (step * step) * (1.0 - step) * 1.33 + step * step * step * 0.0;
            case TLoopEaseIn:
                var var34: Float = 1.0 - step;
                return var34 * var34 * var34 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 2.25 + step * step * step * 0.0;
            case TLoopEaseOut:
                var var63: Float = 1.0 - step;
                return var63 * var63 * var63 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.25 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step * 0.0;
            case TEase:
                var var92: Float = 1.0 - step;
                return var92 * var92 * var92 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TEaseIn:
                var var117: Float = 1.0 - step;
                return var117 * var117 * var117 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.5 + step * step * step;
            case TEaseOut:
                var var144: Float = 1.0 - step;
                return var144 * var144 * var144 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.5 + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TBurn:
                var var169: Float = 1.0 - step;
                return var169 * var169 * var169 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step;
            case TBurnIn:
                var var194: Float = 1.0 - step;
                return var194 * var194 * var194 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TBurnOut:
                var var217: Float = 1.0 - step;
                return var217 * var217 * var217 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step;
            case TZigZag:
                var var244: Float = 1.0 - step;
                return var244 * var244 * var244 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.5 + 3.0 * (step * step) * (1.0 - step) * -1.5 + step * step * step;
            case TRand:
                return step;
            case TShake:
                var var271: Float = 1.0 - step;
                return var271 * var271 * var271 * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0;
            case TShakeBoth:
                var var300: Float = 1.0 - step;
                return var300 * var300 * var300 * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0;
            case TJump:
                var var329: Float = 1.0 - step;
                return var329 * var329 * var329 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.0 + 3.0 * (step * step) * (1.0 - step) * 2.79 + step * step * step;
            case TElasticEnd:
                var var356: Float = 1.0 - step;
                return var356 * var356 * var356 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.7 + 3.0 * (step * step) * (1.0 - step) * 1.5 + step * step * step;
            case TElasticStart:
                var var383: Float = 1.0 - step;
                return var383 * var383 * var383 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.5 + 3.0 * (step * step) * (1.0 - step) * 0.7 + step * step * step;
            case TElasticBoth:
                var var410: Float = 1.0 - step;
                return var410 * var410 * var410 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.62 + 3.0 * (step * step) * (1.0 - step) + step * step * step * 1.59;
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
        var var3: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT: GetText = Lang.t;
        var3[0] = GetText.inlineL113(langT, "Enough with this! || Queen shield fury announce 1", null);
        var langT2: GetText = Lang.t;
        var3[1] = GetText.inlineL113(langT2, "Stop hiding! || Queen shield fury announce 2", null);
        var langT3: GetText = Lang.t;
        var3[2] = GetText.inlineL113(langT3, "Try parrying this... || Queen shield fury announce 3", null);
        var langT4: GetText = Lang.t;
        var3[3] = GetText.inlineL113(langT4, "Fight for real now! || Queen shield fury announce 4", null);
        this.shieldTaunts = cast hl.types.ArrayObj.alloc(var3);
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
        var bossLevel2: Int = this.bossLevel;
        var var3: Float = switch (bossLevel2) {
            case 1, 2: 1.0;
            case 3, 4: 1.3;
            case 5, 6: 1.7;
            default: 2.0;
        }
        this.jumpSpeed = var3;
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
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("splitScreenTest");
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
        var var6: Float;
        if (this.isInPlaceForCutScreen) {
            var6 = remainingAttack;
        } else {
            return false;
        }
        return var6 > 0.0;
    };
            this.safeSpot = null;
            this.lastCutReady = false;
            var getCutLine: (Void -> { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; });
            if (this.bossLevel == 6) {
                getCutLine = () -> {
        var var19: Bool;
        var ret: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = null;
        while (true) {
            if (ret != null) {
                if (this.safeSpot != null) {
                    var safeSpotCenterX: Float = this.safeSpot.centerX;
                    var safeSpotCenterY: Float = this.safeSpot.centerY;
                    var retCenterX: Float = ret.centerX;
                    var retCenterY: Float = ret.centerY;
                    var retAngle: Float = ret.angle;
                    var var11: Float = retCenterX + Math.cos(retAngle);
                    var var32: Float = retCenterY + Math.sin(retAngle);
                    var var37: Float = (safeSpotCenterX - retCenterX) * (var11 - retCenterX) + (safeSpotCenterY - retCenterY) * (var32 - retCenterY);
                    var var39: Float = retCenterX + ((safeSpotCenterX - retCenterX) * (var11 - retCenterX) + (safeSpotCenterY - retCenterY) * (var32 - retCenterY)) * (var11 - retCenterX);
                    var19 = Math.sqrt((safeSpotCenterX - var39) * (safeSpotCenterX - var39) + (safeSpotCenterY - (retCenterY + var37 * (var32 - retCenterY))) * (safeSpotCenterY - (retCenterY + var37 * (var32 - retCenterY)))) <= this.nemesisTarget.radius * 2.0;
                } else {
                    var19 = false;
                }
            } else {
                var19 = true;
            }
            if (!var19) {
                break;
            }
            var nemesisTarget3: Entity = this.nemesisTarget;
            var var70: Float = (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 + Math.random() * 360.0 * (Std.random(2) * 2 - 1);
            var nemesisTarget2: Entity = this.nemesisTarget;
            ret = { centerX: var70, centerY: (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 + (-168.0 + Math.random() * 216.0), angle: Math.PI * ((1 + (angDeck.pop() : Null<Int>)) / (precision + 2)), isActive: true };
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
            atk.dynOnExecute = function(__lam0: Float): Void {
                    if (this.bossLevel == 6 && this.safeSpot == null) {
                        var nemesisTarget2: Entity = this.nemesisTarget;
                        var var8: Float = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 + this.dir * 24 * 2 + (72.0 + Math.random() * 96.0) * (Std.random(2) * 2 - 1);
                        var nemesisTarget3: Entity = this.nemesisTarget;
                        this.safeSpot = { centerX: var8, centerY: (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5 - Math.random() * 120.0 };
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
                        var activeCutLines2 = this.activeCutLines;
                        activeCutLines2.splice(0, activeCutLines2.length);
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
            var var27: tool.Team = this._team;
            e = var27.opponentsIterator.reset(var27);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var32: Float = (e1.cx + e1.xr) * 24.0;
            var var40: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var cutLineCenterX: Float = cutLine.centerX;
            var cutLineCenterY: Float = cutLine.centerY;
            var cutLineAngle: Float = cutLine.angle;
            var var16: Float = cutLineCenterX + Math.cos(cutLineAngle);
            var var43: Float = cutLineCenterY + Math.sin(cutLineAngle);
            var var48: Float = (var32 - cutLineCenterX) * (var16 - cutLineCenterX) + (var40 - cutLineCenterY) * (var43 - cutLineCenterY);
            var var50: Float = cutLineCenterX + ((var32 - cutLineCenterX) * (var16 - cutLineCenterX) + (var40 - cutLineCenterY) * (var43 - cutLineCenterY)) * (var16 - cutLineCenterX);
            var var59: Float;
            var59 = Math.sqrt((var32 - var50) * (var32 - var50) + (var40 - (cutLineCenterY + var48 * (var43 - cutLineCenterY))) * (var40 - (cutLineCenterY + var48 * (var43 - cutLineCenterY))));
            if (e1.radius + width * 24.0 * 0.5 >= var59) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
                a.addTag(7);
                a.addTag(22);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function singleCutLineAttack(centerX: Float, centerY: Float, angle: Float): Void {
        var cutLine: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = { centerX: centerX, centerY: centerY, angle: angle, isActive: true };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("splitScreenTest");
        this._level.fx.queenCutLine(cutLine);
        this.delayer.addS("cutScreen", () -> {
        var var14: Float;
        var var27: Float;
        if (this.cd.fastCheck.exists(1405091840)) {
            cutLine.isActive = false;
            return;
        }
        var propsWidth: Null<Float> = inf.props.width;
        var power2: Dynamic = inf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power2 == null) {
            var14 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var14 = cast(power2, Float);
                case TBool:
                    var14 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var20):
                    if (!(var20 != hl.types.ArrayBase)) {
                        var var23: Array<Float> = power2;
                        if (var23.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var var55: Float = var23[0];
                                if (rangeRng == null) {
                                    var27 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var65: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var65;
                                    var27 = 0.9 + ((Std.int(var65) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var77: Float = var55 * var27;
                                var var90: Float = (Type.typeof(var23[0]) == Type.ValueType.TInt ? Std.int((var77 > 0.0 ? var77 + 0.5 : (var77 < 0.0 ? var77 - 0.5 : 0.0))) : var77);
                                var14 = var90;
                            } else {
                                var14 = var23[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                var14 = (var23[0] + var23[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var108: Float = var23[0];
                                    var rangeUpper: Float = var23[1];
                                    var14 = var108 + Math.random() * (rangeUpper - var108);
                                } else {
                                    var var124: Float = var23[0];
                                    var var132: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var132;
                                    var14 = var124 + ((Std.int(var132) & 1073741823) : Int) % 10007 / 10007.0 * (var23[1] - var124);
                                }
                            }
                        }
                    } else {
                        if (var20 != String) {
                            var14 = 0.0;
                        } else {
                            var var35: String = (power2 == null ? null : Std.string(power2));
                            var14 = cast(Std.parseInt("0x" + var35.substr(1, 999)), Int);
                        }
                    }
                default:
                    var14 = 0.0;
            }
        }
        this.doCutLineAttack(cutLine, cast(propsWidth, Float), var14 * this.bossRushModifiers.sliceDamageMul);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gapCloser");
        this.gapCloserSkill = super.createOldMobSkill(inf);
        this.gapCloserSkill.dynOnExecute = function(this_: Float): Void {
            if (this.nemesisTarget == null) {
                return;
            }
            var anim: AnimManager = this.spr.get_anim();
            var var39: Float = 60.0 * inf.lockAiAfter;
            if (var39 > 0.0) {
                anim.play(inf.execAnim, null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = var39;
                }
            }
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var var66 = nemesisTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 ? -1 : 1);
            var var82: Int = (var66 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var82) {
                this.onDirChange(var82);
            }
            this.dir = var82;
            var targetDx: Float = this.nemesisTarget.dx;
            var nemesisTargetCx: Float = this.nemesisTarget.cx;
            var nemesisTargetDx = this.nemesisTarget.dx;
            var propsFrict: Float = cast(inf.props.frict, Float);
            var realCx: Float = nemesisTargetCx + nemesisTargetDx * propsFrict;
            var var104: Float = this.cx - realCx;
            var realDist: Float = (var104 < 0.0 ? -var104 : var104);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var propsRange: Float = cast(inf.props.range, Int);
            var var28: Float = realDist - propsRange;
            var dashDistance: Float = (propsDistance < var28 ? propsDistance : var28);
            var var116: Int = Std.int(this.dir * dashDistance);
            this.dash(var116);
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
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
        this.swapSkill = super.createOldMobSkill(inf1);
        this.swapSkill.dynOnExecute = function(inf: Float): Void {
            if (this.nemesisTarget == null) {
                return;
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var nemesisTargetCx: Float = this.nemesisTarget.cx;
            var var45:Int = nemesisTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 ? -1 : 1);
            var sign:Float=var45; var propsDistance: Float = cast(inf1.props.distance, Float);
            var var60: Float = nemesisTargetCx + sign * propsDistance;
            var newCx: Int = Std.int(var60 + this.nemesisTarget.dx * cast(inf1.props.frict, Float));
            var targetDx: Float = this.nemesisTarget.dx;
            var targetPf: Platform = (this.get_pf() != null ? this.get_pf() : this.lastPf);
            var var75: Int = targetPf.left + 2;
            var var81: Int = targetPf.left + targetPf.wid - 1 - 2;
            var var82: Int;
            if (newCx < var75) {
                var82 = var75;
            } else {
                if (var81 < newCx) {
                    var82 = var81;
                } else {
                    var82 = newCx;
                }
            }
            newCx = var82;
            var nemesisTarget3: Entity = this.nemesisTarget;
            var var86 = nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1);
            if (var86 == (newCx < this.nemesisTarget.cx ? -1 : 1)) {
                var anim: AnimManager = this.spr.get_anim();
                var var106: Float = 60.0 * inf1.lockAiAfter;
                if (var106 > 0.0) {
                    anim.play(inf1.execAnim, null, null).loop(null);
                    if (!anim.destroyed && anim.stack.length > 0) {
                        anim.stack[anim.stack.length - 1].playDuration = var106;
                    }
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
                }
                this.dashTo((newCx + 0.5) * 24.0);
                var nemesisTarget4: Entity = this.nemesisTarget;
                var var143 = nemesisTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 ? -1 : 1);
                var var160: Int = (-var143 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var160) {
                    this.onDirChange(var160);
                }
                this.dir = var160;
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
            var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
            this.lungeAttack = super.createOldMobSkill(inf2);
            this.lungeAttack.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
            this.lungeAttackArea = new tool.Area(cast(inf2.props.width, Float) * 24.0, cast(inf2.props.height, Float) * 24.0);
            this.lungeAttackArea.setRelativePos(this, this.lungeAttackArea.widPx * 0.5 + 48.0, 24.0);
            this.lungeAttack.dynOnChargeStart = function(): Void {
                this.spr.get_anim().play(inf2.chargeAnim, null, null).stopOnLastFrame();
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var var18: Float;
                var var23: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var23 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var23 = false;
                }
                if (var23) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.lungeAttack.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life2: Int = this.life;
                        if (life2 > 0 && !this.destroyed) {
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
                var var18: Bool;
                var var82: Int;
                var cdInst: tool.Cooldown.CdInst;
                if (this._infos == null) {
                    var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var var65: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var18 = (var65 < 0.0 ? -var65 : var65) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var18 = false;
                }
                if (var18) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.lungeAttack.sfxRelease, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.lungeAttack.playReleaseSfx(null, null);
                }
                var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbQueenFx, DynamicLoadAtlas.FxQueen, "fxCollectorDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                this._level.fx.attachToEntity(p, this, null, null);
                var cd2: tool.Cooldown = this.cd;
                var var156: Float = Math.ffloor(cast(inf2.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(33554432);
                if (get2 != null && var156 < get2.frames && false) {} else {
                    if (var156 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var156;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(33554432, var156);
                            cd2.fastCheck.set(33554432, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var cd3: tool.Cooldown = this.cd;
                var var186: Float = Math.ffloor(cast(inf2.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(-1533018112);
                if (get4 != null && var186 < get4.frames && false) {} else {
                    if (var186 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var186;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(-1533018112, var186);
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
            var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("firewave");
            var minDist: Int = 0;
            var dist: Null<Float> = inf3.props.distance;
            this.firewaveAtk = super.createOldMobSkill(inf3);
            this.firewaveAtk.addFrontRect(cast(dist, Float), 3.0, (minDist : Float), null, null);
            this.firewaveAtk.dynOnChargeStart = function(): Void {
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var var17: Bool;
                var var12: Float;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var17 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var17 = false;
                }
                if (var17) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.firewaveAtk.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life2: Int = this.life;
                        if (life2 > 0 && !this.destroyed) {
                            return this.firewaveAtk.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.firewaveAtk.playChargeSfx(null, null);
                }
                var play2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
                if (inf3.fxId != null) {
                    var fxId2: String = inf3.fxId;
                    var var120: Float = cast(inf3.chargeAnimSpd, Float) * this.firewaveAtk.getCastSpeed();
                    this.playFx(fxId2, var120, this.firewaveAtk);
                }
                this.startHandSmokeS(inf3.charge + inf3.lockAiAfter * 0.5);
            };
            this.firewaveAtk.dynOnCharging = function(inf): Void { this.fxChargeHand(inf, inf3.charge); };
            this.firewaveAtk.dynOnAttackAnim = () -> {
                var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
                }
                return;
            };
            var shockDir:Int = 0;
            var firewaveHit: ((Float, Float) -> Void) = (inf, x) -> {
                var e: tool.Team.TeamIterator;
                var var41: Float;
                var var49: Float;
                var var68: Float;
                var get2: tool.Cooldown.CdInst;
                var cdInst: tool.Cooldown.CdInst;
                var var81: Bool;
                this._level.fx.behemothAttack(inf, x);
                if (this._team == null) {
                    e = null;
                } else {
                    var var36: tool.Team = this._team;
                    e = var36.opponentsIterator.reset(var36);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var41 = (e1.cx + e1.xr) * 24.0;
                    var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    if ((var41 - inf) * (var41 - inf) + (var49 - x) * (var49 - x) <= 2304.0) {
                        var e1Cd: tool.Cooldown = e1.cd;
                        var var60: Int = 1835008000 | (this.__uid & 2097151);
                        var var63: Float = 0.5 * e1.cd.baseFps;
                        var var25: Bool;
                        if (e1Cd.fastCheck.exists(var60)) {
                            var25 = true;
                        } else {
                            var68 = Math.ffloor(var63 * 1000.0) / 1000.0;
                            get2 = e1Cd.fastCheck.get(var60);
                            if (get2 != null && var68 < get2.frames && false) {} else {
                                if (var68 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        e1Cd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        e1Cd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var68;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(var60, var68);
                                        e1Cd.fastCheck.set(var60, cdInst);
                                        e1Cd.cdList.push(cdInst);
                                    }
                                }
                            }
                            var25 = false;
                        }
                        var81 = !var25;
                    } else {
                        var81 = false;
                    }
                    if (var81) {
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
                var var17: Bool;
                var var79: Int;
                var var82: Float;
                var cx: Int;
                var var39: LevelMap;
                var var42: Bool;
                var var208: en.mob.boss.Queen;
                var var45: ((Float, Float) -> Void);
                var grabAttack2: LevelMap;
                var grabAttack3: en.mob.boss.Queen;
                var var301: ((Float, Float) -> Void);
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var var62: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var17 = (var62 < 0.0 ? -var62 : var62) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var17 = false;
                }
                if (var17) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.firewaveAtk.sfxRelease, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.firewaveAtk.playReleaseSfx(null, null);
                }
                var var114: en.mob.boss.Queen = this;
                shockDir = var114.dir;
                this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
                for (d in 0...Std.int(cast(dist, Float) + minDist)) {
                    cx = this.cx + d * shockDir;
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    var var167: en.mob.boss.Queen = this;
                    var cy2: Int = var167.cy;
                    var var170: Int = cy2 + 1;
                    if (var39.hasColl(cx, var170)) {
                        var var40: LevelMap;
                        if (this._level == null) {
                            var40 = null;
                        } else {
                            var40 = this._level.map;
                        }
                        var cy3: Int = this.cy;
                        var42 = var40.hasColl(cx, cy3);
                    } else {
                        var42 = true;
                    }
                    if (var42) {
                        break;
                    }
                    var208 = this;
                    var firewaveAtk2: tool.skill.OldMobSkill = var208.firewaveAtk;
                    var firewaveAtkDelayer: Delayer = firewaveAtk2.delayer;
                    var45 = firewaveHit;
                    var var210: Float = cx;
                    var var215: en.mob.boss.Queen = this;
                    var var216: pr.Level = var215._level;
                    var map2: LevelMap = var216.map;
                    var var218: en.mob.boss.Queen = this;
                    var cy4: Int = var218.cy;
                    var strikeX = (var210 + 0.5) * 24.0;
                    var strikeY: Float = (map2.getGroundY(cx, cy4) + 1) * 24;
                    firewaveAtkDelayer.addS(null, function():Void { var45(strikeX, strikeY); }, d * 0.05);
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
                    var var256: Int = cy5 + 1;
                    var var297: Bool;
                    if (grabAttack2.hasColl(cx, var256)) {
                        var var276: LevelMap;
                        if (this._level == null) {
                            var276 = null;
                        } else {
                            var276 = this._level.map;
                        }
                        var cy6: Int = this.cy;
                        var297 = var276.hasColl(cx, cy6);
                    } else {
                        var297 = true;
                    }
                    if (var297) {
                        break;
                    }
                    var var298: en.mob.boss.Queen = this;
                    var firewaveAtk3: tool.skill.OldMobSkill = var298.firewaveAtk;
                    var firewaveAtkDelayer2: Delayer = firewaveAtk3.delayer;
                    var301 = firewaveHit;
                    var var302: Float = cx;
                    var var307: en.mob.boss.Queen = this;
                    var var308: pr.Level = var307._level;
                    var map3: LevelMap = var308.map;
                    var var310: en.mob.boss.Queen = this;
                    var cy7: Int = var310.cy;
                    var strikeX = (var302 + 0.5) * 24.0;
                    var strikeY: Float = (map3.getGroundY(cx, cy7) + 1) * 24;
                    firewaveAtkDelayer2.addS(null, function():Void { var301(strikeX, strikeY); }, d * 0.05);
                }
                return;
            };
            this.firewaveAtk.dynOnInterrupt = function(r): Void { this.stopHandSmoke(); };
            this.comboEnderAttacks.push(this.firewaveAtk);
            this.antiShieldAttacks.push(this.firewaveAtk);
        }
        if (!this.get_isInTutorialPhase()) {
            var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccStrongOvershield");
            this.overshieldAttack = super.createOldMobSkill(inf4);
            this.overshieldAttack.addFrontRect(inf4.radius, cast(inf4.props.height, Float), inf4.props.x, inf4.props.y, null);
            this.overshieldAttack.dynNeedFacing = () -> false;
            this.overshieldAttack.dynOnChargeStart = () -> {
                var var34: Float;
                if (this.nemesisTarget != null) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    var var4: Int;
                    if (nemesisTarget2 == null) {
                        var4 = this.dir;
                    } else {
                        var34 = this.cx + this.xr;
                        var4 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var34 * 24.0 ? -1 : 1);
                    }
                    var var42: Int = (var4 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var42) {
                        this.onDirChange(var42);
                    }
                    this.dir = var42;
                }
                if (inf4.chargeAnim != null) {
                    var stopOnLastFrame2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).stopOnLastFrame();
                    if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
                        stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
                    }
                }
                this.overshieldAttack.playChargeSfx(null, null);
                this.disableRepellingForS(inf4.charge, null);
                return;
            };
            this.overshieldAttack.dynOnAttackAnim = () -> {
                var var62: Float;
                var var68: Float;
                var var71: Int;
                var var79: Float;
                if (inf4.execAnim != null) {
                    var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
                    }
                }
                var var43: Float = this.dir * cast(inf4.props.bump, Float);
                var life2: Int = this.life;
                if (life2 > 0 && !this.destroyed) {
                    var var49: Int = (var43 > 0.0 ? 1 : -1);
                    var var59: Float = 0.5 + (this.dx + this.bdx + (var43 < 0.0 ? -var43 : var43)) * 5.0;
                    if (this.get_pf() == null) {
                        var62 = 0.0;
                    } else {
                        var68 = this.cx + this.xr;
                        if (var49 == -1) {
                            var71 = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            var71 = pf.left + pf.wid - 1 + 1;
                        }
                        var dist = var68 - var71;
                        var62 = (dist < 0.0 ? -dist : dist);
                    }
                    if (var59 < var62) {
                        this.bump(var43, 0.0, true);
                    }
                }
                return;
            };
            this.overshieldAttack.dynOnTouchEntity = (inf) -> {
                var var94: Bool;
                var var30: Int;
                var var32: Int;
                var var17: LevelMap;
                var var38: Bool;
                var var41: Bool;
                var var42: SpotFlags;
                var var236: Int;
                var var36: LevelMap;
                var var45: Bool;
                var langT2: LevelMap;
                var langT: Bool;
                var langT7: Int;
                var var51: Int;
                var var53: Int;
                var var59: Bool;
                var var61: Bool;
                var var62: ((Int, Int) -> Bool);
                var var6: Entity = this;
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
                    var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                            var94 = false;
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
                            var94 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var94 = false;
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
                            var94 = tr0_var626;
                        }
                    }
                }
                if (!var94) {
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
                    var fxId2: String = inf4.fxId;
                    var var28: Float = cast(inf4.chargeAnimSpd, Float) * this.overshieldAttack.getCastSpeed();
                    this.playFx(fxId2, var28, this.overshieldAttack);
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
            var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
            var announced:Bool=false;
            this.grabAttack = super.createOldMobSkill(inf5);
            this.grabAttack.addFrontCircle(inf5.radius, false, null);
            this.grabAttack.canUseOn = (e) -> Std.is(e, en.Hero);
            this.grabAttack.dynOnChargeStart = () -> {
                announced = false;
                var play2: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf5.chargeAnim), null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                play2.play(inf5.chargeAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
                this.grabAttack.playChargeSfx(null, null);
                this.startHandSmokeS(inf5.charge + inf5.lockAiAfter * 0.5);
                return;
            };
            this.grabAttack.dynOnCharging = (inf) -> {
                var var17: Int;
                var var6: Bool = announced;
                if (!var6) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    if (nemesisTarget2 == null) {
                        var17 = this.dir;
                    } else {
                        var var21: Float = this.cx + this.xr;
                        var17 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var21 * 24.0 ? -1 : 1);
                    }
                    var var30: Int = (var17 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var30) {
                        this.onDirChange(var30);
                    }
                    this.dir = var30;
                    this.fxChargeHand(inf * 1.5, inf5.charge);
                }
                return;
            };
            this.grabAttack.dynOnAnnounce = function(): Bool {
                announced = true;
                return true;
            };
            this.grabAttack.dynOnAttackAnim = () -> {
                var play2: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
                }
                return play2;
            };
            this.grabAttack.dynOnExecute = (inf) -> {
                var grabbedHero2: en.Hero;
                var var75: Int;
                var var78: Float;
                this.grabAttack.playReleaseSfx(null, null);
                if(this.nemesisTarget==null || !Std.is(this.nemesisTarget,en.Hero)) return;
                if(this.grabAttack.getTouchingAreaFor(this.nemesisTarget)==null || this.nemesisTarget.affects[3].length>0){
                    var play2: AnimManager = this.spr.get_anim().play("grabMiss", null, null);         if (!play2.destroyed && play2.stack.length > 0) {             play2.stack[play2.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);         }         return;     }
                this.grabAttack.playHitSfx(null, null);
                var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
                this.grabbedHero = hero;
                grabbedHero2 = this.grabbedHero;
                var grabbedHero3: en.Hero = this.grabbedHero;
                if (this == null) {
                    var75 = grabbedHero3.dir;
                } else {
                    var78 = (grabbedHero3.cx + grabbedHero3.xr)*24.0;
                    var75 = ((this.cx + this.xr) * 24.0 < var78 ? -1 : 1);
                }
                var var89: Int = (var75 >= 0 ? 1 : -1);
                if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var89) {
                    grabbedHero2.onDirChange(var89);
                }
                grabbedHero2.dir = var89;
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
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
        this.throwHeroSkill = super.createOldSkill(skillName, null);
        var ticksDone:Int = 0;
        this.throwHeroSkill.useMobSkillInfos(inf6, 1.0);
        this.throwHeroSkill.dynOnChargeStart = () -> {
            ticksDone = 0;
            if (!this.cd.fastCheck.exists(-1755316224)) {
                var play2: AnimManager = this.spr.get_anim().play(inf6.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf6.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
            }
            return;
        };
        this.throwHeroSkill.dynOnCharging = (inf) -> {
            if (this.cd.fastCheck.exists(-1755316224)) {
                return;
            }
            var tickToDo: Int = Math.ceil(inf * cast(inf6.props.tick, Float));
            while(ticksDone < tickToDo){
                var power2:Dynamic=inf6.power;
                var var51:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(power2==null) var51=0.0; else switch(Type.typeof(power2)){
                        case TInt,TFloat:var51=cast(power2,Float);
                        case TBool:var51=cast(power2,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = power2;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)var51=a[0];else {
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
                                            var51=result;
                                        }
                                    }else if(fixed)var51=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; var51=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        var51=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: var51=cast(Std.parseInt("0x"+(power2==null?null:Std.string(power2)).substr(1,999)),Int);
                                default:var51=0.0;
                            }
                        default:var51=0.0;
                    }
                }
                var propsTick:Dynamic=inf6.props.tick;
                var var175:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(propsTick==null) var175=0.0; else switch(Type.typeof(propsTick)){
                        case TInt,TFloat:var175=cast(propsTick,Float);
                        case TBool:var175=cast(propsTick,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = propsTick;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)var175=a[0];else {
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
                                            var175=result;
                                        }
                                    }else if(fixed)var175=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; var175=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        var175=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: var175=cast(Std.parseInt("0x"+(propsTick==null?null:Std.string(propsTick)).substr(1,999)),Int);
                                default:var175=0.0;
                            }
                        default:var175=0.0;
                    }
                }
                var dmg: Float = var51 / var175;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(7);
                a.addTag(8);
                tool.atk.AttackUtils.hit(a, this.grabbedHero);
                ticksDone++;
            }
            return;
        };
        this.throwHeroSkill.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf6.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf6.execAnimSpd, Float);
            }
            return play2;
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
            var var72: Int = ((bumpX > 0.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var72) {
                grabbedHero2.onDirChange(var72);
            }
            grabbedHero2.dir = var72;
            var handX: Float = this.get_handX();
            var grabbedHeroDir: Int = this.grabbedHero.dir;
            var propsX: Float = cast(inf6.props.x, Float);
            var newPosX: Float = handX + grabbedHeroDir * propsX * 24.0;
            var newPosY: Float = this.get_handY() + cast(inf6.props.y, Float) * 24.0;
            this.grabbedHero.setPosPixel(newPosX, newPosY);
            this.grabbedHero = null;
            if (this.cd.fastCheck.exists(-1755316224)) {
                var cd2: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1755316224);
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
            var inf7: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shockWave");
            this.shockWaveAtk = super.createOldMobSkill(inf7);
            this.shockWaveAtk.addSurroundingCircle(inf7.radius, cast(inf7.props.x, Float) * 24.0, cast(inf7.props.y, Float) * 24.0);
            this.shockWaveAtk.dynNeedFacing = () -> false;
            this.shockWaveAtk.dynOnChargeStart = function(): Void {
                if (inf7.chargeAnim != null) {
                    var stopOnLastFrame2: AnimManager = this.spr.get_anim().play(inf7.chargeAnim, null, null).stopOnLastFrame();
                    if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
                        stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = cast(inf7.chargeAnimSpd, Float);
                    }
                }
                var var19: Float;
                if (inf7.fxId != null) {
                    var fxId2: String = inf7.fxId;
                    var19 = cast(inf7.chargeAnimSpd, Float);
                    var19 *= this.shockWaveAtk.getCastSpeed();
                    this.playFx(fxId2, var19, this.shockWaveAtk);
                }
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var var34: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var34 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var34 = false;
                }
                if (var34) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.shockWaveAtk.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life2: Int = this.life;
                        if (life2 > 0 && !this.destroyed) {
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
                    var play2: AnimManager = this.spr.get_anim().play(inf7.execAnim, null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = cast(inf7.execAnimSpd, Float);
                    }
                }
                return;
            };
            this.shockWaveAtk.dynOnTouchEntity = (inf) -> {
                var var14: Bool;
                var var14: Bool;
                var var10: LevelMap;
                var var10: LevelMap;
                var var94: Bool;
                var var138: Int;
                var var138: Int;
                var var30: Int;
                var var31: Int;
                var var31: Int;
                var var32: Int;
                var var140: LevelMap;
                var var140: LevelMap;
                var var17: LevelMap;
                var var38: Bool;
                var var226: LevelMap;
                var var226: LevelMap;
                var var228: Int;
                var var228: Int;
                var var231: Int;
                var var231: Int;
                var var41: Bool;
                var var42: SpotFlags;
                var var236: Int;
                var var242: LevelMap;
                var var242: LevelMap;
                var var36: LevelMap;
                var var45: Bool;
                var langT2: LevelMap;
                var var335: Int;
                var var335: Int;
                var var338: Int;
                var var338: Int;
                var langT: Bool;
                var var343: SpotFlags;
                var var343: SpotFlags;
                var var347: Int;
                var var347: Int;
                var var352: Bool;
                var var352: Bool;
                var var355: Int;
                var var355: Int;
                var var356: Int;
                var var356: Int;
                var var358: Int;
                var var358: Int;
                var var360: Int;
                var var360: Int;
                var var361: Bool;
                var var361: Bool;
                var var362: Int;
                var var362: Int;
                var langT7: Int;
                var var364: Int;
                var var364: Int;
                var var365: Int;
                var var365: Int;
                var var367: Int;
                var var367: Int;
                var var371: Int;
                var var371: Int;
                var var50: Int;
                var var50: Int;
                var var51: Int;
                var var372: Bool;
                var var372: Bool;
                var var53: Int;
                var var375: LevelMap;
                var var375: LevelMap;
                var wid2: Int;
                var wid2: Int;
                var var394: Bool;
                var var394: Bool;
                var wid3: Int;
                var wid3: Int;
                var var408: LevelMap;
                var var408: LevelMap;
                var var59: Bool;
                var var462: LevelMap;
                var var462: LevelMap;
                var var464: Int;
                var var464: Int;
                var wid4: Int;
                var wid4: Int;
                var var467: Int;
                var var467: Int;
                var var61: Bool;
                var var472: SpotFlags;
                var var472: SpotFlags;
                var var476: Int;
                var var476: Int;
                var var482: Int;
                var var482: Int;
                var var488: Int;
                var var488: Int;
                var var491: LevelMap;
                var var491: LevelMap;
                var wid5: Int;
                var wid5: Int;
                var var513: Bool;
                var var513: Bool;
                var wid6: Int;
                var wid6: Int;
                var var527: LevelMap;
                var var527: LevelMap;
                var var582: Bool;
                var var582: Bool;
                var var584: LevelMap;
                var var584: LevelMap;
                var var586: Int;
                var var586: Int;
                var wid7: Int;
                var wid7: Int;
                var var589: Int;
                var var589: Int;
                var var592: Bool;
                var var592: Bool;
                var var595: SpotFlags;
                var var595: SpotFlags;
                var var599: Int;
                var var599: Int;
                var var605: Int;
                var var605: Int;
                var var609: Int;
                var var609: Int;
                var var610: Int;
                var var610: Int;
                var var611: Int;
                var var611: Int;
                var var612: Int;
                var var612: Int;
                var var62: ((Int, Int) -> Bool);
                var var618: Int;
                var var618: Int;
                var var619: Int;
                var var619: Int;
                var var621: Int;
                var var621: Int;
                var var623: Int;
                var var623: Int;
                var var624: Bool;
                var var624: Bool;
                var var625: Int;
                var var625: Int;
                var var626: Int;
                var var626: Int;
                var var627: Int;
                var var627: Int;
                var var628: Int;
                var var628: Int;
                var var632: Int;
                var var632: Int;
                var var636: Int;
                var var636: Int;
                var var637: Int;
                var var637: Int;
                var var638: Int;
                var var638: Int;
                var var639: Bool;
                var var639: Bool;
                var var642: Int;
                var var642: Int;
                var var646: Int;
                var var646: Int;
                var var652: Int;
                var var652: Int;
                var var656: Int;
                var var656: Int;
                var var6: Entity = this;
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
                    var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                            var94 = false;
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
                            var94 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            var94 = false;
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
                            var94 = tr1_var626;
                        }
                    }
                }
                if (!var94) {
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
                var var17: Bool;
                var var63: Int;
                var var66: Float;
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var langT: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var17 = (langT < 0.0 ? -langT : langT) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var17 = false;
                }
                if (var17) {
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
        var var327: hl.NativeArray<String> = new hl.NativeArray<String>(7);
        var langT: GetText = Lang.t;
        var327[0] = GetText.inlineL113(langT, "Is that all you got? || Queen taunt 1", null);
        var langT2: GetText = Lang.t;
        var327[1] = GetText.inlineL113(langT2, "Hey, you left your liver here. || Queen taunt 2", null);
        var langT3: GetText = Lang.t;
        var327[2] = GetText.inlineL113(langT3, "Pathetic... || Queen taunt 3", null);
        var langT4: GetText = Lang.t;
        var327[3] = GetText.inlineL113(langT4, "Run away. Now. || Queen taunt 4", null);
        var langT5: GetText = Lang.t;
        var327[4] = GetText.inlineL113(langT5, "Shall I send you back? || Queen taunt 5", null);
        var langT6: GetText = Lang.t;
        var327[5] = GetText.inlineL113(langT6, "GIT GUD || Queen taunt king only 1", null);
        var langT7: GetText = Lang.t;
        var327[6] = GetText.inlineL113(langT7, "GIT BETTER || Queen taunt king only 2", null);
        var taunts: Array<String> = cast hl.types.ArrayObj.alloc(var327);
        var inf8: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("taunt");
        this.tauntAtk = super.createOldMobSkill(inf8);
        this.tauntAtk.dynOnChargeStart = () -> {
            var taunt: String;
            var var53: Int;
            var play2: AnimManager = this.spr.get_anim().play(inf8.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf8.chargeAnimSpd, Float);
            }
            if (this.nemesisTarget!=null && (cast this.nemesisTarget : en.Hero).hasSkin("king", null)) {
                var random2: Int = Std.random(taunts.length - 1 + 1);
                taunt = taunts[random2];
            } else {
                var other=Std.random(taunts.length - 3 + 1);
                taunt = taunts[other];
            }
            this.say(taunt, 43695, 0, 0);
            return;
        };
        this.tauntAtk.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf8.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf8.execAnimSpd, Float);
            }
            play2.play("idleIdleDefense", 1, true);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("backDash");
        this.backDashSkill = super.createOldMobSkill(inf);
        this.backDashSkill.dynOnExecute = (this_) -> {
            var var11: Bool;
            var var101: Float;
            var var125: Int;
            this.move.stop();
            if (this.nemesisTarget != null) {
                var nemesisTarget5: Entity = this.nemesisTarget;
                var var47: Float = (this.cx + this.xr) * 24.0 - (nemesisTarget5.cx + nemesisTarget5.xr) * 24.0;
                var11 = (var47 < 0.0 ? -var47 : var47) > cast(inf.props.triggerDistance, Float) * 24.0;
            } else {
                var11 = true;
            }
            if (var11) {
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
            var var63: Float = (nemesisTarget6.cx + nemesisTarget6.xr) * 24.0;
            var var65: Int;
            if (nemesisTarget2 == null) {
                var65 = this.dir;
            } else {
                var var71: Float = this.cx + this.xr;
                var65 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var71 * 24.0 ? -1 : 1);
            }
            var propsDistance: Float = cast(inf.props.distance, Float);
            var newFootX: Float = var63 - var65 * propsDistance * 24.0;
            var var92: Float = (targetPf.left + 1) * 24;
            var var100: Float = (targetPf.left + targetPf.wid - 1) * 24;
            if (newFootX < var92) {
                var101 = var92;
            } else {
                if (var100 < newFootX) {
                    var101 = var100;
                } else {
                    var101 = newFootX;
                }
            }
            newFootX = var101;
            var nemesisTarget3: Entity = this.nemesisTarget;
            var var107: Float = newFootX - (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0;
            if ((var107 < 0.0 ? -var107 : var107) < cast(inf.props.triggerDistance, Float) * 24.0) {
                var nemesisTarget4: Entity = this.nemesisTarget;
                var var121: Float = this.cx + this.xr;
                if (nemesisTarget4 == null) {
                    var125 = this.dir;
                } else {
                    var var131: Float = this.cx + this.xr;
                    var125 = ((nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 < var131 * 24.0 ? -1 : 1);
                }
                var propsDistance2: Float = cast(inf.props.distance, Float);
                newFootX = var121 * 24.0 + var125 * propsDistance2 * 24.0;
            }
            this.dashTo(newFootX);
            var nemesisTarget7: Entity = this.nemesisTarget;
            var var160: Int = (-(newFootX < (nemesisTarget7.cx + nemesisTarget7.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var160) {
                this.onDirChange(var160);
            }
            this.dir = var160;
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
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
            this.parrySkillInf = inf1;
            this.parrySkill = super.createOldSkill(skillName, null);
            this.parrySkill.useMobSkillInfos(inf1, 1.0);
            this.parrySkill.dynOnChargeStart = () -> {
                var var68: Float;
                var var188: Float;
                if (inf1.chargeAnim != null) {
                    var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
                    }
                }
                this.parrySkill.playChargeSfx(null, null);
                this.attackReceivedMemory.melee = 0;
                Boot.ME.slowMo(0.25, 0.75, false, true);
                this._level.fx.shieldParryStart(this, 4480637, null);
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    var68 = 99999.0;
                } else {
                    var var69: Float;
                    if (nemesisTarget2 == null) {
                        var69 = 99999.0;
                    } else {
                        var factor:Float=0.020833333333333332;var var34:Float=this.cx+this.xr-(nemesisTarget2.cx+nemesisTarget2.xr);
                        var var92:Float = this.cy + this.yr - factor * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - factor * nemesisTarget2.hei);
                        var69 = var34 * var34 + var92 * var92;
                    }
                    var68 = Math.sqrt(var69);
                }
                if(var68 < cast(inf1.props.move,Float)) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var var102: Int;
                    if (nemesisTarget3 == null) {
                        var102 = this.dir;
                    } else {
                        var102=((this.cx+this.xr)*24.0>(nemesisTarget3.cx+nemesisTarget3.xr)*24.0?-1:1);
                    }
                    var var121: Float = -var102 * cast(inf1.props.move,Float);
                    var var123:Float;        var nemesisTarget4: Entity = this.nemesisTarget;
                    if (nemesisTarget4 == null) {
                        var123 = 99999.0;
                    } else {
                        var dist2:Float;            if (nemesisTarget4 == null) {
                            dist2 = 99999.0;
                        } else {
                            var factor:Float=0.020833333333333332;                var var136: Float = this.cx + this.xr - (nemesisTarget4.cx + nemesisTarget4.xr);
                            var var152: Float = this.cy + this.yr - factor * this.hei - (nemesisTarget4.cy + nemesisTarget4.yr - factor * nemesisTarget4.hei);
                            dist2 = var136 * var136 + var152 * var152;
                        }
                        var123 = Math.sqrt(dist2);
                    }
                    var var157: Int = Std.int(var121 - var123);
                    this.dash(var157);
                }
                var nemesisTarget5: Entity = this.nemesisTarget;
                var var162: Int;
                if (nemesisTarget5 == null) {
                    var162 = this.dir;
                } else {
                    var162=((this.cx+this.xr)*24.0>(nemesisTarget5.cx+nemesisTarget5.xr)*24.0?-1:1);
                }
                var var176: Int = (var162 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var176) {
                    this.onDirChange(var176);
                }
                this.dir = var176;
                var parrySkill2: OldSkill = this.parrySkill;
                if (parrySkill2.chargeF > 0.0) {
                    var188 = parrySkill2.framesToSec(parrySkill2.chargeF);
                } else {
                    var188 = 0.0;
                }
                this.setAffectS(100, var188, this.__uid, null);
                return;
            };
            this.parrySkill.dynOnCharging = (inf) -> {
                var var11: Bool;
                var cdInst: tool.Cooldown.CdInst;
                var cd2: tool.Cooldown = this.cd;
                var var24: Float = 0.03 * this.cd.baseFps;
                if (cd2.fastCheck.exists(1740636160)) {
                    var11 = true;
                } else {
                    var var27: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1740636160);
                    if (get2 != null && var27 < get2.frames && false) {} else {
                        if (var27 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var27;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1740636160, var27);
                                cd2.fastCheck.set(1740636160, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var11 = false;
                }
                if (!var11) {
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
            var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
            this.repelBulletSkillInf = inf2;
            var nbBullet:Int = 0;
            var capturedBullets:Array<en.Bullet>;
            var announced:Bool=false;
            var incomingBulletsConsidered:Array<en.Bullet> = [];
            this.repelBulletSkill = super.createOldMobSkill(inf2);
            this.repelBulletSkill.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.x, inf2.props.y, false);
            this.repelBulletSkill.dynOnChargeStart = () -> {
                var var67: Int;
                var play2: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf2.chargeAnim), null, null);
                play2.play(inf2.chargeAnim, 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
                }
                this.repelBulletSkill.playChargeSfx(null, null);
                capturedBullets=[];incomingBulletsConsidered=[];
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    var67 = this.dir;
                } else {
                    var var72: Float = this.cx + this.xr;
                    var67 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var72 * 24.0 ? -1 : 1);
                }
                var var81: Int = (var67 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var81) {
                    this.onDirChange(var81);
                }
                this.dir = var81;
                nbBullet = 0;
                announced = false;
                this.startHandSmokeS(inf2.charge + inf2.lockAiAfter * 0.5);
                return;
            };
            this.repelBulletSkill.dynOnCharging = (inf) -> {
                var var10: Array<Dynamic>;
                var var18: Float;
                var var188: Int;
                var bullet: en.Bullet;
                var cx2: Int;
                var var222: en.mob.boss.Queen;
                var var36: tool.Cooldown.CdInst;
                var cdInst: tool.Cooldown.CdInst;
                var var38: Array<Int>;
                var var391: Float;
                var var407: Float;
                var get2: tool.Cooldown.CdInst;
                var var55: Bool;
                var cdInst2: tool.Cooldown.CdInst;
                var p: HParticle;
                var pT: h2d.Tile;
                var width2: Int;
                var height2: Int;
                var var624: Float;
                var var125: Bool;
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
                        var var156: Float;
                        if (repelBulletSkill3.chargeF > 0.0) {
                            var156 = repelBulletSkill3.framesToSec(repelBulletSkill3.chargeF);
                        } else {
                            var156 = 0.0;
                        }
                        if (var156 < newTime) {
                            this.repelBulletSkill.chargeF = 60.0 * newTime;
                        }
                        this.startHandSmokeS(newTime + inf2.lockAiAfter * 0.5);
                    }
                }
                this.fxChargeHand(inf,inf2.charge);
                var var171: Bool = announced;
                var var184: Bool;
                if (!var171) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    var var175: Int;
                    if (nemesisTarget2 == null) {
                        var175 = this.dir;
                    } else {
                        var175=((this.cx+this.xr)*24.0>(nemesisTarget2.cx+nemesisTarget2.xr)*24.0?-1:1);
                    }
                    var184 = var175 != this.dir;
                } else {
                    var184 = false;
                }
                if (var184) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    if (nemesisTarget3 == null) {
                        var188 = this.dir;
                    } else {
                        var188=((this.cx+this.xr)*24.0>(nemesisTarget3.cx+nemesisTarget3.xr)*24.0?-1:1);
                    }
                    var var196: Int = (var188 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var196) {
                        this.onDirChange(var196);
                    }
                    this.dir = var196;
                    var var203: Int = 0;
                    while(var203 < capturedBullets.length){
                        bullet = capturedBullets[var203];
                        var203++;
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
                var length2: Int = capturedBullets.length;
                if (length2 > 0) {
                    var area: tool.Area = this.repelBulletSkill.areas[0];
                    var bounds: h2d.col.Bounds = new h2d.col.Bounds();
                    {var var19:Float;        if (area.relativeTo == null) {
                            var19 = area.x;
                        } else {
                            var areaRelativeTo: Entity = area.relativeTo;
                            var19 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var left=var19-area.widPx*0.5;
                        var var313:Float;        if (area.relativeTo == null) {
                            var313 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo2: Entity = area.relativeTo;
                                var313 = (areaRelativeTo2.cy + areaRelativeTo2.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo3: Entity = area.relativeTo;
                                var313 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - areaRelativeTo3.hei * 0.5 + area.y;
                            }
                        }
                        var var350: Float = var313 - area.heiPx * 0.5;
                        bounds.xMin = left;
                        bounds.yMin = var350;
                        bounds.xMax = left + area.widPx;
                        bounds.yMax = var350 + area.heiPx;}
                    var var357: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
                    var idx=0;var segment=capturedBullets;while(idx<segment.length){var b=segment[idx];idx++;var357.push(new h2d.col.Point((b.cx+b.xr)*24.0,(b.cy+b.yr)*24.0));}
                    var points: Array<h2d.col.Point> = cast var357;
                    try {
                        if (var357.length > 1) {
                            var diag=this.voronoi.compute(var357,bounds);for(i in 0...var357.length) diag=tool.VoronoiExt.relax(this.voronoi,diag,bounds);points=[for(c in diag.cells) tool.VoronoiExt.cellCentroid(c)];
                        } else {
                            var var387 = var357[0];
                            if (area.relativeTo == null) {
                                var391 = area.x;
                            } else {
                                var areaRelativeTo4 = area.relativeTo;
                                var391 = (areaRelativeTo4.cx + areaRelativeTo4.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var407 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5 = area.relativeTo;
                                    var407 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6 = area.relativeTo;
                                    var407 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            var387.x = var391;
                            var387.y = var407;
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
                        var var488: Float = (bullet.cx + bullet.xr) * 24.0;
                        var newPx: Float = var488 + (newCoords.x - var488) * 0.1;
                        var var498: Float = (bullet.cy + bullet.yr) * 24.0;
                        var newPy: Float = var498 + (newCoords.y - var498) * 0.1;
                        bullet.setPosPixel(newPx, newPy);
                        bullet.initOrigin(newPx, newPy);
                        bullet.dx = 0.0;
                        bullet.dy = 0.0;
                        var bulletCd4: tool.Cooldown = bullet.cd;
                        var var508: Float = 0.04 * bullet.cd.baseFps;
                        if (bulletCd4.fastCheck.exists(-1528823808)) {
                            var55 = true;
                        } else {
                            var var514: Float = Math.ffloor(var508 * 1000.0) / 1000.0;
                            var get4: tool.Cooldown.CdInst = bulletCd4.fastCheck.get(-1528823808);
                            if (get4 != null && var514 < get4.frames && false) {} else {
                                if (var514 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        bulletCd4.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        bulletCd4.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var514;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(-1528823808, var514);
                                        bulletCd4.fastCheck.set(-1528823808, cdInst2);
                                        bulletCd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var55 = false;
                        }
                        if (!var55) {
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
                            var var88 = this._level.fx._trackEntity;var baseScale:Float=1.0;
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
                            var followFunction = var88;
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
                                var mix:Float=1.0;                        var var578: Float = 16777215 >>> 16;
                                var var584: Float = ((0 >>> 16) - var578) * mix;
                                var var585: Float = var578 + var584;
                                p.r = Std.int((var585 > 0.0 ? var585 + 0.5 : (var585 < 0.0 ? var585 - 0.5 : 0.0))) / 255.0;
                                var var599: Float = 16777215 >>> 8 & 255;
                                var var607: Float = var599 + ((0 >>> 8 & 255) - var599) * mix;
                                p.g = Std.int((var607 > 0.0 ? var607 + 0.5 : (var607 < 0.0 ? var607 - 0.5 : 0.0))) / 255.0;
                                var var619: Float = 16777215 & 255;
                                var var625:Float=var619 + ((0&255)-var619)*mix;
                                p.b = Std.int((var625 > 0.0 ? var625 + 0.5 : (var625 < 0.0 ? var625 - 0.5 : 0.0))) / 255.0;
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
                        var125 = announced;
                        if (var125) {
                            var bulletBulletRotation: Float = bullet.bulletRotation;
                            var nemesisTarget4=this.nemesisTarget;
                            var var662: Float;
                            if (nemesisTarget4 == null) {
                                var662 = 0.0;
                            } else {
                                var662 = Math.atan2((nemesisTarget4.cy + nemesisTarget4.yr) * 24.0 - nemesisTarget4.hei * 0.5 - ((bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5), (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 - (bullet.cx + bullet.xr) * 24.0);
                            }
                            bullet.bulletRotation = bulletBulletRotation + (var662 - bulletBulletRotation) * 0.5;
                        } else {
                            bullet.bulletRotation = Math.PI * 2.0 * inf + Math.PI * 2.0 / nbBullet * i;
                        }
                    }
                }
                return;
            };
            this.repelBulletSkill.dynOnAttackAnim = function(): AnimManager {
                var play2: AnimManager = this.spr.get_anim().play("loadThrowBullets", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
                }
                play2.play(inf2.execAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
                }
                return play2;
            };
            this.repelBulletSkill.dynOnAnnounce = function(): Int {
                var var15: Int;
                announced = true;
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    var15 = this.dir;
                } else {
                    var var19: Float = this.cx + this.xr;
                    var15 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var19 * 24.0 ? -1 : 1);
                }
                var var28: Int = (var15 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var28) {
                    this.onDirChange(var28);
                }
                this.dir = var28;
                return var28;
            };
            this.repelBulletSkill.dynOnExecute = (inf) -> {
                var i: Int = 0;
                this.repelBulletSkill.playReleaseSfx(null, null);
                var var11: Int = 0;
                while(var11 < capturedBullets.length){
                    var bullet: en.Bullet = capturedBullets[var11];
                    var11++;
                    if (bullet.destroyed) {
                        continue;
                    }
                    var createCounterBullet2: en.Bullet = this.createCounterBullet(bullet);
                    var var38: Float = i * cast(inf2.props.delay, Float);
                    createCounterBullet2.bulletDelayF = (var38 <= 0.0 ? 0.0 : 60.0 * var38);
                    i++;
                }
                this.switchToDefensive();
                return;
            };
            this.repelBulletSkill.dynOnInterrupt = function(rtLiftedArg0: Float): Void {
                var var2: Int = 0;
                while(var2 < capturedBullets.length){
                    var bullet: en.Bullet = capturedBullets[var2];
                    var2++;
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
            var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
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
                var cdInst: tool.Cooldown.CdInst;
                var var71: Int;
                var newFootX: Float;
                this.removeAllAffects(9);
                this.startDelayedBreach();
                Boot.ME.slowMo(0.5, 0.5, false, true);
                this.focusedGrenade.disableAllPhysics(true);
                this.focusedGrenade.hasGravity = true;
                var focusedGrenade2: en.Grenade = this.focusedGrenade;
                var cd2: tool.Cooldown = focusedGrenade2.cd;
                var var53: Float = Math.ffloor(99999.0 * focusedGrenade2.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(369098752);
                if (get2 != null && var53 < get2.frames && false) {} else {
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
                            cdInst = new tool.Cooldown.CdInst(369098752, var53);
                            cd2.fastCheck.set(369098752, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var focusedGrenade3: en.Grenade = this.focusedGrenade;
                if (focusedGrenade3 == null) {
                    var71 = this.dir;
                } else {
                    var var77: Float = this.cx + this.xr;
                    var71 = ((focusedGrenade3.cx + focusedGrenade3.xr) * 24.0 < var77 * 24.0 ? -1 : 1);
                }
                var var86: Int = (var71 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var86) {
                    this.onDirChange(var86);
                }
                this.dir = var86;
                this.disableGrenadeSkill.playChargeSfx(null, null);
                var play2: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf3.chargeAnim), null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                play2.play(inf3.chargeAnim, 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                var focusedGrenade4: en.Grenade = this.focusedGrenade;
                var targetX: Float = (focusedGrenade4.cx + focusedGrenade4.xr) * 24.0 - this.dir * cast(inf3.props.distance, Float) * 24.0;
                if (this.get_pf() != null) {
                    var var159: Float = this.get_pf().left * 24;
                    var pf: Platform = this.get_pf();
                    var var171: Float = (pf.left + pf.wid - 1 + 1) * 24;
                    if (targetX < var159) {
                        newFootX = var159;
                    } else {
                        if (var171 < targetX) {
                            newFootX = var171;
                        } else {
                            newFootX = targetX;
                        }
                    }
                    this.dashTo(newFootX);
                }
                return;
            };
            this.disableGrenadeSkill.dynOnCharging = function(rtLiftedArg0: Float): Void {
                if (this.focusedGrenade != null) {
                    var focusedGrenade2: en.Grenade = this.focusedGrenade;
                    if (!focusedGrenade2.destroyed) {
                        var focusedGrenade3: en.Grenade = this.focusedGrenade;
                        var var8: Int;
                        if (focusedGrenade3 == null) {
                            var8 = this.dir;
                        } else {
                            var var106: Float = this.cx + this.xr;
                            var8 = ((focusedGrenade3.cx + focusedGrenade3.xr) * 24.0 < var106 * 24.0 ? -1 : 1);
                        }
                        var var114: Int = (var8 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var114) {
                            this.onDirChange(var114);
                        }
                        this.dir = var114;
                        var disableGrenadeSkill2: tool.skill.OldMobSkill = this.disableGrenadeSkill;
                        var var125: Float = disableGrenadeSkill2.chargeMaxF - disableGrenadeSkill2.chargeF;
                        var chargeMaxF2: Float = disableGrenadeSkill2.chargeMaxF;
                        var var127: Float;
                        if (var125 < 0.0) {
                            var127 = 0.0;
                        } else {
                            if (chargeMaxF2 < var125) {
                                var127 = chargeMaxF2;
                            } else {
                                var127 = var125;
                            }
                        }
                        var var129: Float = var127 / slowTimeF;
                        var slowRatio: Float = (var129 < 0.0 ? 0.0 : (var129 > 1.0 ? 1.0 : var129));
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
                            var var59: ((HParticle) -> Void);
                            var59 = this._level.fx._trackEntity;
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
                            followFunction = var59;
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
                                var width2: Int = pT.width;
                                pT.dx = -Std.int(0.5 * pT.width);
                                var height2: Int = pT.height;
                                pT.dy = -Std.int(0.5 * pT.height);
                                p.animXr = 0.5;
                                p.animYr = 0.5;
                                var var223: Float = 16777215 >>> 16;
                                var var229: Float = ((0 >>> 16) - var223) * 1.0;
                                var var230: Float = var223 + var229;
                                p.r = Std.int((var223 + var229 > 0.0 ? var230 + 0.5 : (var230 < 0.0 ? var230 - 0.5 : 0.0))) / 255.0;
                                var var244: Float = 16777215 >>> 8 & 255;
                                var var252: Float = var244 + ((0 >>> 8 & 255) - var244) * 1.0;
                                p.g = Std.int((var252 > 0.0 ? var252 + 0.5 : (var252 < 0.0 ? var252 - 0.5 : 0.0))) / 255.0;
                                var var264: Float = 16777215 & 255;
                                var var269: Float = ((0 & 255) - var264) * 1.0;
                                var var270: Float = var264 + var269;
                                p.b = Std.int((var264 + var269 > 0.0 ? var270 + 0.5 : (var270 < 0.0 ? var270 - 0.5 : 0.0))) / 255.0;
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
                var fxId2: String = inf3.fxId;
                var var27: Float = cast(inf3.execAnimSpd, Float) * this.disableGrenadeSkill.getCastSpeed();
                this.playFx(fxId2, var27, this.disableGrenadeSkill);
                var play2: AnimManager = this.spr.get_anim().play(this.loadToAnim(inf3.execAnim), null, null);
                play2.play(inf3.execAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
                }
                return play2;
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
            var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("removeRoot");
            this.removeRootAtk = this.initMeleeAtk("removeRoot", true, [14], false, null);
            this.removeRootAtk.removeAllAreas();
            this.removeRootAtk.addSurroundingCircle(inf4.radius, inf4.props.x, inf4.props.y);
            this.removeRootAtk.fxStartFrame = -Std.int(13.0 / cast(inf4.chargeAnimSpd, Float));
            this.removeRootAtk.dynOnChargeStart = () -> {
                this.startDelayedBreach();
                var play2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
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
            var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stompAnswer");
            this.groundStompAnswerAtk = super.createOldMobSkill(inf5);
            this.groundStompAnswerAtk.addFrontRect(inf5.radius, cast(inf5.props.height, Float), inf5.props.x, inf5.props.y, null);
            this.groundStompAnswerAtk.dynOnChargeStart = () -> {
                var var4: Int;
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    var4 = this.dir;
                } else {
                    var var38: Float = this.cx + this.xr;
                    var4 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var38 * 24.0 ? -1 : 1);
                }
                var var42: Int = (var4 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var42) {
                    this.onDirChange(var42);
                }
                this.dir = var42;
                var stopOnLastFrame2: AnimManager = this.spr.get_anim().play(inf5.chargeAnim, null, null).stopOnLastFrame();
                if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
                    stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                var fxId2: String = inf5.fxId;
                var var67: Float = cast(inf5.chargeAnimSpd, Float) * this.groundStompAnswerAtk.getCastSpeed();
                this.playFx(fxId2, var67, this.groundStompAnswerAtk);
                Boot.ME.slowMo(inf5.charge, 0.5, null, null);
                this.groundStompAnswerAtk.playChargeSfx(null, null);
                return;
            };
            this.groundStompAnswerAtk.dynOnAttackAnim = function(): AnimManager {
                var play2: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
                }
                return play2;
            };
            this.groundStompAnswerAtk.dynOnChargeComplete = function(): Void { this.groundStompAnswerAtk.playReleaseSfx(null, null); };
            this.groundStompAnswerAtk.dynOnTouchEntity = (inf) -> {
                var var14: Bool;
                var var10: LevelMap;
                var var31: Int;
                var var32: Int;
                var disableGrenadeSkill2: LevelMap;
                var var17: LevelMap;
                var var38: Bool;
                var var231: LevelMap;
                var var233: Int;
                var var236: Int;
                var var42: SpotFlags;
                var var241: Int;
                var var247: LevelMap;
                var var36: LevelMap;
                var var338: LevelMap;
                var var340: Int;
                var dispellAOESkill3: Int;
                var var348: SpotFlags;
                var var352: Int;
                var var357: Bool;
                var var360: Int;
                var var361: Int;
                var var363: Int;
                var var365: Int;
                var var366: Bool;
                var var367: Int;
                var var368: Int;
                var var369: Int;
                var var372: Int;
                var var50: Int;
                var var51: Int;
                var var53: Int;
                var var380: LevelMap;
                var wid2: Int;
                var wid3: Int;
                var var413: LevelMap;
                var var59: Bool;
                var var467: LevelMap;
                var var469: Int;
                var wid4: Int;
                var var472: Int;
                var var61: Bool;
                var var477: SpotFlags;
                var var481: Int;
                var var487: Int;
                var var493: Int;
                var var496: LevelMap;
                var wid5: Int;
                var var518: Bool;
                var wid6: Int;
                var var532: LevelMap;
                var var587: Bool;
                var var589: LevelMap;
                var var591: Int;
                var wid7: Int;
                var var594: Int;
                var var597: Bool;
                var var600: SpotFlags;
                var var604: Int;
                var var610: Int;
                var var614: Int;
                var var615: Int;
                var var616: Int;
                var var617: Int;
                var var62: ((Int, Int) -> Bool);
                var var623: Int;
                var var624: Int;
                var var626: Int;
                var var628: Int;
                var var629: Bool;
                var var630: Int;
                var var631: Int;
                var var632: Int;
                var var633: Int;
                var var637: Int;
                var var641: Int;
                var var642: Int;
                var var643: Int;
                var var644: Bool;
                var var647: Int;
                var var651: Int;
                var var657: Int;
                var var661: Int;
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
                var var99: Bool;
                if (tr0_var13) {
                    var99 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                            var99 = false;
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
                            var99 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var99 = false;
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
                            var99 = tr0_var626;
                        }
                    }
                }
                if (!var99) {
                    return;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf5.power, null);
                tool.atk.AttackUtils.hit(a, inf);
                if (a.hitResult != HitResult.Miss) {
                    var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = inf5.props;
                    if (props2.bump != null) {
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
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("fallTp");
        this.maxFallBeforeTp = cast(inf6.props.max, Int);
        this.maxFallLeniency = cast(inf6.props.count, Int);
        this.fallTpSkill = super.createOldMobSkill(inf6);
        this.fallTpSkill.dynOnExecute = function(rtLiftedArg0: Float): Void {
            this.move.stop();
            var cx2: Int = this.cx;
            var tpDir: Int = (this.middlePoint.cx < cx2 ? -1 : 1);
            var tpDist: Int = Std.int(cast(inf6.props.distance, Float));
            var immunityTime: Null<Float> = inf6.props.duration;
            var waitTime: Null<Float> = inf6.props.duration2;
            if (this._infos == null) {
                var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            var color: Null<Int> = this._infos.props.color;
            var tpPoint: tool.CPoint = this.lastStablePt;
            var var29: Bool;
            if (this.nemesisTarget != null) {
                var var23: LevelMap = (this._level == null ? null : this._level.map);
                var nemesisTargetCx: Int = this.nemesisTarget.cx;
                var var81: Int = this.middlePoint.cy + 1;
                var29 = var23.hasColl(nemesisTargetCx, var81);
            } else {
                var29 = false;
            }
            if (var29) {
                var middlePointCy: Int = this.middlePoint.cy;
                tpPoint.cx = this.nemesisTarget.cx + tpDist * tpDir;
                tpPoint.cy = middlePointCy;
            } else {
                var var104: LevelMap = (this._level == null ? null : this._level.map);
                var tpPointCx: Int = tpPoint.cx;
                var tpPointCy: Int = tpPoint.cy;
                if (var104.hasColl(tpPointCx, tpPointCy)) {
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
                var random2: Int = Std.random(tpReactions.length - 1 + 1);
                var line: String = tpReactions[random2];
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
            var inf7: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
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
                var focusedActive2: en.Active = this.focusedActive;
                var var5: Int;
                if (focusedActive2 == null) {
                    var5 = this.dir;
                } else {
                    var var37: Float = this.cx + this.xr;
                    var5 = ((focusedActive2.cx + focusedActive2.xr) * 24.0 < var37 * 24.0 ? -1 : 1);
                }
                var var41: Bool;
                var var41: Int = (var5 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var41) {
                    this.onDirChange(var41);
                }
                this.dir = var41;
                this.destroyTurretAttack.playChargeSfx(null, null);
                var fxId2: String = inf7.fxId;
                var var55: Float = cast(inf7.chargeAnimSpd, Float) * this.destroyTurretAttack.getCastSpeed();
                this.playFx(fxId2, var55, this.destroyTurretAttack);
                var play2: AnimManager = this.spr.get_anim().play(inf7.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf7.chargeAnimSpd, Float);
                }
                return play2.stopOnLastFrame();
            };
            this.destroyTurretAttack.dynOnCharging = (inf) -> {
                var var30: Int;
                var var30: Float;
                var get2: tool.Cooldown.CdInst;
                var cdInst: tool.Cooldown.CdInst;
                if (this.focusedActive != null) {
                    var focusedActive2: en.Active = this.focusedActive;
                    if (!focusedActive2.destroyed) {
                        this.fxChargeEntity(this.focusedActive, inf, inf7.charge);
                        var focusedActiveCd: tool.Cooldown = this.focusedActive.cd;
                        var30 = Math.ffloor(this.focusedActive.cd.baseFps * 1000.0) / 1000.0;
                        get2 = focusedActiveCd.fastCheck.get(1872756736);
                        if (get2 != null && var30 < get2.frames && false) {} else {
                            if (var30 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    focusedActiveCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    focusedActiveCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var30;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1872756736, var30);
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
                var play2: AnimManager = this.spr.get_anim().play(inf7.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf7.execAnimSpd, Float);
                }
                return play2;
            };
            this.destroyTurretAttack.dynOnInterrupt = function(_arg: Float): en.Active {
                this.focusedActive = null;
                return null;
            };
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "killPet";
            var inf8: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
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
                var var15: AnimInstance;
                var var18: Float;
                var var68: AnimInstance;
                var var75: Float;
                var var127: Int;
                this.startDelayedBreach();
                if (inf8.chargeAnim != null) {
                    var play2: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf8.chargeAnim), null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length-1].speed=(inf8.chargeAnimSpd!=null?cast(inf8.chargeAnimSpd,Float):1.0);
                    }
                    play2.play(inf8.chargeAnim, 99999, true);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length-1].speed=(inf8.chargeAnimSpd!=null?cast(inf8.chargeAnimSpd,Float):1.0);
                    }
                }
                this.killPetSkill.playChargeSfx(null, null);
                this.startHandSmokeS(inf8.charge + inf8.lockAiAfter * 0.5);
                this.focusedPet.spr.get_anim().suspendForF(99999.0);
                hadGravity=this.focusedPet.hasGravity;
                this.focusedPet.hasGravity = false;
                var focusedPet4: Entity = this.focusedPet;
                var var28: Array<Float> = startX;
                var28[0] = (focusedPet4.cx + focusedPet4.xr) * 24.0;
                var focusedPet2: Entity = this.focusedPet;
                var var113: Array<Float> = startY;
                var113[0] = (focusedPet2.cy + focusedPet2.yr) * 24.0;
                var focusedPet3: Entity = this.focusedPet;
                if (focusedPet3 == null) {
                    var127 = this.dir;
                } else {
                    var127=((this.cx+this.xr)*24.0>(focusedPet3.cx+focusedPet3.xr)*24.0?-1:1);
                }
                var var143: Int;
                var var143: Int = (var127 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var143) {
                    this.onDirChange(var143);
                }
                this.dir = var143;
                if (Std.is(this.focusedPet, en.Pet)) {
                    (cast this.focusedPet : en.Pet).lockAiS(99999.0);
                    (cast this.focusedPet : en.Pet).interruptSkills();
                } else {
                    if (Std.is(this.focusedPet, en.pet.PetMob)) {
                        (cast this.focusedPet : en.pet.PetMob).lockAiS(99999.0);
                        (cast this.focusedPet : en.pet.PetMob).interruptSkills();
                    }
                }
                var var168: Array<Float> = targetX;
                var168[0] = (this.cx + this.xr) * 24.0 + this.dir * cast(inf8.props.x, Float) * 24.0;
                return targetY[0]=(this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf8.props.y, Float) * 24.0;
            };
            this.killPetSkill.dynOnCharging = (inf) -> {
                var focusedPet3: Entity;
                var repelBulletSkill4: Bool;
                var var24: Bool;
                var cdInst: tool.Cooldown.CdInst;
                var var192: Float;
                var var264: Bool;
                var var47: Bool;
                var cdInst2: tool.Cooldown.CdInst;
                var lifeS: Float;
                var p: HParticle;
                var pT: h2d.Tile;
                var width2: Int;
                var height2: Int;
                var var370: Int;
                var var370: Float;
                var var376: Int;
                var var376: Float;
                var var377: Bool;
                var var377: Float;
                var var391: Float;
                var var399: Bool;
                var var399: Float;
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
                var var119: Int;
                if (focusedPet4 == null) {
                    var119 = this.dir;
                } else {
                    var var123: Float = this.cx + this.xr;
                    var119 = ((focusedPet4.cx + focusedPet4.xr) * 24.0 < var123 * 24.0 ? -1 : 1);
                }
                var var132: Int = (var119 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var132) {
                    this.onDirChange(var132);
                }
                this.dir = var132;
                var focusedPetCd: tool.Cooldown = this.focusedPet.cd;
                var propsTick: Float = cast(inf8.props.tick, Float);
                var var149: Float = (propsTick + (0.1 - propsTick) * inf) * this.focusedPet.cd.baseFps;
                if (focusedPetCd.fastCheck.exists(-1522532352)) {
                    var24 = true;
                } else {
                    focusedPetCd._setF(-1522532352, var149, false);
                    var24 = false;
                }
                if (!var24) {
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
                    var var190: Float = killPetSkill3.chargeMaxF - killPetSkill3.chargeF;
                    var chargeMaxF2: Float = killPetSkill3.chargeMaxF;
                    if (var190 < 0.0) {
                        var192 = 0.0;
                    } else {
                        if (chargeMaxF2 < var190) {
                            var192 = chargeMaxF2;
                        } else {
                            var192 = var190;
                        }
                    }
                    var var203: Float = var192 / ((this.killPetSkill.chargeMaxF - this.killPetSkill.hitFrame) * this.killPetSkill.chargeMul);
                    var recalRatio: Float = (var203 < 0.0 ? 0.0 : (var203 > 1.0 ? 1.0 : var203));
                    var recalEased: Float = this.interpolate(recalRatio, TType.TEase);
                    var newPosX: Float = startX[0] + (targetX[0] - startX[0]) * recalEased;
                    var newPosY: Float = startY[0] + (targetY[0] - startY[0]) * recalEased;
                    var newCx: Int = Std.int(newPosX / 24.0);
                    var newCy: Int = Std.int(newPosY / 24.0);
                    var map2: LevelMap = this._level.map;
                    if (newCx >= 0 && newCx < map2.wid && newCy >= 0 && newCy < map2.hei) {
                        var264 = map2.collisions[newCx + newCy * map2.wid] & 1 != 0;
                    } else {
                        var264 = true;
                    }
                    if (!var264) {
                        this.focusedPet.cx = newCx;
                        this.focusedPet.cy = newCy;
                        this.focusedPet.xr = (newPosX - this.focusedPet.cx * 24) / 24.0;
                        this.focusedPet.yr = (newPosY - this.focusedPet.cy * 24) / 24.0;
                    }
                }
                var focusedPetCd2: tool.Cooldown = this.focusedPet.cd;
                var var297: Float = 0.04 * this.focusedPet.cd.baseFps;
                if (focusedPetCd2.fastCheck.exists(-1528823808)) {
                    var47 = true;
                } else {
                    focusedPetCd2._setF(-1528823808, var297, false);
                    var47 = false;
                }
                if (!var47) {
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
                    var var78: ((HParticle) -> Void) = this._level.fx._trackEntity;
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
                    var followFunction: ((HParticle) -> Void) = var78;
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
                        width2 = pT.width;
                        pT.dx = -Std.int(0.5 * pT.width);
                        height2 = pT.height;
                        pT.dy = -Std.int(0.5 * pT.height);
                        p.animXr = 0.5;
                        p.animYr = 0.5;
                        var370 = 16777215 >>> 16;
                        var376 = ((0 >>> 16) - var370) * 1.0;
                        var377 = var370 + var376;
                        p.r = Std.int((var370 + var376 > 0.0 ? var377 + 0.5 : (var377 < 0.0 ? var377 - 0.5 : 0.0))) / 255.0;
                        var391 = 16777215 >>> 8 & 255;
                        var399 = var391 + ((0 >>> 8 & 255) - var391) * 1.0;
                        p.g = Std.int((var399 > 0.0 ? var399 + 0.5 : (var399 < 0.0 ? var399 - 0.5 : 0.0))) / 255.0;
                        var var411: Float = 16777215 & 255;
                        var var416: Float = ((0 & 255) - var411) * 1.0;
                        var var417: Float = var411 + var416;
                        p.b = Std.int((var411 + var416 > 0.0 ? var417 + 0.5 : (var417 < 0.0 ? var417 - 0.5 : 0.0))) / 255.0;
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
                var play2: AnimManager = this.spr.get_anim().play(inf8.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf8.execAnimSpd, Float);
                }
                return play2;
            };
            this.killPetSkill.dynOnExecute = (inf) -> {
                var focusedPet7: Entity;
                var var46: Bool;
                var var46: Bool;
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
                        var46 = !(focusedPet7.life > 0 && !focusedPet7.destroyed);
                    } else {
                        var46 = true;
                    }
                } else {
                    var46 = true;
                }
                if (var46) {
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
                var var34: Bool;
                var var45: Bool;
                var var45: Int;
                var var47: Float;
                var var71: Int;
                var var75: Float;
                if (this.focusedPet != null && !this.focusedPet.destroyed) {
                    focusedPet4 = this.focusedPet;
                    var34 = !(focusedPet4.life > 0 && !focusedPet4.destroyed);
                } else {
                    var34 = true;
                }
                if (var34) {
                    return;
                }
                var var37: Bool = hadGravity;
                if (var37) {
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
            var inf9: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
            var attackAnimDone:Bool=false;
            this.dispellAOESkill = super.createOldMobSkill(inf9);
            this.dispellAOESkill.addSurroundingCircle(inf9.radius);
            this.dispellAOESkill.dynOnChargeStart = function(): Void {
                var nemesisTarget2: Entity = this.nemesisTarget;
                var var4: Int;
                if (nemesisTarget2 == null) {
                    var4 = this.dir;
                } else {
                    var4=(this.cx+this.xr)*24.0>(nemesisTarget2.cx+nemesisTarget2.xr)*24.0?-1:1;
                }
                var var56: Int = (var4 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var56) {
                    this.onDirChange(var56);
                }
                this.dir = var56;
                var play2: AnimManager = this.spr.get_anim().play(inf9.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf9.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var var31: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var var6:Float = nemesisTarget4.cx + nemesisTarget4.xr - (this.cx + this.xr);
                    var31 = (var6 < 0.0 ? -var6 : var6) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var31 = false;
                }
                if (var31) {
                    var nemesisTarget5: Entity = this.nemesisTarget;
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var event:Event=this._level.lAudio.playEventAt(this.dispellAOESkill.sfxCharge, (nemesisTarget5.cx+nemesisTarget5.xr)*24.0+cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget3.dir : ((nemesisTarget3.cx+nemesisTarget3.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)),(this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life2: Int = this.life;
                        if (life2 > 0 && !this.destroyed) {
                            return this.dispellAOESkill.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.dispellAOESkill.playChargeSfx(null, null);
                }
                if (inf9.fxId != null) {
                    var fxId2: String = inf9.fxId;
                    var var141: Float = cast(inf9.chargeAnimSpd, Float) * this.dispellAOESkill.getCastSpeed();
                    this.playFx(fxId2, var141, this.dispellAOESkill);
                }
                attackAnimDone=false;
                this.startHandSmokeS(inf9.charge + inf9.lockAiAfter * 0.5);
            };
            this.dispellAOESkill.dynOnCharging = (inf) -> {
                var var6: Bool = attackAnimDone;
                if (!var6) {
                    this.fxChargeHand(inf, inf9.charge);
                }
                return;
            };
            this.dispellAOESkill.dynOnAttackAnim = function(): AnimManager {
                attackAnimDone=true;
                var anim: AnimManager = this.spr.get_anim();
                var var22: Float = 60.0 * inf9.lockAiAfter;
                if (var22 > 0.0) {
                    anim.play(inf9.execAnim, null, null).loop(null);
                    if (!anim.destroyed && anim.stack.length > 0) {
                        anim.stack[anim.stack.length - 1].playDuration = var22;
                    }
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = cast(inf9.execAnimSpd, Float);
                }
                return anim;
            };
            var clearAoeOnCx: ((Int) -> Bool) = function(cx: Int): Bool {
                var var8: pr.Level;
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
            this.dispellAOESkill.dynOnExecute = function(__lam0: Float): (Void -> tool.atk.AttackData) {
                if (this._infos == null) {
                    var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get4;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var var18: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var var60: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    var18 = (var60 < 0.0 ? -var60 : var60) > cast(sfxMaxDistanceCX, Float);
                } else {
                    var18 = false;
                }
                var var17: Float;
                if (var18) {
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
                var fireWall2:en.FireWall=new en.FireWall(this,"dispelAOE",this.cx+this.dir*dist,this.cy,20,inf9.radius,this.dir*cast(inf9.props.speed,Float));
                fireWall2.init();
                var fw: en.FireWall = fireWall2;
                for(i in -2...dist+1) clearAoeOnCx(this.cx+this.dir*i);
                fw.destroyOnBlock = false;
                fw.destroyOnTouch = false;
                fw.playFx = () -> {
                    var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    if (!fw.cd._hasSetF(-1589641216, 0.1 * fw.cd.baseFps, false)) {
                        var fx2: Fx = fw._level.fx;
                        var var51: Float = inf9.radius * 24.0 * 0.5;
                        var hei2: Float = fw.hei;
                        if (this._infos == null) {
                            get3 = Data.mob.byId.get(this.type);
                            this._infos = get3;
                        }
                        fx2.fireWall(fw, var51, hei2, this._infos.props.color, 5.0);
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
                var var45: (Void -> tool.atk.AttackData) = function(): tool.atk.AttackData {
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf9.power, null);
                    ad.addTag(14);
                    ad.addTag(7);
                    return ad;
                };
                fw.createTouchAttack = var45;
                return var45;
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
        var var7: String = spriteName + "_right";
        var var9: LibGroup = (var7 == null ? assetsFx.currentGroup : assetsFx.groups.get(var7));
        var var13: FrameData = (var9 == null ? null : var9.frames[0]);
        var var20: Bool;
        if (var13 != null) {
            var assetsFx2: SpriteLib = Assets.fx;
            var var82: String = spriteName + "_left";
            var var14: LibGroup = (var82 == null ? assetsFx2.currentGroup : assetsFx2.groups.get(var82));
            var13 = (var14 == null ? null : var14.frames[0]);
            var20 = var13 == null;
        } else {
            var20 = true;
        }
        if (var20) {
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillName);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        if (inf.props.height != null) {
            atk.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.x, inf.props.y, null);
        } else {
            atk.addFrontCircle(inf.radius, false, inf.props.x);
        }
        atk.dynNeedFacing = () -> false;
        var var23: Null<Int>;
        if (fxOnStart) {
            var var42: Float = 60.0 * inf.charge;
            var var20: Int;
            if (var42 > 0.0) {
                var var19: Int = Std.int(var42 + 0.5);
                var20 = (var19 < var42 ? var19 + 1 : var19);
            } else {
                if (var42 < 0.0) {
                    var var49: Int = Std.int(var42 - 0.5);
                    var20 = (var49 < var42 ? var49 + 1 : var49);
                } else {
                    var20 = 0;
                }
            }
            var23 = -var20;
        } else {
            var23 = 0;
        }
        atk.fxStartFrame = var23;
        atk.dynOnChargeStart = () -> {
        var var38: Int;
        var var42: Float;
        var play2: AnimManager;
        if (!comboEnder) {
            var var3: en.mob.boss.Queen = this;
            var3.nbQuickStrike--;
            this.initialAttackDone = true;
        }
        if (this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            if (nemesisTarget2 == null) {
                var38 = this.dir;
            } else {
                var42 = this.cx + this.xr;
                var38 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var42 * 24.0 ? -1 : 1);
            }
            var var50: Int = (var38 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var50) {
                this.onDirChange(var50);
            }
            this.dir = var50;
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
            var fxId2: String = inf.fxId;
            var var5: Null<Float>;
            if (fxOnStart) {
                var5 = inf.chargeAnimSpd;
            } else {
                var5 = inf.execAnimSpd;
            }
            var var16: Float = cast(var5, Float) * atk.getCastSpeed();
            this.playFx(fxId2, var16, atk);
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
            var var21: LibGroup;
            if (toIdleAnim == null) {
                var21 = sprLib.currentGroup;
            } else {
                var21 = sprLib.groups.get(toIdleAnim);
            }
            if (var21 != null) {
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
        atk.dynOnExecute = function(__lam0: Float): Void {
            if (this.nemesisTarget == null && atk.getTouchingAreaFor(this.nemesisTarget) == null) {
                this.attackDealtMemory.miss++;
                var nemesisTarget3: Entity = this.nemesisTarget;
                var dir2: Int = this.dir;
                var var9 = nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1);
                if (dir2 != var9) {
                    this.attackDealtMemory.rolledAcross++;
                }
                var nemesisTarget2: Entity = this.nemesisTarget;
                var var55: Float;
                if (nemesisTarget2 == null) {
                    var55 = 99999.0;
                } else {
                    var var57: Float;
                    if (nemesisTarget2 == null) {
                        var57 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var var66: Float = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var var82: Float = this.cy + this.yr - rpHalf * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - rpHalf * nemesisTarget2.hei);
                        var57 = var66 * var66 + var82 * var82;
                    }
                    var55 = Math.sqrt(var57);
                }
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    get2 = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var propsNear: Float = cast(this._infos.props.near, Float);
                if (var55 >= propsNear) {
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
        atk.dynOnTouchEntity = function(__lam0: Entity): Void {
                    var var14: Bool;
            var var103: Bool;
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
            if (Std.is(__lam0, en.inter.Door) || Std.is(__lam0, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = __lam0.cx;
                var tr0_eCy: Int = __lam0.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var103 = this.sightCheckCase(__lam0.cx - 1, __lam0.cy, (null : Null<Int>)) || this.sightCheckCase(__lam0.cx + 1, __lam0.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((__lam0.cx + __lam0.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5) / 24.0);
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
                        var103 = false;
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
                        var103 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var103 = false;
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
                        var103 = tr0_var626;
                    }
                }
            }
            if (!var103) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            for (tag in attackTags) {
                a.addTag(tag);
            }
            tool.atk.AttackUtils.hit(a, __lam0);
            if (a.hitResult != HitResult.Miss) {
                var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = inf.props;
                if (props2.bump != null) {
                    var propsBump: Float = cast(inf.props.bump, Float);
                    if (propsBump > 0.0) {
        __lam0.bump((__lam0 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (__lam0.cx + __lam0.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), -0.1 * cast(inf.props.bump, Float), null);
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
                    if (__lam0.affects[3].length > 0) {
                        var infDx: Float = __lam0.dx;
                        var var740: Int = (infDx > 0.0 ? 1 : (infDx < 0.0 ? -1 : 0));
                        var var743 = this == null ? __lam0.dir : ((__lam0.cx + __lam0.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                        var var794: Bool;
                        if (var740 == var743) {
                            var var759: Float;
                            if (__lam0 == null) {
                                var759 = 99999.0;
                            } else {
                                var var761: Float;
                                if (__lam0 == null) {
                                    var761 = 99999.0;
                                } else {
                                    var rpHalf2 = 0.020833333333333332;
                                    var var772: Float = this.cx + this.xr - (__lam0.cx + __lam0.xr);
                                    var var788: Float = this.cy + this.yr - rpHalf2 * this.hei - (__lam0.cy + __lam0.yr - rpHalf2 * __lam0.hei);
                                    var761 = var772 * var772 + var788 * var788;
                                }
                                var759 = Math.sqrt(var761);
                            }
                            var794 = var759 <= 3.0;
                        } else {
                            var794 = false;
                        }
                        if (var794) {
                            this.attackDealtMemory.rolledAcross++;
                        } else {
                            var var800: Float;
                            if (__lam0 == null) {
                                var800 = 99999.0;
                            } else {
                                var var802: Float;
                                if (__lam0 == null) {
                                    var802 = 99999.0;
                                } else {
                                    var rpHalf3 = 0.020833333333333332;
                                    var var814: Float = this.cx + this.xr - (__lam0.cx + __lam0.xr);
                                    var var832: Float = this.cy + this.yr - rpHalf3 * this.hei - (__lam0.cy + __lam0.yr - rpHalf3 * __lam0.hei);
                                    var802 = var814 * var814 + var832 * var832;
                                }
                                var800 = Math.sqrt(var802);
                            }
                            if (var800 + __lam0.dx > 3.0) {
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
            var var14: Bool;
            if (fx.skill.chargeF > 0.0) {
                var fxSkill: OldSkill = fx.skill;
                var var21: Float;
                if (fxSkill.chargeF <= 0.01) {
                    var21 = 1.0;
                } else {
                    var var25: Float;
                    var25 = 1.0 - fxSkill.chargeF / (fxSkill.chargeMaxF * fxSkill.chargeMul);
                    var21 = (var25 < 0.0 ? 0.0 : (var25 > 1.0 ? 1.0 : var25));
                }
                var14 = var21 >= 1.0;
            } else {
                var14 = true;
            }
            if (var14) {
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
                    var var68: Int;
                    var68 = 0;
                    while (true) {
                        if (var68 >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[var68];
                        var68++;
                        fx.p.kill();
                    }
                }
            case 9:
                if (isActive) {
                    var var74: Int;
                    var74 = 0;
                    while (true) {
                        if (var74 >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[var74];
                        var74++;
                        fx.p.animSpd = 0.0;
                    }
                } else {
                    var var81: Int;
                    var81 = 0;
                    while (true) {
                        if (var81 >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[var81];
                        var81++;
                        var fxSpeed2: Float;
                        fxSpeed2 = fx.speed;
                        var skillCastSpeed: Float;
                        skillCastSpeed = fx.skill.getCastSpeed();
                        fx.p.animSpd = fxSpeed2 * skillCastSpeed;
                    }
                }
            case 10:
                var var91: Int = 0;
                while (true) {
                    if (var91 >= interruptedFx.length) {
                        break;
                    }
                    fx = interruptedFx[var91];
                    var91++;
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
            var var21: Int = super.get_pf().left + 1 - this.cx;
            var pf: Platform = super.get_pf();
            var var30: Int = pf.left + pf.wid - 1 - 1 - this.cx;
            var var31: Int;
            if (dist < var21) {
                var31 = var21;
            } else {
                if (var30 < dist) {
                    var31 = var30;
                } else {
                    var31 = dist;
                }
            }
            dist = var31;
        }
        this._level.fx.dash(this, dirToDash, 7628951);
        super.get_mvWalk().hJumpWithoutChecks(dist, 0.0, this.jumpSpeed);
    }

    public function dashTo(targetX: Float): Void {
        var var20: Float = (this.cx + this.xr) * 24.0 - targetX;
        var dirToDash: Int = (var20 > 0.0 ? 1 : (var20 < 0.0 ? -1 : 0));
        if (super.get_pf() != null) {
            var var27: Float = (super.get_pf().left + 0.5) * 24.0;
            var pf: Platform = super.get_pf();
            var var36: Float = (pf.left + pf.wid - 1 - 0.5) * 24.0;
            var var37: Float;
            if (targetX < var27) {
                var37 = var27;
            } else {
                if (var36 < targetX) {
                    var37 = var36;
                } else {
                    var37 = targetX;
                }
            }
            targetX = var37;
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
            var var55: tool.Team = this._team;
            o = var55.opponentsIterator.reset(var55);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.affects[3].length > 0) {
                continue;
            }
            var var66: Bool;
            if (this.cd.fastCheck.exists(-1533018112)) {
                var lungeAttackArea2: tool.Area = this.lungeAttackArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (lungeAttackArea2.isCircle) {
                            var var18: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                var18 = lungeAttackArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = lungeAttackArea2.relativeTo;
                                var18 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var var23: Bool;
                            if (var18 >= (o1.cx + o1.xr) * 24.0 - o1.radius - lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var96: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var96 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = lungeAttackArea2.relativeTo;
                                    var96 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                var23 = var96 < (o1.cx + o1.xr) * 24.0 + o1.radius + lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var25: Bool;
                            if (var23) {
                                var var127: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var127 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = lungeAttackArea2.relativeTo;
                                        var127 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = lungeAttackArea2.relativeTo;
                                        var127 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var25 = var127 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                var var187: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var187 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = lungeAttackArea2.relativeTo;
                                        var187 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = lungeAttackArea2.relativeTo;
                                        var187 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var66 = var187 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var66 = false;
                            }
                        } else {
                            var var249: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                var249 = lungeAttackArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = lungeAttackArea2.relativeTo;
                                var249 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var var300: Bool;
                            if (var249 >= (o1.cx + o1.xr) * 24.0 - o1.radius - lungeAttackArea2.widPx * 0.5) {
                                var var275: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var275 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = lungeAttackArea2.relativeTo;
                                    var275 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                var300 = var275 < (o1.cx + o1.xr) * 24.0 + o1.radius + lungeAttackArea2.widPx * 0.5;
                            } else {
                                var300 = false;
                            }
                            var var355: Bool;
                            if (var300) {
                                var var302: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var302 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = lungeAttackArea2.relativeTo;
                                        var302 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = lungeAttackArea2.relativeTo;
                                        var302 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var355 = var302 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - lungeAttackArea2.heiPx * 0.5;
                            } else {
                                var355 = false;
                            }
                            if (var355) {
                                var var357: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var357 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = lungeAttackArea2.relativeTo;
                                        var357 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = lungeAttackArea2.relativeTo;
                                        var357 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var66 = var357 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + lungeAttackArea2.heiPx * 0.5;
                            } else {
                                var66 = false;
                            }
                        }
                    } else {
                        if (lungeAttackArea2.isCircle) {
                            var var17: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                var17 = lungeAttackArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = lungeAttackArea2.relativeTo;
                                var17 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var var430: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                var430 = lungeAttackArea2.y;
                            } else {
                                if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = lungeAttackArea2.relativeTo;
                                    var430 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = lungeAttackArea2.relativeTo;
                                    var430 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + lungeAttackArea2.y;
                                }
                            }
                            var var472: Float;
                            var472 = (o1.cx + o1.xr) * 24.0;
                            var var482: Float;
                            var482 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var66 = (var17 - var472) * (var17 - var472) + (var430 - var482) * (var430 - var482) <= (lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var510: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                var510 = lungeAttackArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = lungeAttackArea2.relativeTo;
                                var510 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var var568: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var510 - lungeAttackArea2.widPx * 0.5 - o1.radius * 0.75) {
                                var var540: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var540 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = lungeAttackArea2.relativeTo;
                                    var540 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                var568 = (o1.cx + o1.xr) * 24.0 < var540 + lungeAttackArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var568 = false;
                            }
                            var var626: Bool;
                            if (var568) {
                                var var571: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var571 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = lungeAttackArea2.relativeTo;
                                        var571 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = lungeAttackArea2.relativeTo;
                                        var571 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var626 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var571 - lungeAttackArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var626 = false;
                            }
                            if (var626) {
                                var var629: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    var629 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = lungeAttackArea2.relativeTo;
                                        var629 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = lungeAttackArea2.relativeTo;
                                        var629 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                var66 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var629 + lungeAttackArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var66 = false;
                            }
                        }
                    }
                } else {
                    var66 = false;
                }
            } else {
                var66 = false;
            }
            if (var66 && !o1.cd._hasSetF(-1530920960, 0.5 * o1.cd.baseFps, false)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("lungeAttack").power, null);
                tool.atk.AttackUtils.hit(atk, o1);
                if (atk.hitResult != HitResult.Miss) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                    o1.cancelVelocities();
                    var dir2: Float;
                    dir2 = this.dir;
                    var var753: Float;
                    var753 = (atk.isSuccess() ? 2.0 : 0.3);
                    o1.bump(dir2 * var753, -0.2, null);
                }
                if (atk.hitResult == HitResult.Block) {
                    this.stopDash();
                    this.bump(-this.dir, -0.2, true);
                }
            }
        }
        var var785: Bool;
        if (super.get_pf() != null) {
            if (this.dir == -1) {
                var lungeAttackArea3: tool.Area;
                lungeAttackArea3 = this.lungeAttackArea;
                var var767: Float;
                if (lungeAttackArea3.relativeTo == null) {
                    var767 = lungeAttackArea3.x;
                } else {
                    var relativeTo23: Entity;
                    relativeTo23 = lungeAttackArea3.relativeTo;
                    var767 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + lungeAttackArea3.x * lungeAttackArea3.relativeTo.dir;
                }
                var785 = var767 < super.get_pf().left * 24;
            } else {
                var785 = false;
            }
        } else {
            var785 = true;
        }
        var var814: Bool;
        if (!var785) {
            if (this.dir == 1) {
                var lungeAttackArea4: tool.Area;
                lungeAttackArea4 = this.lungeAttackArea;
                var var790: Float;
                if (lungeAttackArea4.relativeTo == null) {
                    var790 = lungeAttackArea4.x;
                } else {
                    var relativeTo24: Entity;
                    relativeTo24 = lungeAttackArea4.relativeTo;
                    var790 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + lungeAttackArea4.x * lungeAttackArea4.relativeTo.dir;
                }
                var pf: Platform;
                pf = super.get_pf();
                var814 = var790 > (pf.left + pf.wid - 1 + 1) * 24;
            } else {
                var814 = false;
            }
        } else {
            var814 = true;
        }
        if (var814) {
            this.stopDash();
            this._level.viewport.bumpDir(this.dir, 0.5);
            this.bump(this.dir * 0.05, 0.0, null);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var var834: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var834 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var834 = false;
            }
            var var51: Bool;
            if (var834) {
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
                var51 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
            } else {
                var51 = false;
            }
            if (var51) {
                this._level.game.hero.stopClimbing();
                this._level.game.hero.setAffectS(8, 0.5);
            }
        }
    }

    public function stopDash(): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("lungeAttack");
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(33554432);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(-1533018112);
        super.cancelVelocities();
        this.spr.get_anim().stopWithStateAnims();
        var anim: AnimManager = this.spr.get_anim();
        var var41: Float = 60.0 * inf.lockAiAfter;
        if (var41 > 0.0) {
            anim.play(inf.execAnim, null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = var41;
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
        var var67: Float = (this.dir == 1 ? 0.0 : 3.14);
        var var68: Float = ang;
        while (var68 < -3.141592653589793) {
            var68 += 6.283185307179586;
        }
        while (var68 > 3.141592653589793) {
            var68 -= 6.283185307179586;
        }
        var var74: Float = var67;
        while (var74 < -3.141592653589793) {
            var74 += 6.283185307179586;
        }
        while (var74 > 3.141592653589793) {
            var74 -= 6.283185307179586;
        }
        var var80: Float = var68 - var74;
        while (var80 < -3.141592653589793) {
            var80 += 6.283185307179586;
        }
        while (var80 > 3.141592653589793) {
            var80 -= 6.283185307179586;
        }
        if (Math.PI * 0.4 < (var80 < 0.0 ? -var80 : var80)) {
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
        var var30: Int = e.cx + dir * 0;
        var eCy: Int = e.cy;
        if (map2.hasColl(var30, eCy)) {
            return false;
        }
        var map3: LevelMap = this._level.map;
        var var48: Int = e.cx + dir;
        var eCy2: Int = e.cy;
        if (map3.hasColl(var48, eCy2)) {
            return false;
        }
        var map4: LevelMap = this._level.map;
        var var70: Int = e.cx + dir * 2;
        var eCy3: Int = e.cy;
        if (map4.hasColl(var70, eCy3)) {
            return false;
        }
        return true;
    }

    public function chainComboAttack(canQuickMove: Bool): Void {
        if (this.nbQuickStrike > 0) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gapCloser");
            if (canQuickMove) {
                var random2: Float;
                random2 = Math.random();
                if (this.nbTeleport / this.nbQuickStrike >= random2 && this.canTpBehind(this.nemesisTarget) && this.swapSkill != null) {
                    this.nbTeleport--;
                    super.queueAttack(this.swapSkill, false, null);
                } else {
                    var var20: Bool;
                    if (this.nemesisTarget != null) {
                        var nemesisTarget2: Entity;
                        nemesisTarget2 = this.nemesisTarget;
                        var var35: Float;
                        if (nemesisTarget2 == null) {
                            var35 = 99999.0;
                        } else {
                            var var37: Float;
                            if (nemesisTarget2 == null) {
                                var37 = 99999.0;
                            } else {
                                var var44: Float;
                                var44 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                                var var57: Float;
                                var57 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                                var37 = var44 * var44 + var57 * var57;
                            }
                            var35 = Math.sqrt(var37);
                        }
                        var20 = var35 + this.nemesisTarget.dx * cast(inf.props.move, Float) > cast(inf.props.triggerDistance, Float);
                    } else {
                        var20 = false;
                    }
                    if (var20 && this.gapCloserSkill != null) {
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
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gapCloser");
            var nextAtk: tool.skill.OldMobSkill = this.antiShieldAttacksDeck.peek();
            var isFar: Bool;
            if (this.nemesisTarget != null) {
                var nemesisTarget2: Entity;
                nemesisTarget2 = this.nemesisTarget;
                var var12: Float;
                if (nemesisTarget2 == null) {
                    var12 = 99999.0;
                } else {
                    var var28: Float;
                    if (nemesisTarget2 == null) {
                        var28 = 99999.0;
                    } else {
                        var var35: Float;
                        var35 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var var48: Float;
                        var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                        var28 = var35 * var35 + var48 * var48;
                    }
                    var12 = Math.sqrt(var28);
                }
                isFar = var12 + this.nemesisTarget.dx * cast(inf.props.move, Float) > cast(inf.props.triggerDistance, Float);
            } else {
                isFar = true;
            }
            var needClose: Bool = this.needsCloseUp(nextAtk);
            if (canQuickMove) {
                var random2: Float;
                random2 = Math.random();
                var var66: Float;
                var66 = this.nbTeleport / this.nbQuickStrike;
                if (var66 >= random2 && this.canTpBehind(this.nemesisTarget)) {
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
        var shieldAnnoyanceLevel2: Int = this.shieldAnnoyanceLevel;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var chanceOfShieldFury: Float = shieldAnnoyanceLevel2 / cast(this._infos.props.actionCost, Float);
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
        var bossLevel2: Int = this.bossLevel;
        var var10: Int = switch (bossLevel2) {
            case 1: 1;
            case 3: 1 + Std.random(2);
            case 5: 2 + Std.random(2);
            case 7: 1 + Std.random(5);
            default: 1;
        }
        this.nbCombo = var10;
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
            var activeCutLines2: Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }> = cast this.activeCutLines;
            activeCutLines2.splice(0, activeCutLines2.length);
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
        var bossLevel2: Int = this.bossLevel;
        var chance: Float = switch (bossLevel2) {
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
        var var2: Array<en.Bullet> = ([] : Array<en.Bullet>);
        for (var12 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (var12.parent == q.nemesisTarget && !q.isIgnoredBullet(var12)) {
                var var24: Int = (q == null ? var12.dir : (((q.cx + q.xr) * 24.0 < (var12.cx + var12.xr) * 24.0) ? -1 : 1));
                if (var24 == var12.dir && !var12.atk.hasTag(12)) {
                    var2.push(var12);
                }
            }
        }
        return var2;
    }

    public function detectedUrgentThreat(): Bool {
        var var19: tool.Area;
        var var77: tool.Area;
        var var83: Bool;
        var var753: Bool;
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
            var83 = false;
        } else {
            var findChargingWeapon3: tool.Cooldown.Weapon = this._level.game.hero.weaponsManager.findChargingWeapon();
            if (findChargingWeapon3.areas != null) {
                var19 = findChargingWeapon3.areas[findChargingWeapon3.get_cycle()];
            } else {
                var19 = null;
            }
            if (var19 != null) {
                var findChargingWeapon2: tool.Cooldown.Weapon = this._level.game.hero.weaponsManager.findChargingWeapon();
                if (findChargingWeapon2.areas != null) {
                    var77 = findChargingWeapon2.areas[findChargingWeapon2.get_cycle()];
                } else {
                    var77 = null;
                }
                var83 = var77.hits(this);
            } else {
                var83 = true;
            }
        }
        if (var83) {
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
                    var753 = (grenadeDx > 0.0 ? 1 : (grenadeDx < 0.0 ? -1 : 0)) == ((grenade.cx + grenade.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    var753 = false;
                }
                if (var753 && this.disableGrenadeSkill.getTouchingAreaFor(grenade) != null) {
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
        var var54: Bool;
        if (this.focusedPet != null) {
            var focusedPet2: Entity = this.focusedPet;
            var54 = !(focusedPet2.life > 0 && !focusedPet2.destroyed);
        } else {
            var54 = true;
        }
        if (var54) {
            var var14: Array<en.Pet> = pr.Level.inlineL41(this._level.entitiesByClass, 48197);
            var pet: en.Pet;
            if (var14.length > 0) {
                pet = var14[0];
                this.focusedPet = pet;
                return this.killPetSkill;
            }
            var var66: Array<en.pet.PetMob> = pr.Level.inlineL41(this._level.entitiesByClass, 35936);
            if (var66.length > 0) {
                var pet1: en.pet.PetMob;
                pet1 = var66[0];
                this.focusedPet = pet1;
                return this.killPetSkill;
            }
        }
        if (this.destroyTurretAttack.isReady()) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("destroyTurret");
            for (turret in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30318) : Array<en.Active>)) {
                var nemesisTarget4: Entity;
                nemesisTarget4 = this.nemesisTarget;
                var var86: Int = (turret == null ? this.dir : ((turret.cx + turret.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var var96: Int = (nemesisTarget4 == null ? this.dir : ((nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var var32: Bool;
                if (var86 == var96) {
                    var var110: Float;
                    if (turret == null) {
                        var110 = 99999.0;
                    } else {
                        var var112: Float;
                        if (turret == null) {
                            var112 = 99999.0;
                        } else {
                            var var119: Float;
                            var119 = this.cx + this.xr - (turret.cx + turret.xr);
                            var var132: Float;
                            var132 = this.cy + this.yr - 0.020833333333333332 * this.hei - (turret.cy + turret.yr - 0.020833333333333332 * turret.hei);
                            var112 = var119 * var119 + var132 * var132;
                        }
                        var110 = Math.sqrt(var112);
                    }
                    var nemesisTarget2: Entity;
                    nemesisTarget2 = this.nemesisTarget;
                    var var138: Float;
                    if (nemesisTarget2 == null) {
                        var138 = 99999.0;
                    } else {
                        var var140: Float;
                        if (nemesisTarget2 == null) {
                            var140 = 99999.0;
                        } else {
                            var var150: Float;
                            var150 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                            var var164: Float;
                            var164 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                            var140 = var150 * var150 + var164 * var164;
                        }
                        var138 = Math.sqrt(var140);
                    }
                    var32 = var110 < var138;
                } else {
                    var32 = true;
                }
                var var33: Bool;
                if (!var32) {
                    if (this.nemesisTarget != null) {
                        var nemesisTarget5: Entity;
                        nemesisTarget5 = this.nemesisTarget;
                        var var172: Float;
                        if (turret == null) {
                            var172 = 99999.0;
                        } else {
                            var var174: Float;
                            if (turret == null) {
                                var174 = 99999.0;
                            } else {
                                var var184: Float;
                                var184 = nemesisTarget5.cx + nemesisTarget5.xr - (turret.cx + turret.xr);
                                var var199: Float;
                                var199 = nemesisTarget5.cy + nemesisTarget5.yr - 0.020833333333333332 * nemesisTarget5.hei - (turret.cy + turret.yr - 0.020833333333333332 * turret.hei);
                                var174 = var184 * var184 + var199 * var199;
                            }
                            var172 = Math.sqrt(var174);
                        }
                        var33 = var172 >= cast(inf.props.distance, Float);
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = true;
                }
                if (var33) {
                    this.focusedActive = turret;
                    this._level.fx.secretHint((turret.cx + turret.xr) * 24.0, (turret.cy + turret.yr) * 24.0 - turret.hei * 0.5, 16755200, 1.0);
                    this._level.fx.attackAnnounceFree((turret.cx + turret.xr) * 24.0, (turret.cy + turret.yr) * 24.0 - turret.hei * 0.5, null);
                    turret.colorBlink(16750848, 1.0, 0.4);
                    turret.delayer.addS(null, function() {
        if (turret != null) {
            turret.colorBlink(16750848, 1.0, 0.1);
        }
    }, 0.4);
                    var var40: Bool;
                    if (this.nemesisTarget != null) {
                        var nemesisTarget6: Entity;
                        nemesisTarget6 = this.nemesisTarget;
                        var nemesisTarget3: Entity;
                        nemesisTarget3 = this.nemesisTarget;
                        var var263: Int;
                        var263 = ((this.cx + this.xr) * 24.0 < (nemesisTarget6.cx + nemesisTarget6.xr) * 24.0 ? -1 : 1);
                        var var264: Int = (turret == null ? nemesisTarget3.dir : ((turret.cx + turret.xr) * 24.0 < (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1));
                        var40 = var263 != var264;
                    } else {
                        var40 = false;
                    }
                    if (var40) {
                        var var277: Int = (turret == null ? this.dir : ((turret.cx + turret.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        var var291: Int;
                        var291 = (var277 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var291) {
                            this.onDirChange(var291);
                        }
                        this.dir = var291;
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
            var var70: Int = this.cx - this.middlePoint.cx;
            if ((var70 < 0 ? -var70 : var70) > 1) {
                var targetPf: Platform = (super.get_pf() != null ? super.get_pf() : this.lastPf);
                if (targetPf != null) {
                    if (this.move.canGoto(this.middlePoint.cx, targetPf.walkY)) {
                        this.move.goto(this.middlePoint.cx, targetPf.walkY);
                    } else {
                        var doorSocle: en.active.EtheralDoorSocle;
                        doorSocle = super.getNearestEtheralDoor();
                        if (doorSocle != null) {
                            var var87: Float;
                            var87 = doorSocle.cx + doorSocle.xr - (this.cx + this.xr);
                            if (((var87 < 0.0 ? -var87 : var87)) > 1.0) {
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
                this.dir = rtDirection;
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
                var var58: Bool;
                if (!this.initialAttackDone && this.nemesisTarget != null) {
                    var nemesisTarget2: Entity;
                    nemesisTarget2 = this.nemesisTarget;
                    var var151: Float;
                    if (nemesisTarget2 == null) {
                        var151 = 99999.0;
                    } else {
                        var var153: Float;
                        if (nemesisTarget2 == null) {
                            var153 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var var161: Float;
                            var161 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                            var var174: Float;
                            var174 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
                            var153 = var161 * var161 + var174 * var174;
                        }
                        var151 = Math.sqrt(var153);
                    }
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var58 = var151 > cast(this._infos.props.near, Float);
                } else {
                    var58 = false;
                }
                var var205: Bool;
                if (var58) {
                    var var60: Bool;
                    if (this.nemesisTarget.cy < this.cy) {
                        var dist: Float = Math.abs(this.nemesisTarget.cx - this.cx);
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        var60 = dist < cast(this._infos.props.near, Float);
                    } else {
                        var60 = false;
                    }
                    var205 = !var60;
                } else {
                    var205 = false;
                }
                if (var205) {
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
                var var220: Bool;
                if (this.focusedActive != null) {
                    var focusedActive2: en.Active;
                    focusedActive2 = this.focusedActive;
                    var220 = focusedActive2.life > 0 && !focusedActive2.destroyed;
                } else {
                    var220 = false;
                }
                if (var220 && this.destroyTurretAttack != null) {
                    if (this.destroyTurretAttack.getTouchingAreaFor(this.focusedActive) != null) {
                        super.queueAttack(this.destroyTurretAttack, false, null);
                        this.move.stop();
                    } else {
                        if (super.get_mvWalk().curJump == null) {
                            var focusedActive3: Entity;
                            focusedActive3 = this.focusedActive;
                            this.move.goto(this.focusedActive.cx - ((focusedActive3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive3.cx + focusedActive3.xr) * 24.0 ? -1 : 1))) * 2, this.cy);
                            var var273: Bool;
                            if (Math.abs(this.focusedActive.cx - this.cx) <= 2.0) {
                                var focusedActive4: en.Active;
                                focusedActive4 = this.focusedActive;
                                var273 = this.dir != ((focusedActive4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive4.cx + focusedActive4.xr) * 24.0 ? -1 : 1)));
                            } else {
                                var273 = false;
                            }
                            if (var273) {
                                var focusedActive5: en.Active;
                                focusedActive5 = this.focusedActive;
                                var var289: Int;
                                var289 = (((focusedActive5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive5.cx + focusedActive5.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var289) {
                                    this.onDirChange(var289);
                                }
                                this.dir = var289;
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
                    var breachResistance2: Float;
                    breachResistance2 = super.getOldSkillInfos(s.id).breachResistance;
                    if (breachResistance2 < 1.0) {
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
                var attackReceivedMemory2: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
                attackReceivedMemory2.zone++;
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
        var var55: Float;
        var var58: Float;
        var var22: Float;
        var var68: Float;
        var var80: Float;
        var var93: Float;
        var var96: Float;
        var var112: Float;
        var var120: Float;
        this._level.fx.outOfScreenDeath(this, 13417215);
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/enm/queen_fall.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        super.removeAllAffects(22);
        var var14: Array<Float> = [500.0];
        var rangeRng: libs.Rand = null;
        if (var14.length == 1) {
            if (Cdb.NO_RANDOM) {
                var55 = var14[0];
            } else {
                var58 = var14[0];
                if (rangeRng == null) {
                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var68 = (rangeRng.seed * 16807.0) % 2147483647.0;
                    rangeRng.seed = var68;
                    var22 = 0.9 + ((Std.int(var68) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var80 = var58 * var22;
                if (Type.typeof(var14[0]) == Type.ValueType.TInt) {
                    var93 = Std.int((var80 > 0.0 ? var80 + 0.5 : (var80 < 0.0 ? var80 - 0.5 : 0.0)));
                } else {
                    var93 = var80;
                }
                var55 = var93;
            }
        } else {
            if (rangeRng == null) {
                var96 = var14[0];
                var rangeUpper: Float = var14[1];
                var55 = var96 + Math.random() * (rangeUpper - var96);
            } else {
                var112 = var14[0];
                var120 = (rangeRng.seed * 16807.0) % 2147483647.0;
                rangeRng.seed = var120;
                var55 = var112 + ((Std.int(var120) & 1073741823) : Int) % 10007 / 10007.0 * (var14[1] - var112);
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, var55, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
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
        var var8: LevelMap = (this._level == null ? null : this._level.map);
        var lastStablePtCx: Int = this.lastStablePt.cx;
        var lastStablePtCy: Int = this.lastStablePt.cy;
        if (var8.hasColl(lastStablePtCx, lastStablePtCy)) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            lastStablePt2.cx = this.middlePoint.cx;
            lastStablePt2.cy = this.middlePoint.cy;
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
        var var32: Null<Float> = (this.dir == 1 ? 0.25 : 0.75);
        this.setPosCase(lastStablePtCx2, lastStablePtCy2, var32, cast 1);
        super.colorBlink(13417215, 0.9, immunityS * 0.25);
        this._level.fx.petSpawn(this, 13417215);
        var attackReceivedMemoryFall: Int = this.attackReceivedMemory.fall;
        if (attackReceivedMemoryFall < this.maxFallBeforeTp) {
            var attackReceivedMemory2: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
            attackReceivedMemory2.fall++;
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
        var var4: Int = Std.int(cast 2);
        switch (var4) {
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
            var sbQueenFx2: HSpriteBatch = this.sbQueenFx;
            if (sbQueenFx2 != null && sbQueenFx2.parent != null) {
                sbQueenFx2.parent.removeChild(sbQueenFx2);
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
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        return !var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.dy > 0.2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("lunge", 4, null, () -> this.cd.fastCheck.exists(33554432));
        this.spr.get_anim().registerStateAnim("backDash", 3, null, function(): Bool {
        var var16: Float;
        var get2: Int;
        var var10: Int = -this.dir;
        if (this.get_mvWalk() != null && this.get_mvWalk().curJump != null) {
            var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
            if (mvWalk.curJump != null) {
                var16 = mvWalk.curJump.tx - mvWalk.curJump.fx;
                get2 = (var16 > 0.0 ? 1 : (var16 < 0.0 ? -1 : 0));
            } else {
                get2 = 1;
            }
        } else {
            return false;
        }
        return var10 == get2;
    });
        this.spr.get_anim().registerStateAnim("dash", 2, null, function(): Bool {
        var mvWalk: tool.mv.MobWalk;
        var var15: Float;
        var var7: Int;
        if (!this.isWalking()) {
            var arg0Dir: Int = this.dir;
            if (this.get_mvWalk() != null && this.get_mvWalk().curJump != null) {
                mvWalk = this.get_mvWalk();
                if (mvWalk.curJump != null) {
                    var15 = mvWalk.curJump.tx - mvWalk.curJump.fx;
                    var7 = (var15 > 0.0 ? 1 : (var15 < 0.0 ? -1 : 0));
                } else {
                    var7 = 1;
                }
            } else {
                return false;
            }
            return arg0Dir == var7;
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
        var var9: Float = w2 < 0.0 ? 0.0 : (w2 > 1.0 ? 1.0 : w2);
        var var103: Int = Std.int(var9 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        var var15: Float = x2 < 0.0 ? 0.0 : (x2 > 1.0 ? 1.0 : x2);
        var var109: Int = var103 | Std.int(var15 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        var var21: Float = y2 < 0.0 ? 0.0 : (y2 > 1.0 ? 1.0 : y2);
        var var116: Int = var109 | Std.int(var21 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        var var26: Float = z2 < 0.0 ? 0.0 : (z2 > 1.0 ? 1.0 : z2);
        var var124: Int = (var116 | Std.int(var26 * 255.0 + 0.499)) & 16777215;
        var var133: Float = (var124 >> 16 & 255) / 255.0;
        var var135: Float = (var124 >> 8 & 255) / 255.0;
        var var137: Float = (var124 & 255) / 255.0;
        var var138: Float;
        if (var135 >= var133 && var137 >= var133) {
            var138 = var133;
        } else {
            if (var137 >= var135) {
                var138 = var135;
            } else {
                var138 = var137;
            }
        }
        var var34: Float;
        if (var133 >= var135 && var133 >= var137) {
            var34 = var133;
        } else {
            if (var135 >= var137) {
                var34 = var135;
            } else {
                var34 = var137;
            }
        }
        var var35: Float = var34 - var138;
        var var36: Float = 0.0;
        var var37: Float = 0.0;
        if (var35 != 0.0) {
            var37 = var35 / var34;
            var var144: Float = ((var34 - var133) / 6.0 + var35 / 2.0) / var35;
            var var150: Float = ((var34 - var135) / 6.0 + var35 / 2.0) / var35;
            var var156: Float = ((var34 - var137) / 6.0 + var35 / 2.0) / var35;
            if (var133 == var34) {
                var36 = var156 - var150;
            } else {
                if (var135 == var34) {
                    var36 = 0.3333333333333333 + var144 - var156;
                } else {
                    if (var137 == var34) {
                        var36 = 0.6666666666666666 + var150 - var144;
                    }
                }
            }
            if (var36 < 0.0) {
                var36 += 1.0;
            }
            if (var36 > 1.0) {
                var36 -= 1.0;
            }
        }
        var var46: Int;
        var var177: Int;
        var var178: Int;
        var var179: Int;
        if (var37 == 0.0) {
            var46 = Math.round(0.1 * 255.0);
            var177 = var46;
            var178 = var46;
            var179 = var46;
        } else {
            var var181: Float = var36 * 6.0;
            var46 = Math.floor(var181);
            var var183: Float = 0.1 * (1.0 - var37);
            var var185: Float = 0.1 * (1.0 - var37 * (var181 - var46));
            var var191: Float = 0.1 * (1.0 - var37 * (1.0 - (var181 - var46)));
            var var192: Float;
            var var193: Float;
            var var194: Float;
            if (var46 == 0 || var46 == 6) {
                var192 = 0.1;
                var193 = var191;
                var194 = var183;
            } else if (var46 == 1) {
                var192 = var185;
                var193 = 0.1;
                var194 = var183;
            } else if (var46 == 2) {
                var192 = var183;
                var193 = 0.1;
                var194 = var191;
            } else if (var46 == 3) {
                var192 = var183;
                var193 = var185;
                var194 = 0.1;
            } else if (var46 == 4) {
                var192 = var191;
                var193 = var183;
                var194 = 0.1;
            } else {
                var192 = 0.1;
                var193 = var183;
                var194 = var185;
            }
            var179 = Math.round(var192 * 255.0);
            var178 = Math.round(var193 * 255.0);
            var177 = Math.round(var194 * 255.0);
        }
        this.headBlack = var179 << 16 | var178 << 8 | var177;
        if (this.headPool != null) {
            this.headPool.dispose();
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headPool = new ParticlePool(assetsFx.pages[0], 100, 30);
        if (this.headNormalSb != null) {
            var headNormalSb2: HSpriteBatch = this.headNormalSb;
            if (headNormalSb2 != null && headNormalSb2.parent != null) {
                headNormalSb2.parent.removeChild(headNormalSb2);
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
            var headAddSb2: HSpriteBatch = this.headAddSb;
            if (headAddSb2 != null && headAddSb2.parent != null) {
                headAddSb2.parent.removeChild(headAddSb2);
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
        var var74: Null<Int> = 0;
        var var75: Null<Float> = 0.5;
        var var76: Null<Float> = 0.5;
        var smooth: Null<Bool> = null;
        var parent2: h2d.Object<Dynamic> = null;
        if (var76 == null) {
            var76 = 0.0;
        }
        if (var75 == null) {
            var75 = 0.0;
        }
        if (var74 == null) {
            var74 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxLineWhiteSharp", var74);
        if (parent2 != null) {
            parent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var75, Float);
        pivot2.centerFactorY = cast(var76, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.rotation = 1.57;
        this.eye.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN_HERO);
        if (this.eyeLeft != null) {
            var eyeLeft3: HSprite = this.eyeLeft;
            if (eyeLeft3 != null && eyeLeft3.parent != null) {
                eyeLeft3.parent.removeChild(eyeLeft3);
            }
        }
        var var267: Null<Int> = 0;
        var var269: Null<Float> = 0.5;
        var var86: Null<Float> = 0.5;
        var smooth2: Null<Bool> = null;
        var parent3: h2d.Object<Dynamic> = null;
        if (var86 == null) {
            var86 = 0.0;
        }
        if (var269 == null) {
            var269 = 0.0;
        }
        if (var267 == null) {
            var267 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxSmallStar", var267);
        if (parent3 != null) {
            parent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var269, Float);
        pivot3.centerFactorY = cast(var86, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.eyeLeft = hSprite2;
        var eyeLeft2: HSprite = this.eyeLeft;
        eyeLeft2.posChanged = true;
        eyeLeft2.rotation = 1.57;
        this.eyeLeft.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.eyeLeft, Const.DP_ROOM_MAIN_HERO);
        if (this.eyeRight != null) {
            var eyeRight3: HSprite = this.eyeRight;
            if (eyeRight3 != null && eyeRight3.parent != null) {
                eyeRight3.parent.removeChild(eyeRight3);
            }
        }
        var var296: Null<Int> = 0;
        var var298: Null<Float> = 0.5;
        var var93: Null<Float> = 0.5;
        var smooth3: Null<Bool> = null;
        var parent4: h2d.Object<Dynamic> = null;
        if (var93 == null) {
            var93 = 0.0;
        }
        if (var298 == null) {
            var298 = 0.0;
        }
        if (var296 == null) {
            var296 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, "fxSmallStar", var296);
        if (parent4 != null) {
            parent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var298, Float);
        pivot4.centerFactorY = cast(var93, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
        this.eyeRight = hSprite3;
        var eyeRight2: HSprite = this.eyeRight;
        eyeRight2.posChanged = true;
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
        var var10: Bool = Math.isNaN(p.data0);
        if (var10) {
            p.data0 = 1.0;
        }
        if (!Math.isNaN(p.data1)) {
            var var18: Float = p.x + (queen.get_handX() - p.data1) * p.data0;
            var var24: Float = p.y + (queen.get_handY() - p.data2) * p.data0;
            p.x = var18;
            p.y = var24;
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
            var var72: Float = cos(ang);
            var var92: Float = handX + var72 * dist1;
            var var93: Float = sin(ang);
            p = fx.allocTop(tile, var92, handY + var93 * dist1, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = 2.0;
            p.scaleY = 1.0;
            p.ds = 0.5;
            p.dsFrict = 0.95;
            p.scaleMul = 0.75;
            p.setFadeS(2.0, 0.0, lifeS);
            p.colorAnimS(color1, color2, totalChargeDuration1 * (1.0 - ratio1));
            var pY: Float = p.y;
            var var108: Float = handY - p.y;
            var pX: Float = p.x;
            var var111: Float = Math.atan2(var108, handX - p.x);
            var var112: Float = Math.cos(var111);
            p.dx = var112 * 6.0;
            var var115: Float = Math.sin(var111);
            p.dy = var115 * 6.0;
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
            var var138: Float = cos(ang);
            var var85: Float = sin(ang);
            p = fx.allocTop(tile2, handX + var138 * dist2, handY + var85 * dist2, (null : { var __alloc: Int; }));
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
        var var88: Float = (e.cx + e.xr) * 24.0;
        var var98: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        var lastRatioRaw: Float = this.lastChargeRatio;
        var var41: ((HParticle) -> Void) = this._level.fx._trackEntity;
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
        var handX: Float = var88;
        var handY: Float = var98;
        var ratio1: Float = ratio;
        var lastRatio: Float = lastRatioRaw;
        var totalChargeDuration1: Float = totalChargeDuration;
        var followFunction: ((HParticle) -> Void) = var41;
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
            var var74: Float = cos(ang);
            var var107: Float = handX + var74 * dist1;
            var var108: Float = sin(ang);
            p = fx.allocTop(tile, var107, handY + var108 * dist1, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = 2.0;
            p.scaleY = 1.0;
            p.ds = 0.5;
            p.dsFrict = 0.95;
            p.scaleMul = 0.75;
            p.setFadeS(2.0, 0.0, lifeS);
            p.colorAnimS(color1, color2, totalChargeDuration1 * (1.0 - ratio1));
            var var126: Float = Math.atan2(handY - p.y, handX - p.x);
            var var127: Float = Math.cos(var126);
            p.dx = var127 * 6.0;
            var var130: Float = Math.sin(var126);
            p.dy = var130 * 6.0;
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
            var var153: Float = cos(ang);
            var var87: Float = sin(ang);
            p = fx.allocTop(tile2, handX + var153 * dist2, handY + var87 * dist2, (null : { var __alloc: Int; }));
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
        var var7: AnimInstance = this.spr.get_anim().stack[0];
        if (var7 != null) {
            var group2: String = this.spr.get_anim().stack[0].group;
            if (group2 == "run") {
                var play2: AnimManager;
                play2 = this.spr.get_anim().play("runVolte", null, null);
                var var33: Float;
                var33 = this.spr.get_anim().getDurationS(60.0) / this.getVolteDelay();
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = var33;
                }
            }
        }
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos2: tool.FPoint = this.lastHeadPos;
            lastHeadPos2.x = 0.0;
            lastHeadPos2.y = 0.0;
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos2: tool.FPoint = this.lastHeadPos;
            lastHeadPos2.x = 0.0;
            lastHeadPos2.y = 0.0;
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var225: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var activeCutLines2: Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }> = cast this.activeCutLines;
            activeCutLines2.splice(0, activeCutLines2.length);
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
        var var134: Float;
        if (gameHero2 == null) {
            var134 = 99999.0;
        } else {
            var var136: Float;
            if (gameHero2 == null) {
                var136 = 99999.0;
            } else {
                var rpHalf = 0.020833333333333332;
                var var143: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var var156: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero2.cy + gameHero2.yr - rpHalf * gameHero2.hei);
                var136 = var143 * var143 + var156 * var156;
            }
            var134 = Math.sqrt(var136);
        }
        if (var134 <= 5.0) {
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
                            var var48: String;
                            switch (itemKind) {
                                case Weapon(enumParam252):
                                    var48 = enumParam252;
                                case Active(enumParam253):
                                    var48 = enumParam253;
                                case Talisman(enumParam254):
                                    var48 = enumParam254;
                                case BagItem(enumParam255):
                                    var48 = enumParam255;
                                case __D_Passive:
                                    var48 = null;
                                case Consumable(enumParam256):
                                    var48 = enumParam256;
                                case PreciousLoot(enumParam257):
                                    var48 = enumParam257;
                                case Meta(enumParam258):
                                    var48 = enumParam258;
                                case Perk(enumParam259):
                                    var48 = enumParam259;
                                case Skin(enumParam260):
                                    var48 = enumParam260;
                                case Head(enumParam261):
                                    var48 = enumParam261;
                                case Aspect(enumParam262):
                                    var48 = enumParam262;
                                case BossRushStatueUnlock(enumParam263):
                                    var48 = enumParam263;
                            }
                            item._itemData = dataItem.byId.get(var48);
                        }
                        var225 = (cast item._itemData);
                        if (var225.group == 9) {
                            if (var225.id == "BossRune1" || var225.id == "BossRune2" || var225.id == "BossRune3" || var225.id == "BossRune4" || var225.id == "BossRune5") {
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
            pickBossCellThenDo = function(__lam0: Void -> Void): Void {
                if (!this._level.game.hero.inventory.hasAspect() && bossCell != null) {
                    var gameCurLevel: pr.Level = this._level.game.curLevel;
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    var kind2: tool.InventItemKind = bossCell.kind;
                    var var15: String;
                    switch (kind2) {
                        case Weapon(enumParam52):
                            var15 = enumParam52;
                        case Active(enumParam53):
                            var15 = enumParam53;
                        case Talisman(enumParam54):
                            var15 = enumParam54;
                        case BagItem(enumParam55):
                            var15 = enumParam55;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam56):
                            var15 = enumParam56;
                        case PreciousLoot(enumParam57):
                            var15 = enumParam57;
                        case Meta(enumParam58):
                            var15 = enumParam58;
                        case Perk(enumParam59):
                            var15 = enumParam59;
                        case Skin(enumParam60):
                            var15 = enumParam60;
                        case Head(enumParam61):
                            var15 = enumParam61;
                        case Aspect(enumParam62):
                            var15 = enumParam62;
                        case BossRushStatueUnlock(enumParam63):
                            var15 = enumParam63;
                    }
                    var bossCellEntity: en.loot.BossCell = new en.loot.BossCell(gameCurLevel, cx2, cy2, var15);
                    bossCellEntity.init();
                    bossCellEntity.hasGravity = false;
                    this._level.viewport.track(this._level.game.hero, null);
                    this._level.game.hero.pickItem(bossCellEntity, bossCell, (_arg) -> __lam0());
                } else {
                    __lam0();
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
        var bossLevel2: Int = this.bossLevel;
        var delayMul: Null<Float>;
        switch (bossLevel2) {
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
        var bossLevel2: Int = this.bossLevel;
        var speedMul: Null<Float>;
        switch (bossLevel2) {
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
            var sbQueenFx2: HSpriteBatch = this.sbQueenFx;
            if (sbQueenFx2 != null && sbQueenFx2.parent != null) {
                sbQueenFx2.parent.removeChild(sbQueenFx2);
            }
        }
        this.headPool.dispose();
        this.headPool = null;
        var headNormalSb2: HSpriteBatch = this.headNormalSb;
        if (headNormalSb2 != null && headNormalSb2.parent != null) {
            headNormalSb2.parent.removeChild(headNormalSb2);
        }
        this.headNormalSb = null;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        if (headAddSb2 != null && headAddSb2.parent != null) {
            headAddSb2.parent.removeChild(headAddSb2);
        }
        this.headAddSb = null;
        var eye2: HSprite = this.eye;
        if (eye2 != null && eye2.parent != null) {
            eye2.parent.removeChild(eye2);
        }
        this.eye = null;
        var eyeLeft2: HSprite = this.eyeLeft;
        if (eyeLeft2 != null && eyeLeft2.parent != null) {
            eyeLeft2.parent.removeChild(eyeLeft2);
        }
        this.eyeLeft = null;
        var eyeRight2: HSprite = this.eyeRight;
        if (eyeRight2 != null && eyeRight2.parent != null) {
            eyeRight2.parent.removeChild(eyeRight2);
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
        headNormalSb2.posChanged = true;
        headNormalSb2.x = headX;
        var headNormalSb3: HSpriteBatch = this.headNormalSb;
        var var124: Float = this.get_headY() - 5.0;
        headNormalSb3.posChanged = true;
        headNormalSb3.y = var124;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        headAddSb2.posChanged = true;
        headAddSb2.x = this.headNormalSb.x;
        headAddSb2.posChanged = true;
        headAddSb2.y = this.headNormalSb.y;
        var var134: Float = this.dx + this.bdx;
        var isMoving1: Bool;
        if (!((var134 < 0.0 ? -var134 : var134) >= 0.05)) {
            var var139: Float = this.dy + this.bdy;
            isMoving1 = (var139 < 0.0 ? -var139 : var139) >= 0.05;
        } else {
            isMoving1 = true;
        }
        this.eyeDir += (this.get_headDir()*(isMoving1?0.75:0.5)-this.eyeDir)*0.5;
        var eye2: HSprite = this.eye;
        var var161: Float = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0 + this.eyeOffsetX);
        eye2.posChanged = true;
        eye2.x = var161;
        var eye3: HSprite = this.eye;
        var var182: Float = Std.int(this.headNormalSb.y - 1.0 + (this.dy + this.bdy < 0.0 ? -1 : (this.dy + this.bdy > 0.0 ? 1 : 0)) + this.eyeOffsetY);
        eye3.posChanged = true;
        eye3.y = var182;
        var eye4: HSprite = this.eye;
        var var198: Float;
        if (this.dy + this.bdy != 0.0) {
            var headDir2: Int = this.get_headDir();
            var var193: Float = this.dy + this.bdy;
            var198 = headDir2 * (var193 > 0.0 ? 1 : (var193 < 0.0 ? -1 : 0)) * 0.2;
        } else {
            var198 = 0.0;
        }
        eye4.posChanged = true;
        eye4.rotation = 1.57 + var198;
        this.eye.set_visible(this.visible);
        var eyeColor2: h3d.Vector = this.eye.color;
        var var17: Null<Float> = 1.0;
        if (var17 == null) {
            var17 = 1.0;
        }
        var var216: Int = Std.int(cast(var17, Float) * 255.0) << 24 | 11838936;
        eyeColor2.x = (var216 >> 16 & 255) / 255.0;
        eyeColor2.y = (var216 >> 8 & 255) / 255.0;
        eyeColor2.z = (var216 & 255) / 255.0;
        eyeColor2.w = (var216 >>> 24) / 255.0;
        var eye5: HSprite = this.eye;
        eye5.posChanged = true;
        eye5.scaleX = 1.2;
        var eye6: HSprite = this.eye;
        eye6.posChanged = true;
        eye6.scaleY = 1.0;
        if (this.eye.visible && !this.cd.fastCheck.exists(1558183936)) {
            var cd2=this.cd;cd2._setS(1558183936, (3.0 + Math.random() * 12.0), false);
            this.eyeShine(16760576);
        }
        var eyeLeft2: HSprite = this.eyeLeft;
        eyeLeft2.posChanged = true;
        eyeLeft2.x = this.eye.x - (this.eyeDir > 0.0 ? 3 : 2);
        var eyeLeft3: HSprite = this.eyeLeft;
        eyeLeft3.posChanged = true;
        eyeLeft3.y = this.eye.y;
        var eyeLeftColor: h3d.Vector = this.eyeLeft.color;
        var var295: Null<Float> = 1.0;
        if (var295 == null) {
            var295 = 1.0;
        }
        var var305: Int = Std.int(cast(var295, Float) * 255.0) << 24 | 11838936;
        eyeLeftColor.x = (var305 >> 16 & 255) / 255.0;
        eyeLeftColor.y = (var305 >> 8 & 255) / 255.0;
        eyeLeftColor.z = (var305 & 255) / 255.0;
        eyeLeftColor.w = (var305 >>> 24) / 255.0;
        var eyeLeft4: HSprite = this.eyeLeft;
        eyeLeft4.posChanged = true;
        eyeLeft4.scaleX = cast 1;
        var eyeLeft5: HSprite = this.eyeLeft;
        eyeLeft5.posChanged = true;
        eyeLeft5.scaleY = 1.0;
        var eyeRight2: HSprite = this.eyeRight;
        eyeRight2.posChanged = true;
        eyeRight2.x = this.eye.x + (this.eyeDir < 0.0 ? 3 : 2);
        var eyeRight3: HSprite = this.eyeRight;
        eyeRight3.posChanged = true;
        eyeRight3.y = this.eye.y;
        var eyeRightColor: h3d.Vector = this.eyeRight.color;
        var var353: Null<Float> = 1.0;
        if (var353 == null) {
            var353 = 1.0;
        }
        var var363: Int = Std.int(cast(var353, Float) * 255.0) << 24 | 11838936;
        eyeRightColor.x = (var363 >> 16 & 255) / 255.0;
        eyeRightColor.y = (var363 >> 8 & 255) / 255.0;
        eyeRightColor.z = (var363 & 255) / 255.0;
        eyeRightColor.w = (var363 >>> 24) / 255.0;
        var eyeRight4: HSprite = this.eyeRight;
        eyeRight4.posChanged = true;
        eyeRight4.scaleX = cast 1;
        var eyeRight5: HSprite = this.eyeRight;
        eyeRight5.posChanged = true;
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
        var mixAmount=1.0;var white=16777215;    var var413: Float = (white >>> 16:UInt);
        var var418: Float = var413 + ((((color >>> 16 : UInt))) - var413) * mixAmount;
        p.r = Std.int((var418 > 0.0 ? var418 + 0.5 : (var418 < 0.0 ? var418 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var var432: Float = (white >>> 8 & 255:UInt);
        var var439: Float = var432 + ((((color >>> 8 & 255 : UInt))) - var432) * mixAmount;
        p.g = Std.int((var439 > 0.0 ? var439 + 0.5 : (var439 < 0.0 ? var439 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var var451: Float = (white & 255:UInt);
        var var456: Float = var451 + (((color & 255 : UInt)) - var451) * mixAmount;
        p.b = Std.int((var456 > 0.0 ? var456 + 0.5 : (var456 < 0.0 ? var456 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(1.0, 0.1, 0.3);
        p.scaleX = p.scaleY = rnd(0.8, 1.0);
        p.rotation = rnd(0.0, 6.28);
        p.set_lifeS(rnd(0.4, 0.6));
        p = host.headPool.alloc(host.headNormalSb, fxDirt, this.get_headDir() * ((rnd(-1.0, 1.0)) : Float), rnd(-1.0, 2.0), (null : { var __alloc: Int; }), null);
        var mixAmount=1.0;var white=16777215;    var var503: Float = (white >>> 16:UInt);
        var var509: Float = var503 + ((((color >>> 16 : UInt))) - var503) * mixAmount;
        p.r = Std.int((var509 > 0.0 ? var509 + 0.5 : (var509 < 0.0 ? var509 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var var524: Float = (white >>> 8 & 255:UInt);
        var var532: Float = var524 + ((((color >>> 8 & 255 : UInt))) - var524) * mixAmount;
        p.g = Std.int((var532 > 0.0 ? var532 + 0.5 : (var532 < 0.0 ? var532 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var var545: Float = (white & 255:UInt);
        var var551: Float = var545 + (((color & 255 : UInt)) - var545) * mixAmount;
        p.b = Std.int((var551 > 0.0 ? var551 + 0.5 : (var551 < 0.0 ? var551 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(1.0, 0.1, 0.3);
        p.scaleX = p.scaleY = rnd(0.8, 1.0);
        p.rotation = rnd(0.0, 6.28);
        p.set_lifeS(rnd(0.4, 0.6));    var queen: en.mob.boss.Queen;    var fxDotWhite: tool.FxTileCache.FxTile;
        var cd3: tool.Cooldown = this.cd;
        var var581: Float = 0.04 * this.cd.baseFps;
        var var84: Bool;
        if (cd3.fastCheck.exists(1023410176)) {
            var84 = true;
        } else {
            var var589: Float = Math.ffloor(var581 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1023410176);
            if (get3 != null && var589 < get3.frames && false) {} else {
                if (var589 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        var84 = cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        var84 = cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var589;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1023410176, var589);
                        cd3.fastCheck.set(1023410176, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var84 = false;
        }
        if (!var84) {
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
                    var var59: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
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
                    fxDotWhite = var59;
                    var moving:Bool=isMoving1;var i = 0;
                    var var615: Int = (moving ? 7 : 4);
                    while (i < var615) {
                        i++;
                        p = queen.headPool.alloc(queen.headNormalSb, fxDotWhite, queen.get_headDir()*rnd(3.0,4.0), ((rnd(2.0, 4.0, true)) : Float), (null : { var __alloc: Int; }), null);
                        var queenHeadBlack: Int = queen.headBlack;
                        var mixAmount=1.0;var white=16777215;            var var636: Float = (white >>> 16:UInt);
                        var var639: Float = (queenHeadBlack >>> 16:UInt);
                        var var642: Float = var636 + (var639 - var636) * mixAmount;
                        p.r = Std.int((var642 > 0.0 ? var642 + 0.5 : (var642 < 0.0 ? var642 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;            var var657: Float = (white >>> 8 & 255:UInt);
                        var var662: Float = (queenHeadBlack >>> 8 & 255:UInt);
                        var var665: Float = var657 + (var662 - var657) * mixAmount;
                        p.g = Std.int((var665 > 0.0 ? var665 + 0.5 : (var665 < 0.0 ? var665 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;            var var678: Float = (white & 255:UInt);
                        var var681: Float = (queenHeadBlack & 255 : UInt);
                        var var684: Float = var678 + (var681 - var678) * mixAmount;
                        p.b = Std.int((var684 > 0.0 ? var684 + 0.5 : (var684 < 0.0 ? var684 - 0.5 : 0.0))) / 255.0;
                        var var696: Float = rnd(0.4, 0.7);
                        p.setFadeS(var696 * queen.spr.alpha, 0.1, 0.5);
                        p.scaleX = p.scaleY = rnd(1.5, 4.0);
                        var var709: Float = rnd(0.3, 0.4);
                        var var712: Float = 0.0 - p.y;
                        var var716: Float = Math.atan2(var712, 0.0 - p.x);
                        p.dx = ((Math.cos(var716)) : Float) * var709;
                        p.dy = ((Math.sin(var716)) : Float) * var709;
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
                    var var744: tool.FxTileCache.FxTile = assetsFxTile4._fxDotWhite[Std.random(assetsFxTile4._fxDotWhite.length)];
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
                    fxDotWhite = var744;
                    var eyeColor: Int = eyeBase;
                    var isMoving: Bool = isMoving1;
                    var i = 0;
                    while (i < 3) {
                        i++;
                        p = queen.headPool.alloc(queen.headAddSb, fxDotWhite, rnd(0.0,1.7,true)+queen.eyeDir*4.0, 1.0 + ((rnd(0.0, 1.7, true)) : Float), (null : { var __alloc: Int; }), null);
                        var mixAmount=1.0;var white=16777215;                var var774: Float = (white >>> 16:UInt);
                        var var777: Float = (eyeColor >>> 16:UInt);
                        var var780: Float = var774 + (var777 - var774) * mixAmount;
                        p.r = Std.int((var780 > 0.0 ? var780 + 0.5 : (var780 < 0.0 ? var780 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                var var795: Float = (white >>> 8 & 255:UInt);
                        var var800: Float = (eyeColor >>> 8 & 255:UInt);
                        var var803: Float = var795 + (var800 - var795) * mixAmount;
                        p.g = Std.int((var803 > 0.0 ? var803 + 0.5 : (var803 < 0.0 ? var803 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                var var816: Float = (white & 255:UInt);
                        var var819: Float = (eyeColor & 255 : UInt);
                        var var822: Float = var816 + (var819 - var816) * mixAmount;
                        p.b = Std.int((var822 > 0.0 ? var822 + 0.5 : (var822 < 0.0 ? var822 - 0.5 : 0.0))) / 255.0;
                        var var835: Float = rnd(0.3, 0.5);
                        p.setFadeS(var835 * queen.spr.alpha, 0.1, 0.5);
                        p.scaleX = p.scaleY = rnd(1.0, 2.0);
                        p.gy = -((rnd(0.02, 0.08)) : Float);
                        p.dr = ((rnd(0.0, 0.1, true)) : Float);
                        p.frictX = p.frictY = 0.9;
                        p.rotation = ((rnd(0.0, 6.28)) : Float);
                        p.scaleMul = 0.97;
                        p.set_lifeS(((rnd(0.2, 0.5)) : Float));
                        if (isMoving) {
                            var pMaxAlpha: Float = p.maxAlpha;
                            var var867: Float = pMaxAlpha * 0.75;
                            if (var867 < p.a) {
                                p.a = var867;
                            }
                            p.maxAlpha = var867;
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
            var mixAmount=1.0;var white=16777215;        var var903: Float = (white >>> 16:UInt);
            var var909: Float = var903 + ((((headBlack2 >>> 16 : UInt))) - var903) * mixAmount;
            p.r = Std.int((var909 > 0.0 ? var909 + 0.5 : (var909 < 0.0 ? var909 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var var924: Float = (white >>> 8 & 255:UInt);
            var var932: Float = var924 + ((((headBlack2 >>> 8 & 255 : UInt))) - var924) * mixAmount;
            p.g = Std.int((var932 > 0.0 ? var932 + 0.5 : (var932 < 0.0 ? var932 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var var945: Float = (white & 255:UInt);
            var var951: Float = var945 + (((headBlack2 & 255 : UInt)) - var945) * mixAmount;
            p.b = Std.int((var951 > 0.0 ? var951 + 0.5 : (var951 < 0.0 ? var951 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.3, 0.5) * host.spr.alpha, 0.1, 0.5);
            p.scaleX = p.scaleY = 2.5;
            var var974: Float = rnd(0.0, 0.4);
            var var981: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
            p.dx = -Math.cos(var981) * var974;
            p.dy = -Math.sin(var981) * var974;
            p.gy = -rnd(0.05, 0.08);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.9;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.2, 0.4));
            p.onUpdate = this._headPartUpdate;
            p = host.headPool.alloc(host.headNormalSb, fxDotWhite1, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
            var headBlack3: Int = host.headBlack;
            var mixAmount=1.0;var white=16777215;        var var1029: Float = (white >>> 16:UInt);
            var var1035: Float = var1029 + ((((headBlack3 >>> 16 : UInt))) - var1029) * mixAmount;
            p.r = Std.int((var1035 > 0.0 ? var1035 + 0.5 : (var1035 < 0.0 ? var1035 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var var1050: Float = (white >>> 8 & 255:UInt);
            var var1058: Float = var1050 + ((((headBlack3 >>> 8 & 255 : UInt))) - var1050) * mixAmount;
            p.g = Std.int((var1058 > 0.0 ? var1058 + 0.5 : (var1058 < 0.0 ? var1058 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var var1071: Float = (white & 255:UInt);
            var var1077: Float = var1071 + (((headBlack3 & 255 : UInt)) - var1071) * mixAmount;
            p.b = Std.int((var1077 > 0.0 ? var1077 + 0.5 : (var1077 < 0.0 ? var1077 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.3, 0.5) * host.spr.alpha, 0.1, 0.5);
            p.scaleX = p.scaleY = 2.5;
            var var1100: Float = rnd(0.0, 0.4);
            var var1107: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
            p.dx = -Math.cos(var1107) * var1100;
            p.dy = -Math.sin(var1107) * var1100;
            p.gy = -rnd(0.05, 0.08);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.9;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.2, 0.4));
            p.onUpdate = this._headPartUpdate;
        }
        var cd4: tool.Cooldown = this.cd;
        var var1138: Float = 0.02 * this.cd.baseFps;
        var var99: Bool;
        if (cd4.fastCheck.exists(1029701632)) {
            var99 = true;
        } else {
            var var1145: Float = Math.ffloor(var1138 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1029701632);
            if (get4 != null && var1145 < get4.frames && false) {} else {
                if (var1145 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        var99 = cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        var99 = cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var1145;
                    } else {
                        var cdInst3: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1029701632, var1145);
                        cd4.fastCheck.set(1029701632, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            var99 = false;
        }
        if (!var99) {
            var lastHeadPos2: tool.FPoint = this.lastHeadPos;
            if (lastHeadPos2.x != 0.0 || lastHeadPos2.y != 0.0) {
                var99 = this.eye.visible;
                var fxClass: Fx;
                if (var99) {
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
                        var mixAmount=1.0;var white=16777215;                    var var1209: Float = (white >>> 16:UInt);
                        var var1214: Float = var1209 + (((c >>> 16:UInt)) - var1209) * mixAmount;
                        p.r = Std.int((var1214 > 0.0 ? var1214 + 0.5 : (var1214 < 0.0 ? var1214 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                    var var1228: Float = (white >>> 8 & 255:UInt);
                        var var1235: Float = var1228 + (((c >>> 8 & 255:UInt)) - var1228) * mixAmount;
                        p.g = Std.int((var1235 > 0.0 ? var1235 + 0.5 : (var1235 < 0.0 ? var1235 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                    var var1247: Float = (white & 255:UInt);
                        var var1252: Float = var1247 + (((c & 255 : UInt)) - var1247) * mixAmount;
                        p.b = Std.int((var1252 > 0.0 ? var1252 + 0.5 : (var1252 < 0.0 ? var1252 - 0.5 : 0.0))) / 255.0;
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
                var var67: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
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
                fxDotWhite = var67;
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
                    var mixAmount=1.0;var white=16777215;                var var1333: Float = (white >>> 16:UInt);
                    var var1339: Float = var1333 + ((c >>> 16:UInt) - var1333) * mixAmount;
                    p.r = Std.int((var1339 > 0.0 ? var1339 + 0.5 : (var1339 < 0.0 ? var1339 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var var1354: Float = (white >>> 8 & 255:UInt);
                    var var1362: Float = var1354 + ((c >>> 8 & 255:UInt) - var1354) * mixAmount;
                    p.g = Std.int((var1362 > 0.0 ? var1362 + 0.5 : (var1362 < 0.0 ? var1362 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var var1375: Float = (white & 255:UInt);
                    var var1381: Float = var1375 + ((c & 255:UInt) - var1375) * mixAmount;
                    p.b = Std.int((var1381 > 0.0 ? var1381 + 0.5 : (var1381 < 0.0 ? var1381 - 0.5 : 0.0))) / 255.0;
                    p.rotation = ang;
                    p.setFadeS(0.6 * host.spr.alpha, 0.0, 0.3);
                    p.scaleX = 1.5 * d / p.t.width;
                    p.scaleY = 1.5;
                    p.scaleYMul = 0.95;
                    p.set_lifeS(0.0);
                }
                var var1411: Int = 1 + ceil(d * 0.1);
                for (i in 0...var1411) {
                    var d1: Float = d * i / var1411;
                    p = fxClass.allocBgNormal(fxDotWhite, fx + cos(ang)*d1 + rnd(0.0,2.0,true), fy + sin(ang)*d1 - 3.0 + ((rnd(0.0, 2.0, true)) : Float), (null : { var __alloc: Int; }));
                    var mixAmount=1.0;var white=16777215;                var var1440: Float = (white >>> 16:UInt);
                    var var1443: Float = (c >>> 16:UInt);
                    var var1446: Float = var1440 + (var1443 - var1440) * mixAmount;
                    p.r = Std.int((var1446 > 0.0 ? var1446 + 0.5 : (var1446 < 0.0 ? var1446 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var var1461: Float = (white >>> 8 & 255:UInt);
                    var var1466: Float = (c >>> 8 & 255:UInt);
                    var var1469: Float = var1461 + (var1466 - var1461) * mixAmount;
                    p.g = Std.int((var1469 > 0.0 ? var1469 + 0.5 : (var1469 < 0.0 ? var1469 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var var1482: Float = (white & 255:UInt);
                    var var1485: Float = (c & 255 : UInt);
                    var var1488: Float = var1482 + (var1485 - var1482) * mixAmount;
                    p.b = Std.int((var1488 > 0.0 ? var1488 + 0.5 : (var1488 < 0.0 ? var1488 - 0.5 : 0.0))) / 255.0;
                    var var1500: Float = min(3.0, d1 * 0.7);
                    p.dx = ((Math.cos(ang)) : Float) * var1500;
                    p.dy = ((Math.sin(ang)) : Float) * var1500;
                    p.gy = -((rnd(0.05, 0.08)) : Float);
                    var var1513: Float = rnd(0.3, 0.7);
                    p.a = var1513 * queen.spr.alpha;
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
        var var77: Float = (rtWhitevar77 >>> 16 : UInt);
        var var82: Float = var77 + ((((color >>> 16 : UInt))) - var77) * rtMix;
        p.r = Std.int((var82 > 0.0 ? var82 + 0.5 : (var82 < 0.0 ? var82 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar96 = 16777215;
        var var96: Float = (rtWhitevar96 >>> 8 & 255 : UInt);
        var var103: Float = var96 + ((((color >>> 8 & 255 : UInt))) - var96) * rtMix;
        p.g = Std.int((var103 > 0.0 ? var103 + 0.5 : (var103 < 0.0 ? var103 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar115 = 16777215;
        var var115: Float = (rtWhitevar115 & 255 : UInt);
        var var120: Float = var115 + (((color & 255 : UInt)) - var115) * rtMix;
        p.b = Std.int((var120 > 0.0 ? var120 + 0.5 : (var120 < 0.0 ? var120 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = 0.3;
        p.ds = 0.5;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
        p = rtOwner.headPool.alloc(rtOwner.headAddSb, fxSmallStar, rtOwner.eye.x - rtOwner.headAddSb.x, rtOwner.eye.y - rtOwner.headAddSb.y, (null:{var __alloc:Int;}), null);
        var rtMix = 1.0;
        var rtWhitevar157 = 16777215;
        var var157: Float = (rtWhitevar157 >>> 16 : UInt);
        var var163: Float = var157 + ((((color >>> 16 : UInt))) - var157) * rtMix;
        p.r = Std.int((var163 > 0.0 ? var163 + 0.5 : (var163 < 0.0 ? var163 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar178 = 16777215;
        var var178: Float = (rtWhitevar178 >>> 8 & 255 : UInt);
        var var186: Float = var178 + ((((color >>> 8 & 255 : UInt))) - var178) * rtMix;
        p.g = Std.int((var186 > 0.0 ? var186 + 0.5 : (var186 < 0.0 ? var186 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar199 = 16777215;
        var var199: Float = (rtWhitevar199 & 255 : UInt);
        var var205: Float = var199 + (((color & 255 : UInt)) - var199) * rtMix;
        p.b = Std.int((var205 > 0.0 ? var205 + 0.5 : (var205 < 0.0 ? var205 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = -0.1;
        p.ds = 0.4;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
    }

    public function _headPartUpdate(p: HParticle): Void {
        var pDx: Float = p.dx;
        var var7: Float = -this.dx * 0.4;
        p.dx = pDx + var7 * super.get_tmod();
        var pDy: Float = p.dy;
        var var15: Float = -this.dy * 0.4;
        p.dy = pDy + var15 * super.get_tmod();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.get_headTracks() != null && !this.cd.fastCheck.exists(-1509949440)) {
            this.headPool.update(super.get_tmod() * 0.5, null);
            var headAddSb2: HSpriteBatch = this.headAddSb;
            headAddSb2.alpha += (this.spr.alpha - this.headAddSb.alpha) * 0.35;
            var headNormalSb2: HSpriteBatch = this.headNormalSb;
            headNormalSb2.alpha += (this.spr.alpha - this.headNormalSb.alpha) * 0.35;
        }
        var var3: Bool = this.get_isInCutScreenPhase();
        var var157: Bool;
        if (var3 && this.isInPlaceForCutScreen) {
            var cd2: tool.Cooldown = this.cd;
            var var8 = 0.12 * this.cd.baseFps;
            var3 = cd2.fastCheck.exists(1858076672);
            var var16: Bool;
            if (var3) {
                var16 = true;
            } else {
                cd2._setF(1858076672, var8, false);
                var16 = false;
            }
            var157 = !var16;
        } else {
            var157 = false;
        }
        if (var157) {
            this._level.fx.khRaiseStones(this, (this.cx + this.xr) * 24.0, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, 100.0, 10197186);
        }
        var var201: Bool;
        if (super.get_mvWalk().curJump != null || this.cd.fastCheck.exists(-1518338048)) {
            var cd3: tool.Cooldown = this.cd;
            var var8 = 0.01 * this.cd.baseFps;
            var3 = cd3.fastCheck.exists(-1507852288);
            var var176: Bool;
            if (var3) {
                var176 = true;
            } else {
                cd3._setF(-1507852288, var8, false);
                var176 = false;
            }
            var201 = !var176;
        } else {
            var201 = false;
        }
        if (var201) {
            var os: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 7628951, 0.75, 0.3);
            var3 = this.cd.fastCheck.exists(-1518338048);
            if (var3) {
                os.dy = 0.5;
            }
        }
        var x: Float;
        var y: Float;
        if (this.grabbedHero != null) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grabHero");
            var offsetX: Float = cast(inf.props.x, Float) * 24.0;
            var offsetY: Float = cast(inf.props.y, Float) * 24.0;
            var grabbedHero2: en.Hero = this.grabbedHero;
            var var221: Int = (-(this.get_handX() < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var221) {
                grabbedHero2.onDirChange(var221);
            }
            grabbedHero2.dir = var221;
            var newPosX: Float = this.get_handX() + this.grabbedHero.dir * offsetX;
            var newPosY: Float = this.get_handY() + offsetY;
            var newCx: Int = Std.int(newPosX / 24.0);
            var newCy: Int = Std.int(newPosY / 24.0);
            var map2: LevelMap = this._level.map;
            if (newCx >= 0 && newCx < map2.wid && newCy >= 0 && newCy < map2.hei) {
                var3 = map2.collisions[newCx + newCy * map2.wid] & 1 != 0;
            } else {
                var3 = true;
            }
            if (!var3) {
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
                var var346: Float = (((16777215 : UInt) >>> 16) : UInt);
                var var352: Float = ((((0 : UInt) >>> 16) : UInt) - var346) * rtChannelWeight161;
                var var353: Float = var346 + var352;
                p.r = Std.int((var353 > 0.0 ? var353 + 0.5 : (var353 < 0.0 ? var353 - 0.5 : 0.0))) / 255.0;
                var var367: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var var375: Float = var367 + ((((0 : UInt) >>> 8 & 255) : UInt) - var367) * rtChannelWeight161;
                p.g = Std.int((var375 > 0.0 ? var375 + 0.5 : (var375 < 0.0 ? var375 - 0.5 : 0.0))) / 255.0;
                var var387: Float = (((16777215 : UInt) & 255) : UInt);
                var var392: Float = ((((0 : UInt) & 255) : UInt) - var387) * rtChannelWeight161;
                var var393: Float = var387 + var392;
                p.b = Std.int((var393 > 0.0 ? var393 + 0.5 : (var393 < 0.0 ? var393 - 0.5 : 0.0))) / 255.0;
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
                var var447: Float = (((16777215 : UInt) >>> 16) : UInt);
                var var452: Float = (((colorHot >>> 16) : UInt) - var447) * rtChannelWeight207;
                var var453: Float = var447 + var452;
                p.r = Std.int((var453 > 0.0 ? var453 + 0.5 : (var453 < 0.0 ? var453 - 0.5 : 0.0))) / 255.0;
                var var468: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var var476: Float = var468 + (((colorHot >>> 8 & 255) : UInt) - var468) * rtChannelWeight207;
                p.g = Std.int((var476 > 0.0 ? var476 + 0.5 : (var476 < 0.0 ? var476 - 0.5 : 0.0))) / 255.0;
                var var489: Float = (((16777215 : UInt) & 255) : UInt);
                var var494: Float = (((colorHot & 255) : UInt) - var489) * rtChannelWeight207;
                var var495: Float = var489 + var494;
                p.b = Std.int((var495 > 0.0 ? var495 + 0.5 : (var495 < 0.0 ? var495 - 0.5 : 0.0))) / 255.0;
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
                var var541: Float = (((16777215 : UInt) >>> 16) : UInt);
                var var546: Float = (((colorHot >>> 16) : UInt) - var541) * rtChannelWeight251;
                var var547: Float = var541 + var546;
                p.r = Std.int((var547 > 0.0 ? var547 + 0.5 : (var547 < 0.0 ? var547 - 0.5 : 0.0))) / 255.0;
                var var562: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var var570: Float = var562 + (((colorHot >>> 8 & 255) : UInt) - var562) * rtChannelWeight251;
                p.g = Std.int((var570 > 0.0 ? var570 + 0.5 : (var570 < 0.0 ? var570 - 0.5 : 0.0))) / 255.0;
                var var583: Float = (((16777215 : UInt) & 255) : UInt);
                var var588: Float = (((colorHot & 255) : UInt) - var583) * rtChannelWeight251;
                var var589: Float = var583 + var588;
                p.b = Std.int((var589 > 0.0 ? var589 + 0.5 : (var589 < 0.0 ? var589 - 0.5 : 0.0))) / 255.0;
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
                var var612: Float = 1.0 / n;
                realDist = d / n;
                for (i in 0...n) {
                    x = lerp(lastHandX, handX, var612 * i);
                    y = lerp(lastHandY, handY, var612 * i);
                    lifeS = 0.4 + 0.15 * i * var612;
                    p = fx.allocTopNormal(fx.getTile("fxBlurrySmoke"), x, y, (null : { var __alloc: Int; }));
                    var pT4: h2d.Tile = p.t;
                    pT4.dx = -Std.int(0.5 * pT4.width);
                    pT4.dy = -Std.int(0.5 * pT4.height);
                    p.animXr = 0.5;
                    p.animYr = 0.5;
                    var rtChannelWeight300: Float = 1.0;
                    var var648: Float = (((16777215 : UInt) >>> 16) : UInt);
                    var var654: Float = ((((0 : UInt) >>> 16) : UInt) - var648) * rtChannelWeight300;
                    var var655: Float = var648 + var654;
                    p.r = Std.int((var655 > 0.0 ? var655 + 0.5 : (var655 < 0.0 ? var655 - 0.5 : 0.0))) / 255.0;
                    var var670: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                    var var678: Float = var670 + ((((0 : UInt) >>> 8 & 255) : UInt) - var670) * rtChannelWeight300;
                    p.g = Std.int((var678 > 0.0 ? var678 + 0.5 : (var678 < 0.0 ? var678 - 0.5 : 0.0))) / 255.0;
                    var var690: Float = (((16777215 : UInt) & 255) : UInt);
                    var var695: Float = ((((0 : UInt) & 255) : UInt) - var690) * rtChannelWeight300;
                    var var696: Float = var690 + var695;
                    p.b = Std.int((var696 > 0.0 ? var696 + 0.5 : (var696 < 0.0 ? var696 - 0.5 : 0.0))) / 255.0;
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
        var var30: Bool;
        if (this.get_isInCutScreenPhase() && this.lastCutReady && this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var safeSpotCenterX: Float = this.safeSpot.centerX;
            var safeSpotCenterY: Float = this.safeSpot.centerY;
            var var108: Float = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0;
            var var116: Float = (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5;
            var30 = Math.sqrt((var108 - safeSpotCenterX) * (var108 - safeSpotCenterX) + (var116 - safeSpotCenterY) * (var116 - safeSpotCenterY)) <= this.nemesisTarget.radius * 2.0;
        } else {
            var30 = false;
        }
        if (var30) {
            this.lastCutReady = false;
            this.delayer.modifyDelayF("cutScreen", -this.delayer.getNextDelayF("cutScreen"));
        }
        if (super.getCurFallHeight() >= 1.0 && this.attackReceivedMemory.fall >= this.maxFallBeforeTp && !this.get_isInCutScreenPhase()) {
            var attackReceivedMemory2: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
            attackReceivedMemory2.fall -= Std.random(this.maxFallLeniency + 1);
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
        var var128: Bool;
        if (atk.hitResult == HitResult.Block && super.isChargingSkill("parry") && !atk.hasTag(7) && (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29))) {
            var atkSource: Entity = atk.source;
            var128 = atkSource.life > 0 && !atkSource.destroyed;
        } else {
            var128 = false;
        }
        if (var128) {
            super.popText(GetText.inlineL113(Lang.t, "Parade !", null), 65535);
#if deadcells_windows
            pr.ChromaEffectPlayer.instance().play(chroma.effects.ChromaEffectList.cellCollectEffect);
#end
            var hero: en.Hero;
            var setHeroStun: ((Float) -> Void) = (duration) -> this._level.game.hero.setAffectS(8, duration);
            var setStunFn: ((Float) -> Void) = setHeroStun;
            var onJumpEnd: (Void -> Void) = function() {
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var var23: Int = (var5 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var23) {
            this.onDirChange(var23);
        }
        this.dir = var23;
        if (this.parryCounterAtk != null) {
            this.queueAttack(this.parryCounterAtk, false, null);
        }
    };
            var chainWithStrike: (Void -> Void) = () -> {
        var var27: Int;
        var gameHero: en.Hero = this._level.game.hero;
        var gameHero2: Entity = this._level.game.hero;
        var var25: Float = (gameHero.cx + gameHero.xr) * 24.0;
        if (gameHero2 == null) {
            var27 = this.dir;
        } else {
            var var32: Float = this.cx + this.xr;
            var27 = ((gameHero2.cx + gameHero2.xr) * 24.0 < var32 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast(this.getOldSkillInfos("parryCounterAtk").props.distance, Float);
        var targetX: Float = var25 + var27 * propsDistance * 24.0;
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
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                inf = self.parrySkillInf;
                var play2: AnimManager;
                play2 = self.spr.get_anim().play("idleDEFENSEParry", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.75;
                }
                self.recoil(atk.dirSourceToTarget() * 7);
                self.parrySkill.playHitSfx(null, null);
                var dmgRatio: Null<Float>;
                dmgRatio = inf.props.frict;
                var heroController: tool.Controller.ControllerAccess;
                heroController = hero.controller;
                var var149: Float;
                var149 = clamp(cast(dmgRatio, Float) * 4.0, 0.2, 1.0);
                var var154: Float;
                var154 = max(cast(dmgRatio, Float) * 2.0, 0.15);
                if (heroController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && heroController.parent.gc != null) {
                    heroController.parent.gc.rumble(var149, var154);
                }
                self._level.fx.frontShieldHit(this, 6921449);
                self._level.fx.hitLines((self.cx + self.xr) * 24.0, (self.cy + self.yr) * 24.0 - self.hei * 0.5, self.dir, 16777215, null);
                var prctPerFrame: Float;
                prctPerFrame = 1.0 / hero.spr.group.frames.length;
                var var200: AnimInstance;
                var200 = hero.spr.get_anim().setPlayRatio(hero.spr.get_anim().getPlayRatio() + prctPerFrame).stack[0];
                var var207: Int = var200.frames[(var200.reverse ? var200.frames.length - 1 - var200.animCursor : var200.animCursor)];
                if (var200.spr.get_anim().onEnterFrame != null && var200.lastFrame != var207) {
                    var200.spr.get_anim().onEnterFrame(var207);
                }
                if (var200.spr.groupName != var200.group) {
                    var200.spr.set(null, var200.group, var207);
                } else {
                    if (var200.spr.frame != var207) {
                        var200.spr.setFrame(var207);
                    }
                }
                var200.lastFrame = var207;
                hero.spr.get_anim().suspendForF(secToFrames(cast(inf.props.lock, Float) * 0.5));
                var var228: Int = (hero == null ? self.dir : ((hero.cx + hero.xr) * 24.0 < (self.cx + self.xr) * 24.0 ? -1 : 1));
                hero.bump(var228 * cast(inf.props.bump, Float), 0.0, null);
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
            var var5: Int = Std.int(fullPowerUses * 0.5);
            fullPowerUses = var5;
            if (var5 == 0) {
                fullPowerUses = 1;
            }
            var var15: Int = Std.int(absoluteMaxUses * 0.5);
            absoluteMaxUses = var15;
            if (var15 == 0) {
                absoluteMaxUses = 1;
            }
        }
        return super.getDiminishingFactor(key, fullPowerUses, absoluteMaxUses, overrideResetTime);
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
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

    public override function getCLID(): Int {
        return en.mob.boss.Queen.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var v: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; } = this.attackDealtMemory;
        var fbits: Int;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            fbits = 0;
            var var27: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var27;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var27);
                @:privateAccess out5.pos += 4;
            }
            var vDodged: Int = v.dodged;
            if (vDodged >= 0 && vDodged < 128) {
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out6.b);
                var pos5: Int;
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = vDodged;
            } else {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), vDodged);
                @:privateAccess out8.pos += 4;
            }
            var vGotAway: Int = v.gotAway;
            if (vGotAway >= 0 && vGotAway < 128) {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out9.b);
                var pos7: Int;
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = vGotAway;
            } else {
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out10.b);
                var pos8: Int;
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), vGotAway);
                @:privateAccess out11.pos += 4;
            }
            var vHit: Int = v.hit;
            if (vHit >= 0 && vHit < 128) {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b9: hl.Bytes;
                b9 = (@:privateAccess out12.b);
                var pos9: Int;
                pos9 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos9 + 1;
                b9[pos9] = vHit;
            } else {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out13.b);
                var pos10: Int;
                pos10 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos10 + 1;
                b10[pos10] = 128;
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), vHit);
                @:privateAccess out14.pos += 4;
            }
            var vMiss: Int = v.miss;
            if (vMiss >= 0 && vMiss < 128) {
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out15.b);
                var pos11: Int;
                pos11 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos11 + 1;
                b11[pos11] = vMiss;
            } else {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out16.b);
                var pos12: Int;
                pos12 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos12 + 1;
                b12[pos12] = 128;
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), vMiss);
                @:privateAccess out17.pos += 4;
            }
            var vParried: Int = v.parried;
            if (vParried >= 0 && vParried < 128) {
                var out18: haxe.io.BytesBuffer;
                out18 = __ctx.out;
                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out18.b);
                var pos13: Int;
                pos13 = (@:privateAccess out18.pos);
                @:privateAccess out18.pos = pos13 + 1;
                b13[pos13] = vParried;
            } else {
                var out19: haxe.io.BytesBuffer;
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                var b14: hl.Bytes;
                b14 = (@:privateAccess out19.b);
                var pos14: Int;
                pos14 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos14 + 1;
                b14[pos14] = 128;
                var out20: haxe.io.BytesBuffer;
                out20 = __ctx.out;
                if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                    (@:privateAccess out20.__expand(0));
                }
                (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), vParried);
                @:privateAccess out20.pos += 4;
            }
            var vRolledAcross: Int = v.rolledAcross;
            if (vRolledAcross >= 0 && vRolledAcross < 128) {
                var out21: haxe.io.BytesBuffer;
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                var b15: hl.Bytes;
                b15 = (@:privateAccess out21.b);
                var pos15: Int;
                pos15 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos15 + 1;
                b15[pos15] = vRolledAcross;
            } else {
                var out22: haxe.io.BytesBuffer;
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out22.b);
                var pos16: Int;
                pos16 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos16 + 1;
                b16[pos16] = 128;
                var out23: haxe.io.BytesBuffer;
                out23 = __ctx.out;
                if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), vRolledAcross);
                @:privateAccess out23.pos += 4;
            }
        }
        var v1: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
        if (v1 == null) {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out24.b);
            var pos17: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos17 + 1;
            b17[pos17] = 0;
        } else {
            fbits = 0;
            var var252: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out25: haxe.io.BytesBuffer;
                out25 = __ctx.out;
                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                    (@:privateAccess out25.__expand(0));
                }
                var b18: hl.Bytes;
                b18 = (@:privateAccess out25.b);
                var pos18: Int;
                pos18 = (@:privateAccess out25.pos);
                @:privateAccess out25.pos = pos18 + 1;
                b18[pos18] = var252;
            } else {
                var out26: haxe.io.BytesBuffer;
                out26 = __ctx.out;
                if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                    (@:privateAccess out26.__expand(0));
                }
                var b19: hl.Bytes;
                b19 = (@:privateAccess out26.b);
                var pos19: Int;
                pos19 = (@:privateAccess out26.pos);
                @:privateAccess out26.pos = pos19 + 1;
                b19[pos19] = 128;
                var out27: haxe.io.BytesBuffer;
                out27 = __ctx.out;
                if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                    (@:privateAccess out27.__expand(0));
                }
                (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var252);
                @:privateAccess out27.pos += 4;
            }
            var v1Fall: Int = v1.fall;
            if (v1Fall >= 0 && v1Fall < 128) {
                var out28: haxe.io.BytesBuffer;
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                var b20: hl.Bytes;
                b20 = (@:privateAccess out28.b);
                var pos20: Int;
                pos20 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos20 + 1;
                b20[pos20] = v1Fall;
            } else {
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                var b21: hl.Bytes;
                b21 = (@:privateAccess out29.b);
                var pos21: Int;
                pos21 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos21 + 1;
                b21[pos21] = 128;
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                    (@:privateAccess out30.__expand(0));
                }
                (@:privateAccess out30.b).setI32((@:privateAccess out30.pos), v1Fall);
                @:privateAccess out30.pos += 4;
            }
            var v1Grenade: Int = v1.grenade;
            if (v1Grenade >= 0 && v1Grenade < 128) {
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out31.b);
                var pos22: Int;
                pos22 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos22 + 1;
                b22[pos22] = v1Grenade;
            } else {
                var out32: haxe.io.BytesBuffer;
                out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out32.b);
                var pos23: Int;
                pos23 = (@:privateAccess out32.pos);
                @:privateAccess out32.pos = pos23 + 1;
                b23[pos23] = 128;
                var out33: haxe.io.BytesBuffer;
                out33 = __ctx.out;
                if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                    (@:privateAccess out33.__expand(0));
                }
                (@:privateAccess out33.b).setI32((@:privateAccess out33.pos), v1Grenade);
                @:privateAccess out33.pos += 4;
            }
            var v1Melee: Int = v1.melee;
            if (v1Melee >= 0 && v1Melee < 128) {
                var out34: haxe.io.BytesBuffer;
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                var b24: hl.Bytes;
                b24 = (@:privateAccess out34.b);
                var pos24: Int;
                pos24 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos24 + 1;
                b24[pos24] = v1Melee;
            } else {
                var out35: haxe.io.BytesBuffer;
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                var b25: hl.Bytes;
                b25 = (@:privateAccess out35.b);
                var pos25: Int;
                pos25 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos25 + 1;
                b25[pos25] = 128;
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                    (@:privateAccess out36.__expand(0));
                }
                (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), v1Melee);
                @:privateAccess out36.pos += 4;
            }
            var v1Other: Int = v1.other;
            if (v1Other >= 0 && v1Other < 128) {
                var out37: haxe.io.BytesBuffer;
                out37 = __ctx.out;
                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                    (@:privateAccess out37.__expand(0));
                }
                var b26: hl.Bytes;
                b26 = (@:privateAccess out37.b);
                var pos26: Int;
                pos26 = (@:privateAccess out37.pos);
                @:privateAccess out37.pos = pos26 + 1;
                b26[pos26] = v1Other;
            } else {
                var out38: haxe.io.BytesBuffer;
                out38 = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                var b27: hl.Bytes;
                b27 = (@:privateAccess out38.b);
                var pos27: Int;
                pos27 = (@:privateAccess out38.pos);
                @:privateAccess out38.pos = pos27 + 1;
                b27[pos27] = 128;
                var out39: haxe.io.BytesBuffer;
                out39 = __ctx.out;
                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                    (@:privateAccess out39.__expand(0));
                }
                (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), v1Other);
                @:privateAccess out39.pos += 4;
            }
            var v1Pet: Int = v1.pet;
            if (v1Pet >= 0 && v1Pet < 128) {
                var out40: haxe.io.BytesBuffer;
                out40 = __ctx.out;
                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                    (@:privateAccess out40.__expand(0));
                }
                var b28: hl.Bytes;
                b28 = (@:privateAccess out40.b);
                var pos28: Int;
                pos28 = (@:privateAccess out40.pos);
                @:privateAccess out40.pos = pos28 + 1;
                b28[pos28] = v1Pet;
            } else {
                var out41: haxe.io.BytesBuffer;
                out41 = __ctx.out;
                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                    (@:privateAccess out41.__expand(0));
                }
                var b29: hl.Bytes;
                b29 = (@:privateAccess out41.b);
                var pos29: Int;
                pos29 = (@:privateAccess out41.pos);
                @:privateAccess out41.pos = pos29 + 1;
                b29[pos29] = 128;
                var out42: haxe.io.BytesBuffer;
                out42 = __ctx.out;
                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                    (@:privateAccess out42.__expand(0));
                }
                (@:privateAccess out42.b).setI32((@:privateAccess out42.pos), v1Pet);
                @:privateAccess out42.pos += 4;
            }
            var v1Ranged: Int = v1.ranged;
            if (v1Ranged >= 0 && v1Ranged < 128) {
                var out43: haxe.io.BytesBuffer;
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                var b30: hl.Bytes;
                b30 = (@:privateAccess out43.b);
                var pos30: Int;
                pos30 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos30 + 1;
                b30[pos30] = v1Ranged;
            } else {
                var out44: haxe.io.BytesBuffer;
                out44 = __ctx.out;
                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                var b31: hl.Bytes;
                b31 = (@:privateAccess out44.b);
                var pos31: Int;
                pos31 = (@:privateAccess out44.pos);
                @:privateAccess out44.pos = pos31 + 1;
                b31[pos31] = 128;
                var out45: haxe.io.BytesBuffer;
                out45 = __ctx.out;
                if ((@:privateAccess out45.size) < (@:privateAccess out45.pos) + 4) {
                    (@:privateAccess out45.__expand(0));
                }
                (@:privateAccess out45.b).setI32((@:privateAccess out45.pos), v1Ranged);
                @:privateAccess out45.pos += 4;
            }
            var v1Turret: Int = v1.turret;
            if (v1Turret >= 0 && v1Turret < 128) {
                var out46: haxe.io.BytesBuffer;
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                var b32: hl.Bytes;
                b32 = (@:privateAccess out46.b);
                var pos32: Int;
                pos32 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos32 + 1;
                b32[pos32] = v1Turret;
            } else {
                var out47: haxe.io.BytesBuffer;
                out47 = __ctx.out;
                if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                    (@:privateAccess out47.__expand(0));
                }
                var b33: hl.Bytes;
                b33 = (@:privateAccess out47.b);
                var pos33: Int;
                pos33 = (@:privateAccess out47.pos);
                @:privateAccess out47.pos = pos33 + 1;
                b33[pos33] = 128;
                var out48: haxe.io.BytesBuffer;
                out48 = __ctx.out;
                if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                    (@:privateAccess out48.__expand(0));
                }
                (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), v1Turret);
                @:privateAccess out48.pos += 4;
            }
            var v1Zone: Int = v1.zone;
            if (v1Zone >= 0 && v1Zone < 128) {
                var out49: haxe.io.BytesBuffer;
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                var b34: hl.Bytes;
                b34 = (@:privateAccess out49.b);
                var pos34: Int;
                pos34 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos34 + 1;
                b34[pos34] = v1Zone;
            } else {
                var out50: haxe.io.BytesBuffer;
                out50 = __ctx.out;
                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                    (@:privateAccess out50.__expand(0));
                }
                var b35: hl.Bytes;
                b35 = (@:privateAccess out50.b);
                var pos35: Int;
                pos35 = (@:privateAccess out50.pos);
                @:privateAccess out50.pos = pos35 + 1;
                b35[pos35] = 128;
                var out51: haxe.io.BytesBuffer;
                out51 = __ctx.out;
                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                    (@:privateAccess out51.__expand(0));
                }
                (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), v1Zone);
                @:privateAccess out51.pos += 4;
            }
        }
        var var531: Int = (this.initialAttackDone ? 1 : 0);
        var out52: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
            (@:privateAccess out52.__expand(0));
        }
        var b36: hl.Bytes = (@:privateAccess out52.b);
        var pos36: Int = (@:privateAccess out52.pos);
        @:privateAccess out52.pos = pos36 + 1;
        b36[pos36] = var531;
        var nbQuickStrike2: Int = this.nbQuickStrike;
        if (nbQuickStrike2 >= 0 && nbQuickStrike2 < 128) {
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                (@:privateAccess out53.__expand(0));
            }
            var b37: hl.Bytes = (@:privateAccess out53.b);
            var pos37: Int = (@:privateAccess out53.pos);
            @:privateAccess out53.pos = pos37 + 1;
            b37[pos37] = nbQuickStrike2;
        } else {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out54.b);
            var pos38: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos38 + 1;
            b38[pos38] = 128;
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.size) < (@:privateAccess out55.pos) + 4) {
                (@:privateAccess out55.__expand(0));
            }
            (@:privateAccess out55.b).setI32((@:privateAccess out55.pos), nbQuickStrike2);
            @:privateAccess out55.pos += 4;
        }
        var nbCombo2: Int = this.nbCombo;
        if (nbCombo2 >= 0 && nbCombo2 < 128) {
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                (@:privateAccess out56.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out56.b);
            var pos39: Int = (@:privateAccess out56.pos);
            @:privateAccess out56.pos = pos39 + 1;
            b39[pos39] = nbCombo2;
        } else {
            var out57: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                (@:privateAccess out57.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out57.b);
            var pos40: Int = (@:privateAccess out57.pos);
            @:privateAccess out57.pos = pos40 + 1;
            b40[pos40] = 128;
            var out58: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                (@:privateAccess out58.__expand(0));
            }
            (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), nbCombo2);
            @:privateAccess out58.pos += 4;
        }
        var nbTeleport2: Int = this.nbTeleport;
        if (nbTeleport2 >= 0 && nbTeleport2 < 128) {
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                (@:privateAccess out59.__expand(0));
            }
            var b41: hl.Bytes = (@:privateAccess out59.b);
            var pos41: Int = (@:privateAccess out59.pos);
            @:privateAccess out59.pos = pos41 + 1;
            b41[pos41] = nbTeleport2;
        } else {
            var out60: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                (@:privateAccess out60.__expand(0));
            }
            var b42: hl.Bytes = (@:privateAccess out60.b);
            var pos42: Int = (@:privateAccess out60.pos);
            @:privateAccess out60.pos = pos42 + 1;
            b42[pos42] = 128;
            var out61: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out61.size) < (@:privateAccess out61.pos) + 4) {
                (@:privateAccess out61.__expand(0));
            }
            (@:privateAccess out61.b).setI32((@:privateAccess out61.pos), nbTeleport2);
            @:privateAccess out61.pos += 4;
        }
        var var634: Int = (this.comboEnderDone ? 1 : 0);
        var out62: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
            (@:privateAccess out62.__expand(0));
        }
        var b43: hl.Bytes = (@:privateAccess out62.b);
        var pos43: Int = (@:privateAccess out62.pos);
        @:privateAccess out62.pos = pos43 + 1;
        b43[pos43] = var634;
        var shieldAnnoyanceLevel2: Int = this.shieldAnnoyanceLevel;
        if (shieldAnnoyanceLevel2 >= 0 && shieldAnnoyanceLevel2 < 128) {
            var out63: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                (@:privateAccess out63.__expand(0));
            }
            var b44: hl.Bytes = (@:privateAccess out63.b);
            var pos44: Int = (@:privateAccess out63.pos);
            @:privateAccess out63.pos = pos44 + 1;
            b44[pos44] = shieldAnnoyanceLevel2;
        } else {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out64.b);
            var pos45: Int = (@:privateAccess out64.pos);
            @:privateAccess out64.pos = pos45 + 1;
            b45[pos45] = 128;
            var out65: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out65.size) < (@:privateAccess out65.pos) + 4) {
                (@:privateAccess out65.__expand(0));
            }
            (@:privateAccess out65.b).setI32((@:privateAccess out65.pos), shieldAnnoyanceLevel2);
            @:privateAccess out65.pos += 4;
        }
        var var675: Int = (this.preventFallingFromBump ? 1 : 0);
        var out66: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
            (@:privateAccess out66.__expand(0));
        }
        var b46: hl.Bytes = (@:privateAccess out66.b);
        var pos46: Int = (@:privateAccess out66.pos);
        @:privateAccess out66.pos = pos46 + 1;
        b46[pos46] = var675;
        var eyeDir2: Float = this.eyeDir;
        var out67: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
            (@:privateAccess out67.__expand(0));
        }
        if ((@:privateAccess out67.pos) & 3 == 0) {
            (@:privateAccess out67.b).setF32((@:privateAccess out67.pos), eyeDir2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, eyeDir2);
            ((@:privateAccess out67.b)).blit((@:privateAccess out67.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out67.pos += 4;
        var v2: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
        if (v2 == null) {
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            var b47: hl.Bytes = (@:privateAccess out68.b);
            var pos47: Int = (@:privateAccess out68.pos);
            @:privateAccess out68.pos = pos47 + 1;
            b47[pos47] = 0;
        } else {
            fbits = 0;
            var var717: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out69: haxe.io.BytesBuffer;
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                var b48: hl.Bytes;
                b48 = (@:privateAccess out69.b);
                var pos48: Int;
                pos48 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos48 + 1;
                b48[pos48] = var717;
            } else {
                var out70: haxe.io.BytesBuffer;
                out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                var b49: hl.Bytes;
                b49 = (@:privateAccess out70.b);
                var pos49: Int;
                pos49 = (@:privateAccess out70.pos);
                @:privateAccess out70.pos = pos49 + 1;
                b49[pos49] = 128;
                var out71: haxe.io.BytesBuffer;
                out71 = __ctx.out;
                if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var717);
                @:privateAccess out71.pos += 4;
            }
            var var749: Int = (v2.enabled ? 1 : 0);
            var out72: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                (@:privateAccess out72.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out72.b);
            var pos50: Int = (@:privateAccess out72.pos);
            @:privateAccess out72.pos = pos50 + 1;
            b50[pos50] = var749;
            var var759: Int = (v2.invincibilityOnSlicePhase ? 1 : 0);
            var out73: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                (@:privateAccess out73.__expand(0));
            }
            var b51: hl.Bytes = (@:privateAccess out73.b);
            var pos51: Int = (@:privateAccess out73.pos);
            @:privateAccess out73.pos = pos51 + 1;
            b51[pos51] = var759;
            var v2SliceDamageMul: Float = v2.sliceDamageMul;
            var out74: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                (@:privateAccess out74.__expand(0));
            }
            if ((@:privateAccess out74.pos) & 3 == 0) {
                (@:privateAccess out74.b).setF32((@:privateAccess out74.pos), v2SliceDamageMul);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, v2SliceDamageMul);
                ((@:privateAccess out74.b)).blit((@:privateAccess out74.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out74.pos += 4;
            var var796: Int = (v2.sliceOnEverySwordHit ? 1 : 0);
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                (@:privateAccess out75.__expand(0));
            }
            var b52: hl.Bytes = (@:privateAccess out75.b);
            var pos52: Int = (@:privateAccess out75.pos);
            @:privateAccess out75.pos = pos52 + 1;
            b52[pos52] = var796;
            var v2SlicePhaseCdMul: Float = v2.slicePhaseCdMul;
            var out76: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out76.size) < (@:privateAccess out76.pos) + 4) {
                (@:privateAccess out76.__expand(0));
            }
            if ((@:privateAccess out76.pos) & 3 == 0) {
                (@:privateAccess out76.b).setF32((@:privateAccess out76.pos), v2SlicePhaseCdMul);
            } else {
                var bytesAlignBuffer3: hl.Bytes;
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, v2SlicePhaseCdMul);
                ((@:privateAccess out76.b)).blit((@:privateAccess out76.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out76.pos += 4;
        }
        var var833: Int = (this.isAntiShieldCombo ? 1 : 0);
        var out77: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
            (@:privateAccess out77.__expand(0));
        }
        var b53: hl.Bytes = (@:privateAccess out77.b);
        var pos53: Int = (@:privateAccess out77.pos);
        @:privateAccess out77.pos = pos53 + 1;
        b53[pos53] = var833;
        var var843: Int = (this.isInPlaceForCutScreen ? 1 : 0);
        var out78: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
            (@:privateAccess out78.__expand(0));
        }
        var b54: hl.Bytes = (@:privateAccess out78.b);
        var pos54: Int = (@:privateAccess out78.pos);
        @:privateAccess out78.pos = pos54 + 1;
        b54[pos54] = var843;
        __ctx.addKnownRef(this.focusedActive);
        __ctx.addKnownRef(this.focusedGrenade);
        __ctx.addKnownRef(this.focusedPet);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("attackDealtMemory");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "dodged", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "gotAway", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "hit", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "miss", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "parried", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "rolledAcross", opt: false, type: hxbit.PropTypeDesc.PInt }]));
        schema.fieldsNames.push("attackReceivedMemory");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "fall", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "grenade", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "melee", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "other", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "pet", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "ranged", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "turret", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "zone", opt: false, type: hxbit.PropTypeDesc.PInt }]));
        schema.fieldsNames.push("initialAttackDone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("nbQuickStrike");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("nbCombo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("nbTeleport");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("comboEnderDone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shieldAnnoyanceLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("preventFallingFromBump");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("eyeDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "invincibilityOnSlicePhase", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "sliceDamageMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "sliceOnEverySwordHit", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "slicePhaseCdMul", opt: false, type: hxbit.PropTypeDesc.PFloat }]));
        schema.fieldsNames.push("isAntiShieldCombo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isInPlaceForCutScreen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("focusedActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Active"));
        schema.fieldsNames.push("focusedGrenade");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Grenade"));
        schema.fieldsNames.push("focusedPet");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Queen.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.attackChain = ([] : Array<tool.skill.OldMobSkill>);
        this.preventFallingFromBump = false;
        this.grabbedHero = null;
        this.jumpSpeed = 1.0;
        this.eyeOffsetX = 0.0;
        this.eyeOffsetY = 0.0;
        this.registeredFx = ([] : Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>);
        this.isAntiShieldCombo = false;
        this.isInPlaceForCutScreen = false;
        this.delayedBreachFrom = null;
        this.lastChargeRatio = 0.0;
        this.lastHandX = -1.0;
        this.lastHandY = -1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var43: Int = __ctx.input.get(__ctx.inPos++);
        if (var43 == 128) {
            var43 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var43;
        if (var43 == 0) {
            this.attackDealtMemory = null;
        } else {
            fbits--;
            var dodged: Int = __ctx.input.get(__ctx.inPos++);
            if (dodged == 128) {
                dodged = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var gotAway: Int = __ctx.input.get(__ctx.inPos++);
            if (gotAway == 128) {
                gotAway = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var hit: Int = __ctx.input.get(__ctx.inPos++);
            if (hit == 128) {
                hit = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var miss: Int = __ctx.input.get(__ctx.inPos++);
            if (miss == 128) {
                miss = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var parried: Int = __ctx.input.get(__ctx.inPos++);
            if (parried == 128) {
                parried = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var rolledAcross: Int = __ctx.input.get(__ctx.inPos++);
            if (rolledAcross == 128) {
                rolledAcross = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.attackDealtMemory = { dodged: dodged, gotAway: gotAway, hit: hit, miss: miss, parried: parried, rolledAcross: rolledAcross };
        }
        var var110: Int = __ctx.input.get(__ctx.inPos++);
        if (var110 == 128) {
            var110 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var110;
        if (var110 == 0) {
            this.attackReceivedMemory = null;
        } else {
            fbits--;
            var fall: Int = __ctx.input.get(__ctx.inPos++);
            if (fall == 128) {
                fall = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var grenade: Int = __ctx.input.get(__ctx.inPos++);
            if (grenade == 128) {
                grenade = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var melee: Int = __ctx.input.get(__ctx.inPos++);
            if (melee == 128) {
                melee = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var other: Int = __ctx.input.get(__ctx.inPos++);
            if (other == 128) {
                other = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var pet: Int = __ctx.input.get(__ctx.inPos++);
            if (pet == 128) {
                pet = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var ranged: Int = __ctx.input.get(__ctx.inPos++);
            if (ranged == 128) {
                ranged = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var turret: Int = __ctx.input.get(__ctx.inPos++);
            if (turret == 128) {
                turret = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var zone: Int = __ctx.input.get(__ctx.inPos++);
            if (zone == 128) {
                zone = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.attackReceivedMemory = { fall: fall, grenade: grenade, melee: melee, other: other, pet: pet, ranged: ranged, turret: turret, zone: zone };
        }
        this.initialAttackDone = __ctx.input.get(__ctx.inPos++) != 0;
        var var214: Int = __ctx.input.get(__ctx.inPos++);
        if (var214 == 128) {
            var214 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbQuickStrike = var214;
        var var226: Int = __ctx.input.get(__ctx.inPos++);
        if (var226 == 128) {
            var226 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbCombo = var226;
        var var238: Int = __ctx.input.get(__ctx.inPos++);
        if (var238 == 128) {
            var238 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbTeleport = var238;
        this.comboEnderDone = __ctx.input.get(__ctx.inPos++) != 0;
        var var257: Int = __ctx.input.get(__ctx.inPos++);
        if (var257 == 128) {
            var257 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shieldAnnoyanceLevel = var257;
        this.preventFallingFromBump = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.eyeDir = float;
        var var281: Int = __ctx.input.get(__ctx.inPos++);
        if (var281 == 128) {
            var281 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var281;
        if (var281 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var enabled: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var invincibilityOnSlicePhase: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var sliceDamageMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var sliceOnEverySwordHit: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var slicePhaseCdMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.bossRushModifiers = { enabled: enabled, invincibilityOnSlicePhase: invincibilityOnSlicePhase, sliceDamageMul: sliceDamageMul, sliceOnEverySwordHit: sliceOnEverySwordHit, slicePhaseCdMul: slicePhaseCdMul };
        }
        this.isAntiShieldCombo = __ctx.input.get(__ctx.inPos++) != 0;
        this.isInPlaceForCutScreen = __ctx.input.get(__ctx.inPos++) != 0;
        this.focusedActive = (cast __ctx.getRef(en.Active, en.Active.__clid) : en.Active);
        this.focusedGrenade = (cast __ctx.getRef(en.Grenade, en.Grenade.__clid) : en.Grenade);
        this.focusedPet = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Queen.__eclids;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_29807(inf: __ClosureCtx_15071, atk: Float): Void {
        var bossLevel3: Int = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevel;
        if (bossLevel3 == 6 && (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).safeSpot == null) {
            var nemesisTarget2: Entity = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).nemesisTarget;
            var var8: Float = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 + (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).dir * 24 * 2;
            var8 += (72.0 + Math.random() * 96.0) * (Std.random(2) * 2 - 1);
            var nemesisTarget3: Entity = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).nemesisTarget;
            var var75: Float = (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5;
            var var78: Float = Math.random() * 120.0;
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).safeSpot = { centerX: var8, centerY: var75 - var78 };
        }
        var cutLine: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, _, __param): __param; })();
        var charged: Array<Bool> = [false];
        var event: Event = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; })._level.lAudio.playEventAt((switch (inf) { case __ClosureCtx_15071.Ctx(_, __param, _, _, _, _): __param; }).sfxCharge, cutLine.centerX, cutLine.centerY, null, null, null);
        event.holdWhile(() -> charged[0], false, (switch (inf) { case __ClosureCtx_15071.Ctx(_, __param, _, _, _, _): __param; }).sfxCharge.getData().get_duration(), null);
        (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; })._level.fx.queenCutLine(cutLine);
        var var34: Array<Float> = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, __param, _, _, _): __param; });
        var varrmw0: Float;
        varrmw0 = var34[0];
        var34[0] = varrmw0 - 1.0;
        var lastAttack: Bool = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, __param, _, _, _): __param; })[0] <= 0.0;
        if (lastAttack) {
            var bossLevel4: Int = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevel;
            if (bossLevel4 == 6) {
                (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).lastCutReady = true;
            }
        }
        var bossLevel5: Int = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevel;
        if (bossLevel5 == 6) {
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).activeCutLines.push(cutLine);
        }
        var bossLevel6: Int = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevel;
        if (bossLevel6 != 6 || lastAttack) {
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).delayer.addS("cutScreen", () -> {
        var var55: en.mob.boss.Queen;
        var var25: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        if ((switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).cd.fastCheck.exists(1405091840)) {
            cutLine.isActive = false;
            return;
        }
        var bossLevel2: Int = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevel;
        if (bossLevel2 == 6) {
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; })._level.lAudio.playEvent((switch (inf) { case __ClosureCtx_15071.Ctx(_, __param, _, _, _, _): __param; }).sfxRelease, null, null, null);
        } else {
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; })._level.lAudio.playEventAt((switch (inf) { case __ClosureCtx_15071.Ctx(_, __param, _, _, _, _): __param; }).sfxRelease, cutLine.centerX, cutLine.centerY, null, null, null);
        }
        var var20: Array<Dynamic> = charged;
        var20[0] = true;
        (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).activeCutLines.push(cutLine);
        for (activeCutLine in (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).activeCutLines) {
            var55 = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; });
            var25 = (switch (inf) { case __ClosureCtx_15071.Ctx(__param, _, _, _, _, _): __param; });
            props2 = var25.props;
            var55.doCutLineAttack(activeCutLine, cast(var25.props.width, Float), (switch (inf) { case __ClosureCtx_15071.Ctx(__param, _, _, _, _, _): __param; }).power);
        }
        if (lastAttack) {
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).removeAllAffects(5);
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).removeAllAffects(28);
            (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).enableRepelling();
            if ((switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).canLevelUp()) {
                (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).bossLevelUp();
            }
            for (cutLine_ in (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).activeCutLines) {
                cutLine_.isActive = false;
            }
            var activeCutLines2: Array<Dynamic> = (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, _, __param, _): __param; }).activeCutLines;
            activeCutLines2.splice(0, activeCutLines2.length);
        }
        return;
    }, (switch (inf) { case __ClosureCtx_15071.Ctx(_, _, _, __param, _, _): __param; }));
        }
    }

    public static function __anon_29811(inf: __ClosureCtx_15078, this_: Float): Void {
        if ((switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget == null) {
            return;
        }
        var anim: AnimManager = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).spr.get_anim();
        var var39: Float = 60.0 * (switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).lockAiAfter;
        if (var39 > 0.0) {
            anim.play((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).execAnim, null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = var39;
            }
        }
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).execAnimSpd, Float);
        }
        var nemesisTarget2: Entity = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget;
        var var66: Int;
        if (nemesisTarget2 == null) {
            var66 = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dir;
        } else {
            var var72: Float = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).xr;
            var66 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var72 * 24.0 ? -1 : 1);
        }
        var var82: Int = (var66 >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dir != var82) {
            (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).onDirChange(var82);
        }
        (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dir = var82;
        var targetDx: Float = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget.dx;
        var nemesisTargetCx: Int = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget.cx;
        var nemesisTargetDx: Float = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget.dx;
        var propsFrict: Float = cast((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).props.frict, Float);
        var realCx: Float = nemesisTargetCx + nemesisTargetDx * propsFrict;
        var var104: Float = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).cx - realCx;
        var realDist: Float = (var104 < 0.0 ? -var104 : var104);
        var propsDistance: Float = cast((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).props.distance, Float);
        var propsRange: Float = cast((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).props.range, Int);
        var var28: Float = realDist - propsRange;
        var dashDistance: Float = (propsDistance < realDist - propsRange ? propsDistance : var28);
        var var116: Int = Std.int((switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dir * dashDistance);
        (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dash(var116);
        var mvWalk: tool.mv.MobWalk = (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).get_mvWalk();
        var var32: (Void -> Bool) = function(): Bool {
        (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).bump(((switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).dir * 0.3 + (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).nemesisTarget.dx) * cast((switch (inf) { case __ClosureCtx_15078.Ctx(__param, _): __param; }).props.bump, Float), 0.0, true);
        (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).preventFallingFromBump = true;
        return true;
    };
        var var33: (Void -> Void);
        var33 = var32;
        mvWalk.onEndJump = var33;
        (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).gapCloserSkill.playReleaseSfx(null, null);
        if ((switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).isAntiShieldCombo) {
            (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).chainAntiShieldCombo(false);
        } else {
            (switch (inf) { case __ClosureCtx_15078.Ctx(_, __param): __param; }).chainComboAttack(false);
        }
    }

    public static function __anon_29813(arg0: __ClosureCtx_15081, inf: Float): Void {
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget == null) {
            return;
        }
        var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
        var nemesisTargetCx: Float = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget.cx;
        var var45: Int;
        if (nemesisTarget2 == null) {
            var45 = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir;
        } else {
            var var49: Float = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr;
            var45 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var49 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).props.distance, Float);
        var var60: Float = nemesisTargetCx + var45 * propsDistance;
        var newCx: Int = Std.int(var60 + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget.dx * cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).props.frict, Float));
        var targetDx: Float = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget.dx;
        var targetPf: Platform = ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).get_pf() != null ? (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).get_pf() : (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).lastPf);
        var var75: Int = targetPf.left + 2;
        var var81: Int = targetPf.left + targetPf.wid - 1 - 2;
        var var82: Int;
        if (newCx < var75) {
            var82 = var75;
        } else {
            if (var81 < newCx) {
                var82 = var81;
            } else {
                var82 = newCx;
            }
        }
        newCx = var82;
        var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
        var var86: Int;
        if (nemesisTarget3 == null) {
            var86 = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir;
        } else {
            var var92: Float = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr;
            var86 = ((nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 < var92 * 24.0 ? -1 : 1);
        }
        if (var86 == (newCx < (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget.cx ? -1 : 1)) {
            var anim: AnimManager = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).spr.get_anim();
            var var106: Float = 60.0 * (switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).lockAiAfter;
            if (var106 > 0.0) {
                anim.play((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).execAnim, null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = var106;
                }
            }
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).execAnimSpd, Float);
            }
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dashTo((newCx + 0.5) * 24.0);
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var var143: Int;
            if (nemesisTarget4 == null) {
                var143 = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir;
            } else {
                var var149: Float;
                var149 = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr;
                var143 = ((nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 < var149 * 24.0 ? -1 : 1);
            }
            var var160: Int = (-var143 >= 0 ? 1 : -1);
            if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir != var160) {
                (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).onDirChange(var160);
            }
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir = var160;
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).get_mvWalk().onEndJump = function() {
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget != null) {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).bump((-(switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).dir * 0.3 + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget.dx) * cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).props.bump, Float), 0.0, true);
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).preventFallingFromBump = true;
        }
    };
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).swapSkill.playReleaseSfx(null, null);
        }
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).isAntiShieldCombo) {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).chainAntiShieldCombo(false);
        } else {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).chainComboAttack(false);
        }
    }

    public static function __anon_29815(arg0: __ClosureCtx_15081): Void {
        (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnim, null, null).stopOnLastFrame();
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos = get2;
        }
        var sfxMaxDistanceCX: Null<Float> = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos.props.sfxMaxDistance;
        var var18: Float;
        var var23: Bool;
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget != null) {
            var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var18 = nemesisTarget3.cx + nemesisTarget3.xr - ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr);
            var23 = (var18 < 0.0 ? -var18 : var18) > cast(sfxMaxDistanceCX, Float);
        } else {
            var23 = false;
        }
        if (var23) {
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var lAudio2: LevelAudio = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._level.lAudio;
            var lungeAttackSfxCharge: hxd.res.Sound = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).lungeAttack.sfxCharge;
            var18 = (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0;
            var var66: Float = cast(sfxMaxDistanceCX, Float);
            var var68: Int;
            if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }) == null) {
                var68 = nemesisTarget2.dir;
            } else {
                var var71: Float;
                var71 = nemesisTarget2.cx + nemesisTarget2.xr;
                var68 = (((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr) * 24.0 < var71 * 24.0 ? -1 : 1);
            }
            var18 += var66 * var68;
            var event: Event = lAudio2.playEventAt(lungeAttackSfxCharge, var18, ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
            event.holdWhile(function(): Bool {
        var life2: Int = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).lungeAttack.chargeF > 0.0;
        }
        return false;
    }, false, 0.1, null);
        } else {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).lungeAttack.playChargeSfx(null, null);
        }
        (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).lookAt((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget);
        (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).get_mvWalk().cancelJump();
        (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cancelVelocities();
    }

    public static function __anon_29819(arg0: __ClosureCtx_15081): Void {
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos = get2;
        }
        var sfxMaxDistanceCX: Null<Float> = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos.props.sfxMaxDistance;
        var var12: Float;
        var var17: Bool;
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget != null) {
            var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var12 = nemesisTarget3.cx + nemesisTarget3.xr - ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr);
            var17 = (var12 < 0.0 ? -var12 : var12) > cast(sfxMaxDistanceCX, Float);
        } else {
            var17 = false;
        }
        if (var17) {
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var lAudio2: LevelAudio = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._level.lAudio;
            var firewaveAtkSfxCharge: hxd.res.Sound = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).firewaveAtk.sfxCharge;
            var12 = (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0;
            var var67: Float = cast(sfxMaxDistanceCX, Float);
            var var69: Int;
            if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }) == null) {
                var69 = nemesisTarget2.dir;
            } else {
                var var16: Float;
                var16 = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0;
                var69 = (((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr) * 24.0 < var16 ? -1 : 1);
            }
            var12 += var67 * var69;
            var event: Event = lAudio2.playEventAt(firewaveAtkSfxCharge, var12, ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
            event.holdWhile(function(): Bool {
        var life2: Int = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).firewaveAtk.chargeF > 0.0;
        }
        return false;
    }, false, 0.1, null);
        } else {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).firewaveAtk.playChargeSfx(null, null);
        }
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).fxId != null) {
            var fxId2: String = (switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).fxId;
            var var120: Float = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).firewaveAtk.getCastSpeed();
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).playFx(fxId2, var120, (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).firewaveAtk);
        }
        (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).startHandSmokeS((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).charge + (switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).lockAiAfter * 0.5);
    }

    public static function __anon_29825(f: __ClosureCtx_12071_Queen): Void {
        (switch (f) { case __ClosureCtx_12071_Queen.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071_Queen.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071_Queen.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_29826(f: __ClosureCtx_12071_Queen): Void {
        (switch (f) { case __ClosureCtx_12071_Queen.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071_Queen.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071_Queen.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_29847(arg0: __ClosureCtx_15081): Void {
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnim != null) {
            var stopOnLastFrame2: AnimManager = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnim, null, null).stopOnLastFrame();
            if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
                stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            }
        }
        var var19: Float;
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).fxId != null) {
            var fxId2: String = (switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).fxId;
            var19 = cast((switch (arg0) { case __ClosureCtx_15081.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            var19 *= (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).shockWaveAtk.getCastSpeed();
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).playFx(fxId2, var19, (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).shockWaveAtk);
        }
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos = get2;
        }
        var sfxMaxDistanceCX: Null<Float> = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._infos.props.sfxMaxDistance;
        var var34: Bool;
        if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget != null) {
            var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var19 = nemesisTarget3.cx + nemesisTarget3.xr - ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr);
            var34 = (var19 < 0.0 ? -var19 : var19) > cast(sfxMaxDistanceCX, Float);
        } else {
            var34 = false;
        }
        if (var34) {
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).nemesisTarget;
            var lAudio2: LevelAudio = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; })._level.lAudio;
            var shockWaveAtkSfxCharge: hxd.res.Sound = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).shockWaveAtk.sfxCharge;
            var19 = (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0;
            var var93: Float = cast(sfxMaxDistanceCX, Float);
            var var95: Int;
            if ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }) == null) {
                var95 = nemesisTarget2.dir;
            } else {
                var var98: Float;
                var98 = nemesisTarget2.cx + nemesisTarget2.xr;
                var95 = (((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).xr) * 24.0 < var98 * 24.0 ? -1 : 1);
            }
            var19 += var93 * var95;
            var event: Event = lAudio2.playEventAt(shockWaveAtkSfxCharge, var19, ((switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
            event.holdWhile(function(): Bool {
        var life2: Int = (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).shockWaveAtk.chargeF > 0.0;
        }
        return false;
    }, false, 0.1, null);
        } else {
            (switch (arg0) { case __ClosureCtx_15081.Ctx(__param, _): __param; }).shockWaveAtk.playChargeSfx(null, null);
        }
    }

    public static function __anon_29873(arg0: __ClosureCtx_15102, capturedBullets: Float): Void {
        var var2: Int = 0;
        while (true) {
            var var18: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_15102.Ctx(_, __param): __param; })[0];
            if (var2 >= var18.length) {
                break;
            }
            var bullet: en.Bullet;
            bullet = (switch (arg0) { case __ClosureCtx_15102.Ctx(_, __param): __param; })[0][var2];
            var2++;
            if (bullet.hasAmmoToRetrieve()) {
                var e: en.loot.Ammo = bullet.createAmmoDrop();
                e.fallFromEntity(null);
                e.dx = (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
                e.dy = (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            }
            bullet.destroy();
        }
        (switch (arg0) { case __ClosureCtx_15102.Ctx(__param, _): __param; }).switchToDefensive();
        (switch (arg0) { case __ClosureCtx_15102.Ctx(__param, _): __param; }).stopHandSmoke();
    }

    public static function __anon_29876(arg0: __ClosureCtx_15105, slowTimeF: Float): Void {
        if ((switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade != null) {
            var focusedGrenade2: en.Grenade = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
            if (!focusedGrenade2.destroyed) {
                var focusedGrenade3: en.Grenade;
                focusedGrenade3 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
                var var8: Int;
                if (focusedGrenade3 == null) {
                    var8 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).dir;
                } else {
                    var var106: Float;
                    var106 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).xr;
                    var8 = ((focusedGrenade3.cx + focusedGrenade3.xr) * 24.0 < var106 * 24.0 ? -1 : 1);
                }
                var var114: Int;
                var114 = (var8 >= 0 ? 1 : -1);
                if ((switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).dir != var114) {
                    (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).onDirChange(var114);
                }
                (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).dir = var114;
                var disableGrenadeSkill2: tool.skill.OldMobSkill;
                disableGrenadeSkill2 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).disableGrenadeSkill;
                var var125: Float;
                var125 = disableGrenadeSkill2.chargeMaxF - disableGrenadeSkill2.chargeF;
                var chargeMaxF2: Float;
                chargeMaxF2 = disableGrenadeSkill2.chargeMaxF;
                var var127: Float;
                if (var125 < 0.0) {
                    var127 = 0.0;
                } else {
                    if (chargeMaxF2 < var125) {
                        var127 = chargeMaxF2;
                    } else {
                        var127 = var125;
                    }
                }
                var var129: Float;
                var129 = var127 / (switch (arg0) { case __ClosureCtx_15105.Ctx(_, __param): __param; });
                var slowRatio: Float;
                slowRatio = (var129 < 0.0 ? 0.0 : (var129 > 1.0 ? 1.0 : var129));
                var focusedGrenade4: en.Grenade;
                focusedGrenade4 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
                var focusedGrenadeDx: Float;
                focusedGrenadeDx = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade.dx;
                focusedGrenade4.dx = (1.0 - slowRatio) * focusedGrenadeDx;
                var focusedGrenade5: en.Grenade;
                focusedGrenade5 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
                var focusedGrenadeDy: Float;
                focusedGrenadeDy = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade.dy;
                focusedGrenade5.dy = (1.0 - slowRatio) * focusedGrenadeDy;
                var focusedGrenade6: en.Grenade;
                focusedGrenade6 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
                var focusedGrenadeGravity: Float;
                focusedGrenadeGravity = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade.gravity;
                focusedGrenade6.gravity = (1.0 - slowRatio) * focusedGrenadeGravity;
                if (!(switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade.cd._hasSetF(-1528823808, 0.04 * (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade.cd.baseFps, false)) {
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
                    var rnd: ((Float, Float, ?Null<Bool>) -> Float);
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
                    var irnd: ((Int, Int, ?Null<Bool>) -> Int);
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
                    fx2 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; })._level.fx;
                    var fxTile: tool.FxTileCache;
                    fxTile = Assets.fxTile;
                    var var59: ((HParticle) -> Void);
                    var59 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; })._level.fx._trackEntity;
                    var focusedGrenade7: en.Grenade;
                    focusedGrenade7 = (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).focusedGrenade;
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
                    var PIHALF: Float;
                    PIHALF = 1.5707963267948966;
                    var PI2: Float;
                    PI2 = 6.283185307179586;
                    var PI: Float;
                    PI = 3.141592653589793;
                    var GRID: Int;
                    GRID = 24;
                    fx = fx2;
                    var followFunction: ((HParticle) -> Void);
                    followFunction = var59;
                    var tracked: en.Grenade;
                    tracked = focusedGrenade7;
                    var sizeScale: Float;
                    sizeScale = 1.5;
                    var colorHot: Int;
                    colorHot = 11158783;
                    var colorCold: Int;
                    colorCold = 8913117;
                    GRID = 24;
                    PI = 3.1416;
                    var n: Int;
                    n = 2;
                    var i: Int;
                    i = 0;
                    while (i < n) {
                        i++;
                        var lifeS: Float;
                        lifeS = 0.15;
                        var p: HParticle;
                        p = fx.allocBgNormal(fx.getTile("fxBlurrySmoke"), (tracked.cx + tracked.xr) * 24.0 + rnd(0.0, 5.0, true) * sizeScale, (tracked.cy + tracked.yr) * 24.0 - tracked.hei * 0.5 + rnd(0.0, 5.0, true) * sizeScale, (null : { var __alloc: Int; }));
                        var pT: h2d.Tile;
                        pT = p.t;
                        var width2: Int;
                        width2 = pT.width;
                        pT.dx = -Std.int(0.5 * pT.width);
                        var height2: Int;
                        height2 = pT.height;
                        pT.dy = -Std.int(0.5 * pT.height);
                        p.animXr = 0.5;
                        p.animYr = 0.5;
                        var var223: Float;
                        var223 = 16777215 >>> 16;
                        var var229: Float;
                        var229 = ((0 >>> 16) - var223) * 1.0;
                        var var230: Float;
                        var230 = var223 + var229;
                        p.r = Std.int((var223 + var229 > 0.0 ? var230 + 0.5 : (var230 < 0.0 ? var230 - 0.5 : 0.0))) / 255.0;
                        var var244: Float;
                        var244 = 16777215 >>> 8 & 255;
                        var var252: Float;
                        var252 = var244 + ((0 >>> 8 & 255) - var244) * 1.0;
                        p.g = Std.int((var252 > 0.0 ? var252 + 0.5 : (var252 < 0.0 ? var252 - 0.5 : 0.0))) / 255.0;
                        var var264: Float;
                        var264 = 16777215 & 255;
                        var var269: Float;
                        var269 = ((0 & 255) - var264) * 1.0;
                        var var270: Float;
                        var270 = var264 + var269;
                        p.b = Std.int((var264 + var269 > 0.0 ? var270 + 0.5 : (var270 < 0.0 ? var270 - 0.5 : 0.0))) / 255.0;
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
        (switch (arg0) { case __ClosureCtx_15105.Ctx(__param, _): __param; }).disableGrenadeSkill.interrupt();
    }

    public static function __anon_29889(arg0: __ClosureCtx_15097, tpReactions: Float): Void {
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).move.stop();
        var cx2: Int = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cx;
        var tpDir: Int = ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).middlePoint.cx < cx2 ? -1 : 1);
        var tpDist: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_15097.Ctx(_, _, __param): __param; }).props.distance, Float));
        var immunityTime: Null<Float> = (switch (arg0) { case __ClosureCtx_15097.Ctx(_, _, __param): __param; }).props.duration;
        var waitTime: Null<Float> = (switch (arg0) { case __ClosureCtx_15097.Ctx(_, _, __param): __param; }).props.duration2;
        if ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._infos = get3;
        }
        var color: Null<Int> = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._infos.props.color;
        var tpPoint: tool.CPoint = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).lastStablePt;
        var var29: Bool;
        if ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).nemesisTarget != null) {
            var var23: LevelMap = ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level.map);
            var nemesisTargetCx: Int = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).nemesisTarget.cx;
            var var81: Int = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).middlePoint.cy + 1;
            var29 = var23.hasColl(nemesisTargetCx, var81);
        } else {
            var29 = false;
        }
        if (var29) {
            var middlePointCy: Int = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).middlePoint.cy;
            tpPoint.cx = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).nemesisTarget.cx + tpDist * tpDir;
            tpPoint.cy = middlePointCy;
        } else {
            var var104: LevelMap = ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level.map);
            var tpPointCx: Int = tpPoint.cx;
            var tpPointCy: Int = tpPoint.cy;
            if (var104.hasColl(tpPointCx, tpPointCy)) {
                var middlePointCy2: Int;
                middlePointCy2 = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).middlePoint.cy;
                tpPoint.cx = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).middlePoint.cx;
                tpPoint.cy = middlePointCy2;
            }
        }
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cd;
        cd2._unsetK(264241152);
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).ignoreGround = null;
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cancelVelocities();
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).setAffectS(28, cast(immunityTime, Float));
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).disableRepellingForS(cast(immunityTime, Float), true);
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level.fx.entityTeleport(((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).hei * 0.5, (tpPoint.cx + 0.5) * 24.0, (tpPoint.cy + 0.5) * 24.0 - 24.0, cast(color, Int));
        var var181: en.mob.boss.Queen = (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; });
        var tpPointCx2: Int = tpPoint.cx;
        var tpPointCy2: Int = tpPoint.cy;
        var var40: Null<Float> = (tpDir == -1 ? 0.25 : 0.75);
        var181.setPosCase(tpPointCx2, tpPointCy2, var40, cast 1);
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).lookAt((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).nemesisTarget);
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).colorBlink(cast(color, Int), 0.9, cast(immunityTime, Float) * 0.25);
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; })._level.fx.petSpawn((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }), cast(color, Int));
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).fallTpSkill.playReleaseSfx(null, null);
        if ((switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).cd.fastCheck.exists(-1524629504)) {
            var random2: Int = Std.random((switch (arg0) { case __ClosureCtx_15097.Ctx(_, __param, _): __param; }).length - 1 + 1);
            var line: String = (switch (arg0) { case __ClosureCtx_15097.Ctx(_, __param, _): __param; })[random2];
            (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).say(line, 16715828, 0, 0);
        }
        (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).delayer.addS(null, function() {
        if (Std.random(2) == 0) {
            (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).chainComboAttack(true);
        } else {
            (switch (arg0) { case __ClosureCtx_15097.Ctx(__param, _, _): __param; }).chainComboEnder();
        }
    }, cast(waitTime, Float));
    }

    public static function __anon_29905(arg0: __ClosureCtx_15090): Void {
        var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).nemesisTarget;
        var var4: Int;
        var var6: Float;
        if (nemesisTarget2 == null) {
            var4 = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dir;
        } else {
            var6 = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).cx;
            var6 += (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).xr;
            var6 *= 24.0;
            var4 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < var6 ? -1 : 1);
        }
        var var56: Int = (var4 >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dir != var56) {
            (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).onDirChange(var56);
        }
        (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dir = var56;
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        if ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; })._infos = get2;
        }
        var sfxMaxDistanceCX: Null<Float> = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; })._infos.props.sfxMaxDistance;
        var var31: Bool;
        if ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).nemesisTarget != null) {
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).nemesisTarget;
            var6 = nemesisTarget4.cx + nemesisTarget4.xr - ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).xr);
            var31 = (var6 < 0.0 ? -var6 : var6) > cast(sfxMaxDistanceCX, Float);
        } else {
            var31 = false;
        }
        if (var31) {
            var nemesisTarget5: Entity = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).nemesisTarget;
            var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).nemesisTarget;
            var lAudio2: LevelAudio = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; })._level.lAudio;
            var dispellAOESkillSfxCharge: hxd.res.Sound = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dispellAOESkill.sfxCharge;
            var6 = (nemesisTarget5.cx + nemesisTarget5.xr) * 24.0;
            var var101: Float = cast(sfxMaxDistanceCX, Float);
            var var103: Int;
            if ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }) == null) {
                var103 = nemesisTarget3.dir;
            } else {
                var var8: Float;
                var8 = (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0;
                var103 = (((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).xr) * 24.0 < var8 ? -1 : 1);
            }
            var6 += var101 * var103;
            var event: Event = lAudio2.playEventAt(dispellAOESkillSfxCharge, var6, ((switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).hei * 0.5, null, null, null);
            event.holdWhile(function(): Bool {
        var life2: Int = (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dispellAOESkill.chargeF > 0.0;
        }
        return false;
    }, false, 0.1, null);
        } else {
            (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dispellAOESkill.playChargeSfx(null, null);
        }
        if ((switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).fxId != null) {
            var fxId2: String = (switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).fxId;
            var var141: Float = cast((switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).chargeAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dispellAOESkill.getCastSpeed();
            (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).playFx(fxId2, var141, (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).dispellAOESkill);
        }
        var var145: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_15090.Ctx(_, _, __param): __param; });
        var145[0] = false;
        (switch (arg0) { case __ClosureCtx_15090.Ctx(__param, _, _): __param; }).startHandSmokeS((switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).charge + (switch (arg0) { case __ClosureCtx_15090.Ctx(_, __param, _): __param; }).lockAiAfter * 0.5);
    }

    public static function __anon_29910(arg0: __ClosureCtx_15122, inf: Float): (Void -> tool.atk.AttackData) {
        if ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos == null) {
            var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos = get4;
        }
        var sfxMaxDistanceCX: Null<Float> = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos.props.sfxMaxDistance;
        var var18: Bool;
        if ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).nemesisTarget != null) {
            var nemesisTarget3: Entity = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).nemesisTarget;
            var var60: Float = nemesisTarget3.cx + nemesisTarget3.xr - ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).xr);
            var18 = (var60 < 0.0 ? -var60 : var60) > cast(sfxMaxDistanceCX, Float);
        } else {
            var18 = false;
        }
        var var17: Float;
        if (var18) {
            var nemesisTarget4: Entity = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).nemesisTarget;
            var nemesisTarget2: Entity = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).nemesisTarget;
            var lAudio2: LevelAudio = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._level.lAudio;
            var dispellAOESkillSfxRelease: hxd.res.Sound = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).dispellAOESkill.sfxRelease;
            var var72: Float = (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0;
            var var73: Float = cast(sfxMaxDistanceCX, Float);
            var var75: Int;
            if ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }) == null) {
                var75 = nemesisTarget2.dir;
            } else {
                var17 = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0;
                var75 = (((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).xr) * 24.0 < var17 ? -1 : 1);
            }
            lAudio2.playEventAt(dispellAOESkillSfxRelease, var72 + var73 * var75, ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).hei * 0.5, null, null, null);
        } else {
            (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).dispellAOESkill.playReleaseSfx(null, null);
        }
        (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).removeAllAffects(89);
        (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).removeAllAffects(90);
        (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).removeAllAffects(88);
        (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).removeAllAffects(91);
        (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).removeAllAffects(94);
        var dist: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_15122.Ctx(_, __param, _): __param; }).props.distance, Float));
        var var113: en.mob.boss.Queen = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; });
        var var117: Int = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).dir * dist;
        var cy2: Int = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cy;
        var radius2: Float = (switch (arg0) { case __ClosureCtx_15122.Ctx(_, __param, _): __param; }).radius;
        var17 = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).dir;
        var17 *= cast((switch (arg0) { case __ClosureCtx_15122.Ctx(_, __param, _): __param; }).props.speed, Float);
        var fireWall2: en.FireWall = new en.FireWall(var113, "dispelAOE", var117, cy2, 20, radius2, var17);
        fireWall2.init();
        var fw: en.FireWall = fireWall2;
        var var130: Int = dist + 1;
        for (i in -2...var130) {
            var var40: ((Int) -> Bool);
            var40 = (switch (arg0) { case __ClosureCtx_15122.Ctx(_, _, __param): __param; });
            var cx2: Int;
            cx2 = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cx;
            var var133: en.mob.boss.Queen;
            var133 = (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; });
            var dir2: Int;
            dir2 = var133.dir;
            var40(cx2 + var133.dir * i);
        }
        fw.destroyOnBlock = false;
        fw.destroyOnTouch = false;
        fw.playFx = () -> {
        var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        if (!fw.cd._hasSetF(-1589641216, 0.1 * fw.cd.baseFps, false)) {
            var fx2: Fx = fw._level.fx;
            var var51: Float = (switch (arg0) { case __ClosureCtx_15122.Ctx(_, __param, _): __param; }).radius * 24.0 * 0.5;
            var hei2: Float = fw.hei;
            if ((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos == null) {
                get3 = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).type);
                (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos = get3;
            }
            fx2.fireWall(fw, var51, hei2, (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._infos.props.color, 5.0);
        }
        return;
    };
        fw.onFixedUpdate = () -> {
        var up: Int = Std.int(fw.cy - fw.hei);
        var clearedOne: Bool = (switch (arg0) { case __ClosureCtx_15122.Ctx(_, _, __param): __param; })(fw.cx);
        if (clearedOne) {
            (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), fw.cx, (switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }).cy - 2, null, null, null);
        }
        return;
    };
        var var45: (Void -> tool.atk.AttackData) = function(): tool.atk.AttackData {
        var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_15122.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15122.Ctx(_, __param, _): __param; }).power, null);
        ad.addTag(14);
        ad.addTag(7);
        return ad;
    };
        fw.createTouchAttack = var45;
        return var45;
    }

    public static function __anon_29922(skillName: __ClosureCtx_15132, atk: Float): Void {
        if ((switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).nemesisTarget == null && (switch (skillName) { case __ClosureCtx_15132.Ctx(_, __param, _): __param; }).getTouchingAreaFor((switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).nemesisTarget) == null) {
            var attackDealtMemory2: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; } = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).attackDealtMemory;
            attackDealtMemory2.miss++;
            var nemesisTarget3: Entity = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).nemesisTarget;
            var dir2: Int = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).dir;
            var var9: Int;
            if (nemesisTarget3 == null) {
                var9 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).dir;
            } else {
                var var41: Float;
                var41 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).cx + (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).xr;
                var9 = ((nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 < var41 * 24.0 ? -1 : 1);
            }
            if (dir2 != var9) {
                var attackDealtMemory3: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                attackDealtMemory3 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).attackDealtMemory;
                attackDealtMemory3.rolledAcross++;
            }
            var nemesisTarget2: Entity = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).nemesisTarget;
            var var55: Float;
            if (nemesisTarget2 == null) {
                var55 = 99999.0;
            } else {
                var var57: Float;
                if (nemesisTarget2 == null) {
                    var57 = 99999.0;
                } else {
                    var var66: Float;
                    var66 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).cx + (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                    var var82: Float;
                    var82 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).cy + (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                    var57 = var66 * var66 + var82 * var82;
                }
                var55 = Math.sqrt(var57);
            }
            if ((switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; })._infos == null) {
                var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                get2 = Data.mob.byId.get((switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).type);
                (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; })._infos = get2;
            }
            var propsNear: Float = cast((switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; })._infos.props.near, Float);
            if (var55 >= propsNear) {
                var attackDealtMemory4: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                attackDealtMemory4 = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).attackDealtMemory;
                attackDealtMemory4.gotAway++;
            }
        }
        var bossRushModifiers2: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).bossRushModifiers;
            if (bossRushModifiers3.sliceOnEverySwordHit) {
                (switch (skillName) { case __ClosureCtx_15132.Ctx(_, _, __param): __param; }).meleeCutLineAttack((switch (skillName) { case __ClosureCtx_15132.Ctx(__param, _, _): __param; }));
            }
        }
    }

    public static function __anon_29923(attackTags: __ClosureCtx_15135, inf: Entity): Void {
        var var6: Entity = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; });
        var var14: Bool;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            var var10: LevelMap = ((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; })._level == null ? null : (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; })._level.map);
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = var10.hasColl(infCx, infCy);
        }
        var var103: Bool;
        if (var14) {
            var103 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).sightCheckCase(inf.cx - 1, inf.cy, false, null) || (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var112: Int = Std.int(((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cx + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).xr) * 24.0 / 24.0);
            var var126: Int = Std.int((((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cy + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).hei * 0.5) / 24.0);
            var var135: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var146: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var var147: Int;
                var147 = var112;
                var var30: Int;
                var30 = var126;
                var var31: Int;
                var31 = var135;
                var var32: Int;
                var32 = var146;
                var var149: LevelMap = (var6._level == null ? null : var6._level.map);
                var var17: LevelMap;
                var var38: Bool;
                if (var112 >= 0 && var112 < var149.wid && var126 >= 0 && var126 < var149.hei) {
                    if (var149.hasColl(var112, var126) && var149.collisions[var112 + var126 * var149.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var112 >= 0 && var112 < var17.wid && var126 >= 0 && var126 < var17.hei) {
                                if (var17.collisions[var112 + var126 * var17.wid] & 8 != 0) {
                                    if (var17.hasColl(var112, var126 + 1)) {
                                        var38 = var112 >= 0 && var112 < var17.wid && var126 - 1 >= 0 && var126 - 1 < var17.hei && var17.collisions[var112 + (var126 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var112 >= 0 && var112 < var17.wid && var126 >= 0 && var126 < var17.hei) {
                            if (var17.collisions[var112 + var126 * var17.wid] & 8 != 0) {
                                if (var17.hasColl(var112, var126 + 1)) {
                                    var38 = var112 >= 0 && var112 < var17.wid && var126 - 1 >= 0 && var126 - 1 < var17.hei && var17.collisions[var112 + (var126 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                var var41: Bool;
                if (!var38) {
                    var var235: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var237: Int;
                    var237 = cast(null, Int);
                    var var240: Int;
                    var240 = var112 + var126 * var235.wid;
                    if (var240 >= var235.fastSpots.length) {
                        var41 = false;
                    } else {
                        var var42: SpotFlags;
                        var42 = var235.fastSpots[var240];
                        if (var42 != null && (var237 > 31 ? var42.high : var42.low) & 1 << var237 != 0) { var41 = true; } else { var41 = false; }
                    }
                } else {
                    var41 = true;
                }
                var var361: Bool;
                if (var41) {
                    var var251: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var36: LevelMap;
                    var var45: Bool;
                    if (var135 >= 0 && var135 < var251.wid && var146 >= 0 && var146 < var251.hei) {
                        if (var251.hasColl(var135, var146) && var251.collisions[var135 + var146 * var251.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var135 >= 0 && var135 < var36.wid && var146 >= 0 && var146 < var36.hei) {
                                    if (var36.collisions[var135 + var146 * var36.wid] & 8 != 0) {
                                        if (var36.hasColl(var135, var146 + 1)) {
                                            var45 = var135 >= 0 && var135 < var36.wid && var146 - 1 >= 0 && var146 - 1 < var36.hei && var36.collisions[var135 + (var146 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var135 >= 0 && var135 < var36.wid && var146 >= 0 && var146 < var36.hei) {
                                if (var36.collisions[var135 + var146 * var36.wid] & 8 != 0) {
                                    if (var36.hasColl(var135, var146 + 1)) {
                                        var45 = var135 >= 0 && var135 < var36.wid && var146 - 1 >= 0 && var146 - 1 < var36.hei && var36.collisions[var135 + (var146 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    var var46: Bool;
                    if (!var45) {
                        var var342: LevelMap = (var6._level == null ? null : var6._level.map);
                        var var344: Int;
                        var344 = cast(null, Int);
                        var var347: Int;
                        var347 = var135 + var146 * var342.wid;
                        if (var347 >= var342.fastSpots.length) {
                            var46 = false;
                        } else {
                            var var352: SpotFlags;
                            var352 = var342.fastSpots[var347];
                            if (var352 != null && (var344 > 31 ? var352.high : var352.low) & 1 << var344 != 0) { var46 = true; } else { var46 = false; }
                        }
                    } else {
                        var46 = true;
                    }
                    var361 = !var46;
                } else {
                    var361 = true;
                }
                if (var361) {
                    var103 = false;
                } else {
                    var var364: Int;
                    var364 = var146 - var126;
                    var var365: Int;
                    var365 = var135 - var112;
                    var var367: Int;
                    var367 = (var364 < 0 ? -var364 : var364);
                    var var369: Int;
                    var369 = (var365 < 0 ? -var365 : var365);
                    var var370: Bool;
                    var370 = var367 > var369;
                    if (var367 > var369) {
                        var147 = var126;
                        var30 = var112;
                        var31 = var146;
                        var32 = var135;
                    }
                    if (var31 < var147) {
                        var var371: Int;
                        var371 = var147;
                        var147 = var31;
                        var31 = var371;
                        var var372: Int;
                        var372 = var30;
                        var30 = var32;
                        var32 = var372;
                    }
                    var var373: Int;
                    var373 = var31 - var147;
                    var var374: Int;
                    var374 = var32 - var30;
                    var var376: Int;
                    var var376T: Int = (var374 < 0 ? -var374 : var374);
                    var376 = Math.floor(var376T);
                    var var380: Int;
                    var380 = Math.floor(var373 / 2.0);
                    var var50: Int;
                    var50 = var30;
                    var var51: Int;
                    var51 = (var30 < var32 ? 1 : -1);
                    var var381: Bool;
                    var381 = true;
                    if (var370) {
                        var var53: Int;
                        var53 = var31 + 1;
                        for (var382 in var147...var53) {
                            var var384: LevelMap = (var6._level == null ? null : var6._level.map);
                            var var417: LevelMap;
                            var var59: Bool;
                            if (var50 >= 0 && var50 < var384.wid && var382 >= 0 && var382 < var384.hei) {
                                var var403: Bool;
                                if (var50 >= 0 && var50 < var384.wid && var382 >= 0 && var382 < var384.hei) {
                                    var wid2: Int;
                                    wid2 = var384.wid;
                                    var403 = var384.collisions[var50 + var382 * var384.wid] & 1 != 0;
                                } else {
                                    var403 = true;
                                }
                                if (var403) {
                                    var wid3: Int;
                                    wid3 = var384.wid;
                                    if (var384.collisions[var50 + var382 * var384.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var417 = null;
                                            } else {
                                                var417 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var417.wid && var382 >= 0 && var382 < var417.hei) {
                                                if (var417.collisions[var50 + var382 * var417.wid] & 8 != 0) {
                                                    if (var417.hasColl(var50, var382 + 1)) {
                                                        var59 = var50 >= 0 && var50 < var417.wid && var382 - 1 >= 0 && var382 - 1 < var417.hei && var417.collisions[var50 + (var382 - 1) * var417.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var417 = null;
                                    } else {
                                        var417 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var417.wid && var382 >= 0 && var382 < var417.hei) {
                                        if (var417.collisions[var50 + var382 * var417.wid] & 8 != 0) {
                                            if (var417.hasColl(var50, var382 + 1)) {
                                                var59 = var50 >= 0 && var50 < var417.wid && var382 - 1 >= 0 && var382 - 1 < var417.hei && var417.collisions[var50 + (var382 - 1) * var417.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            var var61: Bool;
                            if (!var59) {
                                var var471: LevelMap = (var6._level == null ? null : var6._level.map);
                                var var473: Int;
                                var473 = cast(null, Int);
                                var wid4: Int;
                                wid4 = var471.wid;
                                var var476: Int;
                                var476 = var50 + var382 * var471.wid;
                                if (var476 >= var471.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var var481: SpotFlags;
                                    var481 = var471.fastSpots[var476];
                                    if (var481 != null && (var473 > 31 ? var481.high : var481.low) & 1 << var473 != 0) { var61 = true; } else { var61 = false; }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var381 = false;
                                break;
                            }
                            var var491: Int;
                            var491 = var380 - var376;
                            var380 = var491;
                            if (var491 < 0) {
                                var50 += var51;
                                var380 += var373;
                            }
                        }
                    } else {
                        var var497: Int;
                        var497 = var31 + 1;
                        for (var498 in var147...var497) {
                            var var500: LevelMap = (var6._level == null ? null : var6._level.map);
                            var var536: LevelMap;
                            var var591: Bool;
                            if (var498 >= 0 && var498 < var500.wid && var50 >= 0 && var50 < var500.hei) {
                                var var522: Bool;
                                if (var498 >= 0 && var498 < var500.wid && var50 >= 0 && var50 < var500.hei) {
                                    var wid5: Int;
                                    wid5 = var500.wid;
                                    var522 = var500.collisions[var498 + var50 * var500.wid] & 1 != 0;
                                } else {
                                    var522 = true;
                                }
                                if (var522) {
                                    var wid6: Int;
                                    wid6 = var500.wid;
                                    if (var500.collisions[var498 + var50 * var500.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var536 = null;
                                            } else {
                                                var536 = var6._level.map;
                                            }
                                            if (var498 >= 0 && var498 < var536.wid && var50 >= 0 && var50 < var536.hei) {
                                                if (var536.collisions[var498 + var50 * var536.wid] & 8 != 0) {
                                                    if (var536.hasColl(var498, var50 + 1)) {
                                                        var591 = var498 >= 0 && var498 < var536.wid && var50 - 1 >= 0 && var50 - 1 < var536.hei && var536.collisions[var498 + (var50 - 1) * var536.wid] & 512 != 0;
                                                    } else {
                                                        var591 = true;
                                                    }
                                                } else {
                                                    var591 = false;
                                                }
                                            } else {
                                                var591 = false;
                                            }
                                        } else {
                                            var591 = false;
                                        }
                                    } else {
                                        var591 = true;
                                    }
                                } else {
                                    var591 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var536 = null;
                                    } else {
                                        var536 = var6._level.map;
                                    }
                                    if (var498 >= 0 && var498 < var536.wid && var50 >= 0 && var50 < var536.hei) {
                                        if (var536.collisions[var498 + var50 * var536.wid] & 8 != 0) {
                                            if (var536.hasColl(var498, var50 + 1)) {
                                                var591 = var498 >= 0 && var498 < var536.wid && var50 - 1 >= 0 && var50 - 1 < var536.hei && var536.collisions[var498 + (var50 - 1) * var536.wid] & 512 != 0;
                                            } else {
                                                var591 = true;
                                            }
                                        } else {
                                            var591 = false;
                                        }
                                    } else {
                                        var591 = false;
                                    }
                                } else {
                                    var591 = false;
                                }
                            }
                            var var601: Bool;
                            if (!var591) {
                                var var593: LevelMap = (var6._level == null ? null : var6._level.map);
                                var var595: Int;
                                var595 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var593.wid;
                                var var598: Int;
                                var598 = var498 + var50 * var593.wid;
                                if (var598 >= var593.fastSpots.length) {
                                    var601 = false;
                                } else {
                                    var var604: SpotFlags;
                                    var604 = var593.fastSpots[var598];
                                    if (var604 != null && (var595 > 31 ? var604.high : var604.low) & 1 << var595 != 0) { var601 = true; } else { var601 = false; }
                                }
                            } else {
                                var601 = true;
                            }
                            if (!var601) {
                                var381 = false;
                                break;
                            }
                            var var614: Int;
                            var614 = var380 - var376;
                            var380 = var614;
                            if (var614 < 0) {
                                var50 += var51;
                                var380 += var373;
                            }
                        }
                    }
                    var103 = var381;
                }
            } else {
                var var618: Int;
                var618 = var112;
                var var619: Int;
                var619 = var126;
                var var620: Int;
                var620 = var135;
                var var621: Int;
                var621 = var146;
                var var62: ((Int, Int) -> Bool) = (false ? (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).isPositionEmptyWithoutOneWay : (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).isPositionEmpty);
                if (var62(var112, var126) && var62(var135, var146)) {
                    var var627: Int;
                    var627 = var146 - var126;
                    var var628: Int;
                    var628 = var135 - var112;
                    var var630: Int;
                    var630 = (var627 < 0 ? -var627 : var627);
                    var var632: Int;
                    var632 = (var628 < 0 ? -var628 : var628);
                    var var633: Bool;
                    var633 = var630 > var632;
                    if (var630 > var632) {
                        var618 = var126;
                        var619 = var112;
                        var620 = var146;
                        var621 = var135;
                    }
                    if (var620 < var618) {
                        var var634: Int;
                        var634 = var618;
                        var618 = var620;
                        var620 = var634;
                        var var635: Int;
                        var635 = var619;
                        var619 = var621;
                        var621 = var635;
                    }
                    var var636: Int;
                    var636 = var620 - var618;
                    var var637: Int;
                    var637 = var621 - var619;
                    var var641: Int;
                    var var641T: Int = (var637 < 0 ? -var637 : var637);
                    var641 = Math.floor(var641T);
                    var var645: Int;
                    var645 = Math.floor(var636 / 2.0);
                    var var646: Int;
                    var646 = var619;
                    var var647: Int;
                    var647 = (var619 < var621 ? 1 : -1);
                    var var648: Bool;
                    var648 = true;
                    if (var633) {
                        var var651: Int;
                        var651 = var620 + 1;
                        for (var652 in var618...var651) {
                            if (!var62(var646, var652)) {
                                var648 = false;
                                break;
                            }
                            var var655: Int;
                            var655 = var645 - var641;
                            var645 = var655;
                            if (var655 < 0) {
                                var646 += var647;
                                var645 += var636;
                            }
                        }
                    } else {
                        var var661: Int;
                        var661 = var620 + 1;
                        for (var662 in var618...var661) {
                            if (!var62(var662, var646)) {
                                var648 = false;
                                break;
                            }
                            var var665: Int;
                            var665 = var645 - var641;
                            var645 = var665;
                            if (var665 < 0) {
                                var646 += var647;
                                var645 += var636;
                            }
                        }
                    }
                    var103 = var648;
                } else {
                    var103 = false;
                }
            }
        }
        if (!var103) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }), (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, __param, _): __param; }).power, null);
        var var672: Int = 0;
        while (true) {
            var length2: Int = (switch (attackTags) { case __ClosureCtx_15135.Ctx(__param, _, _): __param; }).length;
            if (var672 >= length2) {
                break;
            }
            var tag: Int = (switch (attackTags) { case __ClosureCtx_15135.Ctx(__param, _, _): __param; })[var672];
            var672++;
            a.addTag(tag);
        }
        tool.atk.AttackUtils.hit(a, inf);
        if (a.hitResult != HitResult.Miss) {
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, __param, _): __param; }).props;
            if (props2.bump != null) {
                var propsBump: Float;
                propsBump = cast((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, __param, _): __param; }).props.bump, Float);
                if (propsBump > 0.0) {
                    var var687: Int;
                    if (inf == null) {
                        var687 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).dir;
                    } else {
                        var var693: Float;
                        var693 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cx + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).xr;
                        var687 = ((inf.cx + inf.xr) * 24.0 < var693 * 24.0 ? -1 : 1);
                    }
                    var propsBump2: Float;
                    propsBump2 = cast((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, __param, _): __param; }).props.bump, Float);
                    var var707: Float;
                    var707 = var687 * propsBump2;
                    var var713: Float;
                    var713 = -0.1 * cast((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, __param, _): __param; }).props.bump, Float);
                    inf.bump(var707, var713, null);
                }
            }
        }
        if (a.isSuccess()) {
            var attackDealtMemory2: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; } = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
            attackDealtMemory2.hit++;
            if (a.hitResult == HitResult.Partial) {
                var attackDealtMemory3: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                attackDealtMemory3 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
                attackDealtMemory3.parried++;
            }
        } else {
            if (a.hitResult == HitResult.Miss) {
                var attackDealtMemory4: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                attackDealtMemory4 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
                attackDealtMemory4.dodged++;
                if (inf.affects[3].length > 0) {
                    var infDx: Float;
                    infDx = inf.dx;
                    var var740: Int;
                    var740 = (infDx > 0.0 ? 1 : (infDx < 0.0 ? -1 : 0));
                    var var743: Int;
                    if ((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }) == null) {
                        var743 = inf.dir;
                    } else {
                        var var747: Float;
                        var747 = inf.cx + inf.xr;
                        var743 = (((switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cx + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).xr) * 24.0 < var747 * 24.0 ? -1 : 1);
                    }
                    var var794: Bool;
                    if (var740 == var743) {
                        var var759: Float;
                        if (inf == null) {
                            var759 = 99999.0;
                        } else {
                            var var761: Float;
                            if (inf == null) {
                                var761 = 99999.0;
                            } else {
                                var var772: Float;
                                var772 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cx + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).xr - (inf.cx + inf.xr);
                                var var788: Float;
                                var788 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cy + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).hei - (inf.cy + inf.yr - 0.020833333333333332 * inf.hei);
                                var761 = var772 * var772 + var788 * var788;
                            }
                            var759 = Math.sqrt(var761);
                        }
                        var794 = var759 <= 3.0;
                    } else {
                        var794 = false;
                    }
                    if (var794) {
                        var attackDealtMemory5: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                        attackDealtMemory5 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
                        attackDealtMemory5.rolledAcross++;
                    } else {
                        var var800: Float;
                        if (inf == null) {
                            var800 = 99999.0;
                        } else {
                            var var802: Float;
                            if (inf == null) {
                                var802 = 99999.0;
                            } else {
                                var var814: Float;
                                var814 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cx + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).xr - (inf.cx + inf.xr);
                                var var832: Float;
                                var832 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).cy + (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).hei - (inf.cy + inf.yr - 0.020833333333333332 * inf.hei);
                                var802 = var814 * var814 + var832 * var832;
                            }
                            var800 = Math.sqrt(var802);
                        }
                        if (var800 + inf.dx > 3.0) {
                            var attackDealtMemory6: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                            attackDealtMemory6 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
                            attackDealtMemory6.gotAway++;
                        }
                    }
                }
            } else {
                if (a.hitResult == HitResult.Block) {
                    var attackDealtMemory7: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
                    attackDealtMemory7 = (switch (attackTags) { case __ClosureCtx_15135.Ctx(_, _, __param): __param; }).attackDealtMemory;
                    attackDealtMemory7.parried++;
                }
            }
        }
    }

    public static function __anon_29929(hoverRatio: __ClosureCtx_15065): Void {
        var life2: Int = (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).life;
        var var6: Tweenie;
        var var7: (Void -> Dynamic);
        var var8: (Void -> Float);
        var var9: ((Dynamic) -> Void);
        var var10: ((Float) -> Void);
        if (life2 > 0) {
            if ((switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).destroyed) {
                var6 = (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).tw;
                var7 = () -> (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(__param, _): __param; })[0];
                if (var7 == null) {
                    var8 = null;
                } else {
                    var8 = (__anon_6276).bind(var7);
                }
                var9 = function(this_: Dynamic) {
        var life2: Array<Float> = (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(__param, _): __param; });
        life2[0] = cast(this_, Float);
    };
                var10 = var9;
                var6.terminate_(var8, var10, false);
            } else {
                (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).colorize(1118481, (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(__param, _): __param; })[0] * 0.5);
                (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).dy = 0.3 * ((switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).middlePoint.cy - 4.5 - (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).cy) / 24.0;
            }
        } else {
            var6 = (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(_, __param): __param; }).tw;
            var7 = () -> (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(__param, _): __param; })[0];
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var9 = function(this_: Dynamic) {
        var life2: Array<Float> = (switch (hoverRatio) { case __ClosureCtx_15065.Ctx(__param, _): __param; });
        life2[0] = cast(this_, Float);
    };
            var10 = var9;
            var6.terminate_(var8, var10, false);
        }
    }

    public static function __anon_29942(bossCell: __ClosureCtx_15164, this_: (Void -> Void)): Void {
        var var15: String;
        if (!(switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; })._level.game.hero.inventory.hasAspect() && (switch (bossCell) { case __ClosureCtx_15164.Ctx(__param, _): __param; }) != null) {
            var gameCurLevel: pr.Level = (switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; })._level.game.curLevel;
            var cx2: Int = (switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; }).cx;
            var cy2: Int = (switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; }).cy;
            var kind2: tool.InventItemKind = (switch (bossCell) { case __ClosureCtx_15164.Ctx(__param, _): __param; }).kind;
            switch (kind2) {
                case Weapon(enumParam52):
                    var15 = enumParam52;
                case Active(enumParam53):
                    var15 = enumParam53;
                case Talisman(enumParam54):
                    var15 = enumParam54;
                case BagItem(enumParam55):
                    var15 = enumParam55;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam56):
                    var15 = enumParam56;
                case PreciousLoot(enumParam57):
                    var15 = enumParam57;
                case Meta(enumParam58):
                    var15 = enumParam58;
                case Perk(enumParam59):
                    var15 = enumParam59;
                case Skin(enumParam60):
                    var15 = enumParam60;
                case Head(enumParam61):
                    var15 = enumParam61;
                case Aspect(enumParam62):
                    var15 = enumParam62;
                case BossRushStatueUnlock(enumParam63):
                    var15 = enumParam63;
            }
            var bossCellEntity: en.loot.BossCell = new en.loot.BossCell(gameCurLevel, cx2, cy2, var15);
            bossCellEntity.init();
            bossCellEntity.hasGravity = false;
            (switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; })._level.viewport.track((switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; })._level.game.hero, null);
            (switch (bossCell) { case __ClosureCtx_15164.Ctx(_, __param): __param; })._level.game.hero.pickItem(bossCellEntity, (switch (bossCell) { case __ClosureCtx_15164.Ctx(__param, _): __param; }), (_arg) -> this_());
        } else {
            this_();
        }
    }

    public static function __anon_29944(pickBossCellThenDo: __ClosureCtx_15166): Void {
        var var2: (((Void -> Void)) -> Void) = (switch (pickBossCellThenDo) { case __ClosureCtx_15166.Ctx(__param, _): __param; });
        var var3: (Void -> EndQueenPreSmash) = () -> new EndQueenPreSmash((switch (pickBossCellThenDo) { case __ClosureCtx_15166.Ctx(_, __param): __param; }));
        var var4: (Void -> Void);
        var4 = var3;
        var2(var4);
    }
}
