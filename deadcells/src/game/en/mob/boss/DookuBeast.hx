// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.dlcp.KillDookuBeastCinem;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.DookuArena;
import ui.Pointer;
import libs.Delayer;
import libs.Process;
import libs.Rand;
import libs.RandDeck;
import libs.RandList;
import libs.StdUtils.ArrayStd;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.Foggy;
import steam.Api;

enum __ClosureCtx_14684 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: Array<Dynamic>, arg2: en.mob.boss.DookuBeast);
}

enum __ClosureCtx_14692 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14695 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: Array<Dynamic>);
}

enum __ClosureCtx_14697 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14701 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_14704 {
    Ctx(arg0: ((Float, Float, Float, Int, ?Null<Bool>) -> Void), arg1: Float, arg2: Float, arg3: Float, arg4: Int);
}

enum __ClosureCtx_14708 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: OldSkill);
}

enum __ClosureCtx_14712 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: Int, arg2: HSprite);
}

enum __ClosureCtx_14716 {
    Ctx(arg0: en.mob.boss.DookuBeast, arg1: Foggy);
}

enum __ClosureCtx_14718 {
    Ctx(arg0: ((Int, Int, Int, Int, Int, Float, Array<Int>, Int, Float, Dynamic, Float, Float, (Void -> Void)) -> Void), arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: Float, arg7: Array<Int>, arg8: Int, arg9: Float, arg10: Dynamic, arg11: Float, arg12: Float, arg13: (Void -> Void));
}

class DookuBeast extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.DookuBeast);
    public static var __eclids: Array<Int> = [34100, 44161, 32068, 38538];

    public var manager: en.DookuManager;
    public var rseed: Rand;
    public var combatRoom: Room;
    public var baseFlySpot: RandDeck;
    public var maxBattleZoneY: Int;
    public var laserInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var onHeroLaserInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var laserTl: RandDeck;
    public var headlaserTargetX: Float;
    public var headlaserTargetY: Float;
    public var overrideHeadlaserTargetX: Float;
    public var overrideHeadlaserTargetY: Float;
    public var laserS: Float;
    public var actualTl: Array<{ var pf: Int; var pos: Int; }>;
    public var targetIndex: Int;
    public var queueCount: Int;
    public var targetHLPf: en.inter.DookuBreakableFloor;
    public var targetStpPf: en.inter.DookuBreakableFloor;
    public var wallPos: Array<tool.CPoint>;
    public var onWall: Bool;
    public var pickedWallIdx: Int;
    public var basePos: tool.CPoint;
    public var mobSpawnInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var aerialSpawnPos: Array<tool.CPoint>;
    public var fireBallInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var onLastAnimEnd: (Void -> Void);
    public var fireCount: Int;
    public var kindleInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var anchorPoint: Parallax;
    public var isGoingBg: Bool;
    public var isOnBg: Bool;
    public var magmaBall: en.mob.boss.dooku.DookuMagmaBall;
    public var cameraYFocusMagmaBall: Float;
    public var skyBallYSpawnPos: Float;
    public var phaseAttackInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var phaseAttackEndInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var phasefloatingPlatforms: Array<en.inter.DookuBreakableFloor>;
    public var flashBangMask: { var proc: Process; var spr: HSprite; };
    public var alertGradients: Array<HSprite>;
    public var alertSmokes: Array<HSprite>;
    public var batPickedDir: Int;
    public var batVolleySpawnOrder: Array<Int>;
    public var grabInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var targetGrabPf: en.inter.DookuBreakableFloor;
    public var grabS: Float;
    public var dookuFist: HSprite;
    public var currentBossCells: Int;
    public var hardModeBaseMult: Float;
    public var curAction: en.mob.boss.DookuBeastAction;
    public var nextAnticipatedAttack: en.mob.boss.DookuBeastAction;
    public var forcedNextAttack: en.mob.boss.DookuBeastAction;
    public var phase1Action: RandDeck;
    public var phase2Action: RandDeck;
    public var lastAction: en.mob.boss.DookuBeastAction;
    public var sprite: en.mob.boss.DookuBeastSpr;
    public var floatingPlatforms: Array<en.inter.DookuBreakableFloor>;
    public var stompFxWarningTop: HParticle;
    public var stompFxWarningMid: HParticle;
    public var head: en.mob.boss.dooku.DookuHead;
    public var dookuHeadOffset: Float;
    public var dookuHandOffset: Float;
    public var lvlDisp: DookuArena;
    public var sbDookuFx: HSpriteBatch;
    public var sbDookuFxAdd: HSpriteBatch;
    public var bossRushModifiers: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
    public var firePillarCount: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.firePillarCount = 0;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.grabS = 0.0;
        this.isOnBg = false;
        this.isGoingBg = false;
        this.aerialSpawnPos = ([] : Array<tool.CPoint>);
        this.onWall = false;
        this.wallPos = ([] : Array<tool.CPoint>);
        this.laserS = 0.0;
        super(lvl, x, y, "DookuBeast", dmgTier, lifeTier);
        this.hei = 312.0;
        this.radius = 84.0;
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        this.offsetCamY = -72;
        this.isAlwaysUpdated = true;
        this.allowHitOverlapAnims = false;
        this.useRectHitbox = true;
        this.disableDeathSplatter = true;
        this.disableSplatter = true;
        this.hasRepelling = false;
        this.bossRushModifiers = { enabled: false, lowBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), highBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), vertBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), laserDurationMul: cast 1, laserSpeedMul: cast 1, bigLaserPlatformDestroyDelay: 0.5, bigLaserPlatformMoveMul: cast 1, wallRocksCountMul: cast 1, batVolleyWaveDelay: cast 1, batVolleyCountMul: cast 1, batVolleyHeightMul: cast 1, batVolleyDelayMul: cast 1, grabHeal: false, spawnMobMul: cast 1, phaseAttackFireballMul: cast 1, fireballDelayMul: cast 1, firepillarCountMul: cast 1 };
        this.initLoots();
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.DookuBeast {
        var e: en.mob.boss.DookuBeast = new en.mob.boss.DookuBeast(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_wallDir(): Int {
        return (this.pickedWallIdx * 2 - 1) * -1;
    }

    public function get_otherWallIdx(): Int {
        return (this.pickedWallIdx == 0 ? 1 : 0);
    }

    public function get_hardMode(): Bool {
        return this.currentBossCells == 5;
    }

    public function get_diffReduc(): Float {
        if (this.get_hardMode()) {
            return 1.0 / this.hardModeBaseMult;
        }
        return 1.0;
    }

    public function get_diffMult(): Float {
        if (this.get_hardMode()) {
            return this.hardModeBaseMult;
        }
        return 1.0;
    }

    public override function moveBlocked(): Bool {
        return super.moveBlocked() || this.cd.fastCheck.exists(1635778560) || this.isLasering() || this.onWall || super.getChargingOldSkill() != null;
    }

    public override function init(): Void {
        if (this.manager == null) {
            this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 23126) : Array<en.DookuManager>)[0];
        }
        this.rseed = new Rand(this._level.map.seed);
        this.currentBossCells = this._level.game.user.br_numActivated();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.hardModeBaseMult = cast(this._infos.props.range, Float);
        for (r in this._level.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "CustomSpot" && m.customId == "dookuBeastSpawn") {
                    this.combatRoom = r;
                }
            }
        }
        super.init();
        if (!this.manager.noDamage) {
            super.removeFlawlessLoots();
        }
        this.lvlDisp = (cast this._level.game.hero._level.lDisp : DookuArena);
        this.dookuHeadOffset = Std.int(cast 0);
        this.dookuHandOffset = Std.int(cast 72);
        this.floatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
        for (pf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)) {
            this.floatingPlatforms.push(pf);
        }
        this.skyBallYSpawnPos = (this.floatingPlatforms[1].get_floorY() - 30) * 24;
        this.maxBattleZoneY = (this.combatRoom.y + this.combatRoom.hei) * 24;
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.65, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.35, cond: null });
        if (this.phase1Action == null) {
            this.phase1Action = new RandDeck(this.rseed.random);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.HeadLaser);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.WallRocks);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.FireBall);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.KindleFire);
            this.phase1Action.shuffle();
        }
        if (this.phase2Action == null) {
            this.phase2Action = new RandDeck(this.rseed.random);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.BatVolley);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.HeadLaser);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.WallRocks);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.SpawnMobs);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.ScreenFlight);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.FireBall);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.KindleFire);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.Grab);
            this.phase2Action.shuffle();
        }
        for (m in this.combatRoom.markers) {
            if (m.kind == "CustomSpot" && m.customId == "WallGrab") {
                this.wallPos.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
            if (m.kind == "CustomSpot" && m.customId == "aerialSpawnMob") {
                this.aerialSpawnPos.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
        }
        if (this.laserTl == null) {
            this.laserTl = new RandDeck(this.rseed.random);
            this.laserTl.push([{ pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }]);
            this.laserTl.push([{ pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }]);
            this.laserTl.shuffle();
        }
        if (this._level.game.hero != null && this._level.game.hero.cd != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._setF(182452224, 99999.0 * this._level.game.hero.cd.baseFps, false);
        }
        this.cameraYFocusMagmaBall = (this.floatingPlatforms[1].get_floorY() - 15) * 24;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DOOKU_BEAST;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_DOOKU_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public function initLoots(): Void {
        if (!this._level.game.get_isInSubMode()) {
            var blueprintAddedCount: Int = 0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            for (blueprint in this._infos.blueprints) {
                var dlc2: String = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc2 != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
                    if (tool.DLC.installMaskCacheDirty) {
                        var mask: Int = 0;
                        var bit: Int = 1;
                        for (id in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(id))) {
                                mask = mask | bit;
                            }
                            bit = bit << 1;
                        }
                        tool.DLC.installMask = mask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !(this._level == null ? null : this._level.game.user).itemMeta.hasRevealedItem(blueprint.item) && (this._level == null ? null : this._level.game.user).br_getDifficulty() >= blueprint.minDifficulty) {
                    if ((cast blueprint : Data.Mob_blueprints).rarity.id == "OverrideLimit") {
                        this.pushBlueprintInList(blueprint.item);
                    } else if (blueprintAddedCount == 0) {
                        this.pushBlueprintInList(blueprint.item);
                        blueprintAddedCount++;
                    }
                }
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            for (metaItem in (cast this._infos.metaItems : Array<{ var item: String; var minDifficulty: Int; }>)) {
                if (!this._level.game.hero.inventory.hasAspect() && !(this._level == null ? null : this._level.game.user).itemMeta.hasPermanentItem(metaItem.item) && (this._level == null ? null : this._level.game.user).br_getDifficulty() >= metaItem.minDifficulty) {
                    var item: tool.InventItem = tool.InventItem.fromItem(metaItem.item, null);
                    this.loots.push(LootType.InvItem(item));
                }
            }
        }
        if (this._level.game.isBossRush()) {
            var i: Int = 0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var cellLoot: Null<Int> = this._infos.props.cellLoot;
            while (i < cast(cellLoot, Int)) {
                i++;
                super.addToLoot(LootType.GenericCell);
            }
        }
    }

    public function pushBlueprintInList(blueprintKind: String): Void {
        super.addToLoot(LootType.Blueprint(blueprintKind), Cdb.itemHasTag(Data.item.byId.get(blueprintKind), "FlawlessBlueprint"));
    }

    public override function onBossLevelUp(): Void {
        if (this.bossLevel == 2) {
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
            this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
            this.resetAndWait(0.5);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.sprite = new en.mob.boss.DookuBeastSpr(this, 0.0, 0.0);
        var dookuHead: en.mob.boss.dooku.DookuHead = new en.mob.boss.dooku.DookuHead(this._level, Std.int(this.get_headX() / 24.0), Std.int(this.get_headY() / 24.0), this);
        dookuHead.init();
        this.head = dookuHead;
        this.spr.color.w = 0.0;
        this.sprite.anim.blendMode = h2d.BlendMode.None;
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
        this.flashBangMask = this._level.fx.createMask(10092544, null);
        this.flashBangMask.spr.alpha = 0.0;
        if (this.get_hardMode()) {
            this.sprite.baseColor = 3612538;
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.sprite.glowShader.getGlowData(0);
            glowData.animationSpeed = 0.4;
            super.setGlowData(0, glowData, null);
            this.sprite.glowPower = 2.0;
            this.sprite.resetGlowToBaseColor();
        }
        this.alertGradients = ([] : Array<HSprite>);
        this.alertSmokes = ([] : Array<HSprite>);
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return [this.sprite.anim, this.head.spr];
    }

    public override function postDeserialize(): Void {
        super.postDeserialize();
        var var2: Int = Type.enumIndex(this.curAction);
        var var5: Float;
        switch (var2) {
            case 0:
                if (this.isOnBg || this.isGoingBg) {
                    super.setPosPixel(this._level.viewport.x, this._level.viewport.y);
                    this.head.visible = false;
                    this.lvlDisp.dissolveAllFallingObj();
                    var sprite2: en.mob.boss.DookuBeastSpr;
                    sprite2 = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        var animState: spine.AnimationState;
                        animState = sprite2.anim.state;
                        var findAnimation2: spine.Animation;
                        findAnimation2 = animState.data.skeletonData.findAnimation("atkInterphase");
                        if (findAnimation2 == null) {
                            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkInterphase");
                        }
                        if (findAnimation2 == null) {
                            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                        }
                        var var83: Bool;
                        var83 = true;
                        var var29: spine.AnimationState.TrackEntry;
                        if (animState.tracks.length > 0) {
                            var29 = animState.tracks[0];
                        } else {
                            var tracks2: Array<spine.AnimationState.TrackEntry>;
                            tracks2 = cast animState.tracks;
                            var length2: Int;
                            length2 = tracks2.length;
                            if (length2 > 1) {
                                tracks2.splice(1, 1 - length2);
                            } else {
                                if (length2 < 1) {
                                    tracks2[1 - 1] = null;
                                }
                            }
                            var29 = null;
                        }
                        if (var29 != null) {
                            if (var29.nextTrackLast == -1.0) {
                                animState.tracks[0] = var29.mixingFrom;
                                var queue2: spine.AnimationState.EventQueue;
                                queue2 = animState.queue;
                                queue2.objects.push(1);
                                queue2.objects.push(var29);
                                var queue3: spine.AnimationState.EventQueue;
                                queue3 = animState.queue;
                                queue3.objects.push(2);
                                queue3.objects.push(var29);
                                queue3.AnimationState_this.animationsChanged = true;
                                var var112: spine.AnimationState.TrackEntry;
                                var112 = var29.next;
                                while (var112 != null) {
                                    var queue4: spine.AnimationState.EventQueue;
                                    queue4 = animState.queue;
                                    queue4.objects.push(3);
                                    var objects3: Array<Dynamic>;
                                    objects3 = queue4.objects;
                                    queue4.objects.push(var112);
                                    var112 = var112.next;
                                }
                                var29.next = null;
                                var29 = var29.mixingFrom;
                                var83 = false;
                            } else {
                                var var122: spine.AnimationState.TrackEntry;
                                var122 = var29.next;
                                while (var122 != null) {
                                    var queue5: spine.AnimationState.EventQueue;
                                    queue5 = animState.queue;
                                    queue5.objects.push(3);
                                    var objects4: Array<Dynamic>;
                                    objects4 = queue5.objects;
                                    queue5.objects.push(var122);
                                    var122 = var122.next;
                                }
                                var29.next = null;
                            }
                        }
                        var obtain2: spine.AnimationState.TrackEntry;
                        obtain2 = animState.trackEntryPool.obtain();
                        obtain2.trackIndex = 0;
                        obtain2.animation = findAnimation2;
                        obtain2.loop = false;
                        obtain2.eventThreshold = 0.0;
                        obtain2.attachmentThreshold = 0.0;
                        obtain2.drawOrderThreshold = 0.0;
                        obtain2.animationStart = 0.0;
                        obtain2.animationEnd = findAnimation2.getDuration();
                        obtain2.animationLast = -1.0;
                        obtain2.nextAnimationLast = -1.0;
                        obtain2.delay = 0.0;
                        obtain2.trackTime = 0.0;
                        obtain2.trackLast = -1.0;
                        obtain2.nextTrackLast = -1.0;
                        obtain2.trackEnd = 999999999.0;
                        obtain2.timeScale = 1.0;
                        obtain2.alpha = 1.0;
                        obtain2.interruptAlpha = 1.0;
                        var5 = 0.0;
                        obtain2.mixTime = 0.0;
                        if (var29 == null) {
                            var5 = 0.0;
                        } else {
                            var data2: spine.AnimationStateData;
                            data2 = animState.data;
                            var animation2: spine.Animation;
                            animation2 = var29.animation;
                            if (animation2 == null) {
                                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                            }
                            if (findAnimation2 == null) {
                                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                            }
                            data2.tempAnimationStateDataKey.a1 = animation2;
                            data2.tempAnimationStateDataKey.a2 = findAnimation2;
                            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                            tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                            var defaultMix2: Float;
                            defaultMix2 = data2.defaultMix;
                            var get3: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
                            get3 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                            var var45: Float;
                            var45 = defaultMix2;
                            if (get3 != null) {
                                var length3: Int;
                                length3 = get3.length;
                                for (var151 in 0...length3) {
                                    var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                                    var46 = get3[var151];
                                    var key2: Dynamic;
                                    key2 = var46.key;
                                    if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                                        var value2: Dynamic;
                                        value2 = var46.value;
                                        var45 = cast(var46.value, Float);
                                        break;
                                    }
                                }
                            }
                            var5 = var45;
                        }
                        obtain2.mixDuration = var5;
                        var var48: spine.AnimationState.TrackEntry;
                        if (animState.tracks.length > 0) {
                            var48 = animState.tracks[0];
                        } else {
                            var tracks3: Array<spine.AnimationState.TrackEntry>;
                            tracks3 = cast animState.tracks;
                            var length4: Int;
                            length4 = tracks3.length;
                            if (length4 > 1) {
                                tracks3.splice(1, 1 - length4);
                            } else {
                                if (length4 < 1) {
                                    tracks3[1 - 1] = null;
                                }
                            }
                            var48 = null;
                        }
                        animState.tracks[0] = obtain2;
                        if (var48 != null) {
                            if (var83) {
                                var queue6: spine.AnimationState.EventQueue;
                                queue6 = animState.queue;
                                queue6.objects.push(1);
                                queue6.objects.push(var48);
                            }
                            obtain2.mixingFrom = var48;
                            obtain2.mixTime = 0.0;
                            if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
                            }
                            var timelinesRotation2: Array<Float>;
                            timelinesRotation2 = var48.timelinesRotation;
                            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
                        }
                        var queue7: spine.AnimationState.EventQueue;
                        queue7 = animState.queue;
                        queue7.objects.push(0);
                        queue7.objects.push(obtain2);
                        queue7.AnimationState_this.animationsChanged = true;
                        var queue8: spine.AnimationState.EventQueue;
                        queue8 = animState.queue;
                        if (!queue8.drainDisabled) {
                            queue8.drainDisabled = true;
                            var objects5: Array<Dynamic>;
                            objects5 = queue8.objects;
                            var listeners2: Array<spine.AnimationStateListener>;
                            listeners2 = cast queue8.AnimationState_this.listeners;
                            var var218: Int;
                            var218 = 0;
                            while (true) {
                                if (var218 >= objects5.length) {
                                    break;
                                }
                                var dyn: Dynamic;
                                dyn = objects5[var218];
                                var var221: Int;
                                var221 = cast(dyn, Int);
                                var dyn2: Dynamic;
                                dyn2 = objects5[var218 + 1];
                                var var225: spine.AnimationState.TrackEntry;
                                var225 = dyn2;
                                if (true) {
                                    var var229: Int;
                                    var var237: Int;
                                    var var246: Int;
                                    var var254: Int;
                                    var var259: spine.AnimationState;
                                    var var264: Int;
                                    var var270: spine.AnimationState;
                                    var var275: Int;
                                    var var282: Int;
                                    var dyn3: Dynamic;
                                    var var57: spine.Event;
                                    var var288: Int;
                                    switch (var221) {
                                        case 0:
                                            if (var225.listener != null) {
                                                var225.listener.start(var225);
                                            }
                                            var229 = 0;
                                            while (true) {
                                                if (var229 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var229].start(var225);
                                                var229++;
                                            }
                                        case 1:
                                            if (var225.listener != null) {
                                                var225.listener.interrupt(var225);
                                            }
                                            var237 = 0;
                                            while (true) {
                                                if (var237 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var237].interrupt(var225);
                                                var237++;
                                            }
                                        case 2:
                                            if (var225.listener != null) {
                                                var225.listener.end(var225);
                                            }
                                            var246 = 0;
                                            while (true) {
                                                if (var246 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var246].end(var225);
                                                var246++;
                                            }
                                            if (var225.listener != null) {
                                                var225.listener.dispose(var225);
                                            }
                                            var254 = 0;
                                            while (true) {
                                                if (var254 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var254].dispose(var225);
                                                var254++;
                                            }
                                            var259 = queue8.AnimationState_this;
                                            queue8.AnimationState_this.trackEntryPool.free(var225);
                                        case 3:
                                            if (var225.listener != null) {
                                                var225.listener.dispose(var225);
                                            }
                                            var264 = 0;
                                            while (true) {
                                                if (var264 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var264].dispose(var225);
                                                var264++;
                                            }
                                            var270 = queue8.AnimationState_this;
                                            queue8.AnimationState_this.trackEntryPool.free(var225);
                                        case 4:
                                            if (var225.listener != null) {
                                                var225.listener.complete(var225);
                                            }
                                            var275 = 0;
                                            while (true) {
                                                if (var275 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var275].complete(var225);
                                                var275++;
                                            }
                                        case 5:
                                            var282 = var218;
                                            var218++;
                                            dyn3 = objects5[var282 + 2];
                                            var57 = dyn3;
                                            if (var225.listener != null) {
                                                var225.listener.event(var225, var57);
                                            }
                                            var288 = 0;
                                            while (true) {
                                                if (var288 >= listeners2.length) {
                                                    break;
                                                }
                                                listeners2[var288].event(var225, var57);
                                                var288++;
                                            }
                                    }
                                }
                                var218 += 2;
                            }
                            var objects2: Array<Dynamic>;
                            objects2 = queue8.objects;
                            objects2.splice(0, objects2.length);
                            queue8.drainDisabled = false;
                        }
                    }
                    super.cancelVelocities();
                    this.frict = 0.3;
                    super.disableAllPhysics(true);
                    this.isOnBg = true;
                    this.isGoingBg = false;
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
                    this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                    this.resetAction();
                }
            case 1:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.HeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 2:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.OnHeroHeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 3:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.TargetedHeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 4, 5, 7, 8, 9, 14, 16:
                this.forcedNextAttack = this.curAction;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
            case 6:
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(180355072);
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(1635778560);
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
            case 10:
                if (this.magmaBall == null) {
                    var sprite3: en.mob.boss.DookuBeastSpr;
                    sprite3 = this.sprite;
                    if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                        var animState2: spine.AnimationState;
                        animState2 = sprite3.anim.state;
                        var findAnimation3: spine.Animation;
                        findAnimation3 = animState2.data.skeletonData.findAnimation("atkInterphase");
                        if (findAnimation3 == null) {
                            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkInterphase");
                        }
                        if (findAnimation3 == null) {
                            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                        }
                        var var356: Bool;
                        var356 = true;
                        var var363: spine.AnimationState.TrackEntry;
                        if (animState2.tracks.length > 0) {
                            var363 = animState2.tracks[0];
                        } else {
                            var tracks4: Array<spine.AnimationState.TrackEntry>;
                            tracks4 = cast animState2.tracks;
                            var length5: Int;
                            length5 = tracks4.length;
                            if (length5 > 1) {
                                tracks4.splice(1, 1 - length5);
                            } else {
                                if (length5 < 1) {
                                    tracks4[1 - 1] = null;
                                }
                            }
                            var363 = null;
                        }
                        if (var363 != null) {
                            if (var363.nextTrackLast == -1.0) {
                                animState2.tracks[0] = var363.mixingFrom;
                                var queue9: spine.AnimationState.EventQueue;
                                queue9 = animState2.queue;
                                queue9.objects.push(1);
                                queue9.objects.push(var363);
                                var queue10: spine.AnimationState.EventQueue;
                                queue10 = animState2.queue;
                                queue10.objects.push(2);
                                queue10.objects.push(var363);
                                queue10.AnimationState_this.animationsChanged = true;
                                var var398: spine.AnimationState.TrackEntry;
                                var398 = var363.next;
                                while (var398 != null) {
                                    var queue11: spine.AnimationState.EventQueue;
                                    queue11 = animState2.queue;
                                    queue11.objects.push(3);
                                    var objects6: Array<Dynamic>;
                                    objects6 = queue11.objects;
                                    queue11.objects.push(var398);
                                    var398 = var398.next;
                                }
                                var363.next = null;
                                var363 = var363.mixingFrom;
                                var356 = false;
                            } else {
                                var var410: spine.AnimationState.TrackEntry;
                                var410 = var363.next;
                                while (var410 != null) {
                                    var queue12: spine.AnimationState.EventQueue;
                                    queue12 = animState2.queue;
                                    queue12.objects.push(3);
                                    var objects7: Array<Dynamic>;
                                    objects7 = queue12.objects;
                                    queue12.objects.push(var410);
                                    var410 = var410.next;
                                }
                                var363.next = null;
                            }
                        }
                        var obtain3: spine.AnimationState.TrackEntry;
                        obtain3 = animState2.trackEntryPool.obtain();
                        obtain3.trackIndex = 0;
                        obtain3.animation = findAnimation3;
                        obtain3.loop = false;
                        obtain3.eventThreshold = 0.0;
                        obtain3.attachmentThreshold = 0.0;
                        obtain3.drawOrderThreshold = 0.0;
                        obtain3.animationStart = 0.0;
                        obtain3.animationEnd = findAnimation3.getDuration();
                        obtain3.animationLast = -1.0;
                        obtain3.nextAnimationLast = -1.0;
                        obtain3.delay = 0.0;
                        obtain3.trackTime = 0.0;
                        obtain3.trackLast = -1.0;
                        obtain3.nextTrackLast = -1.0;
                        obtain3.trackEnd = 999999999.0;
                        obtain3.timeScale = 1.0;
                        obtain3.alpha = 1.0;
                        obtain3.interruptAlpha = 1.0;
                        var5 = 0.0;
                        obtain3.mixTime = 0.0;
                        if (var363 == null) {
                            var5 = 0.0;
                        } else {
                            var data3: spine.AnimationStateData;
                            data3 = animState2.data;
                            var animation3: spine.Animation;
                            animation3 = var363.animation;
                            if (animation3 == null) {
                                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                            }
                            if (findAnimation3 == null) {
                                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                            }
                            data3.tempAnimationStateDataKey.a1 = animation3;
                            data3.tempAnimationStateDataKey.a2 = findAnimation3;
                            var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
                            tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                            var defaultMix3: Float;
                            defaultMix3 = data3.defaultMix;
                            var get5: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
                            get5 = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                            var var440: Float;
                            var440 = defaultMix3;
                            if (get5 != null) {
                                var length6: Int;
                                length6 = get5.length;
                                for (var443 in 0...length6) {
                                    var var445: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                                    var445 = get5[var443];
                                    var key3: Dynamic;
                                    key3 = var445.key;
                                    if ((var445.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                        var value3: Dynamic;
                                        value3 = var445.value;
                                        var440 = cast(var445.value, Float);
                                        break;
                                    }
                                }
                            }
                            var5 = var440;
                        }
                        obtain3.mixDuration = var5;
                        var var459: spine.AnimationState.TrackEntry;
                        if (animState2.tracks.length > 0) {
                            var459 = animState2.tracks[0];
                        } else {
                            var tracks5: Array<spine.AnimationState.TrackEntry>;
                            tracks5 = cast animState2.tracks;
                            var length7: Int;
                            length7 = tracks5.length;
                            if (length7 > 1) {
                                tracks5.splice(1, 1 - length7);
                            } else {
                                if (length7 < 1) {
                                    tracks5[1 - 1] = null;
                                }
                            }
                            var459 = null;
                        }
                        animState2.tracks[0] = obtain3;
                        if (var459 != null) {
                            if (var356) {
                                var queue13: spine.AnimationState.EventQueue;
                                queue13 = animState2.queue;
                                queue13.objects.push(1);
                                queue13.objects.push(var459);
                            }
                            obtain3.mixingFrom = var459;
                            obtain3.mixTime = 0.0;
                            if (var459.mixingFrom != null && var459.mixDuration > 0.0) {
                                obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var459.mixTime / var459.mixDuration)));
                            }
                            var timelinesRotation3: Array<Float>;
                            timelinesRotation3 = var459.timelinesRotation;
                            (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
                        }
                        var queue14: spine.AnimationState.EventQueue;
                        queue14 = animState2.queue;
                        queue14.objects.push(0);
                        queue14.objects.push(obtain3);
                        queue14.AnimationState_this.animationsChanged = true;
                        var queue15: spine.AnimationState.EventQueue;
                        queue15 = animState2.queue;
                        if (!queue15.drainDisabled) {
                            queue15.drainDisabled = true;
                            var objects8: Array<Dynamic>;
                            objects8 = queue15.objects;
                            var listeners3: Array<spine.AnimationStateListener>;
                            listeners3 = cast queue15.AnimationState_this.listeners;
                            var var519: Int;
                            var519 = 0;
                            while (true) {
                                if (var519 >= objects8.length) {
                                    break;
                                }
                                var dyn4: Dynamic;
                                dyn4 = objects8[var519];
                                var var522: Int;
                                var522 = cast(dyn4, Int);
                                var dyn5: Dynamic;
                                dyn5 = objects8[var519 + 1];
                                var var526: spine.AnimationState.TrackEntry;
                                var526 = dyn5;
                                if (true) {
                                    var var531: Int;
                                    var var540: Int;
                                    var var549: Int;
                                    var var557: Int;
                                    var var563: spine.AnimationState;
                                    var var568: Int;
                                    var var574: spine.AnimationState;
                                    var var579: Int;
                                    var var586: Int;
                                    var dyn6: Dynamic;
                                    var var590: spine.Event;
                                    var var593: Int;
                                    switch (var522) {
                                        case 0:
                                            if (var526.listener != null) {
                                                var526.listener.start(var526);
                                            }
                                            var531 = 0;
                                            while (true) {
                                                if (var531 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var531].start(var526);
                                                var531++;
                                            }
                                        case 1:
                                            if (var526.listener != null) {
                                                var526.listener.interrupt(var526);
                                            }
                                            var540 = 0;
                                            while (true) {
                                                if (var540 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var540].interrupt(var526);
                                                var540++;
                                            }
                                        case 2:
                                            if (var526.listener != null) {
                                                var526.listener.end(var526);
                                            }
                                            var549 = 0;
                                            while (true) {
                                                if (var549 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var549].end(var526);
                                                var549++;
                                            }
                                            if (var526.listener != null) {
                                                var526.listener.dispose(var526);
                                            }
                                            var557 = 0;
                                            while (true) {
                                                if (var557 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var557].dispose(var526);
                                                var557++;
                                            }
                                            var563 = queue15.AnimationState_this;
                                            queue15.AnimationState_this.trackEntryPool.free(var526);
                                        case 3:
                                            if (var526.listener != null) {
                                                var526.listener.dispose(var526);
                                            }
                                            var568 = 0;
                                            while (true) {
                                                if (var568 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var568].dispose(var526);
                                                var568++;
                                            }
                                            var574 = queue15.AnimationState_this;
                                            queue15.AnimationState_this.trackEntryPool.free(var526);
                                        case 4:
                                            if (var526.listener != null) {
                                                var526.listener.complete(var526);
                                            }
                                            var579 = 0;
                                            while (true) {
                                                if (var579 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var579].complete(var526);
                                                var579++;
                                            }
                                        case 5:
                                            var586 = var519;
                                            var519++;
                                            dyn6 = objects8[var586 + 2];
                                            var590 = dyn6;
                                            if (var526.listener != null) {
                                                var526.listener.event(var526, var590);
                                            }
                                            var593 = 0;
                                            while (true) {
                                                if (var593 >= listeners3.length) {
                                                    break;
                                                }
                                                listeners3[var593].event(var526, var590);
                                                var593++;
                                            }
                                    }
                                }
                                var519 += 2;
                            }
                            var objects9: Array<Dynamic>;
                            objects9 = queue15.objects;
                            objects9.splice(0, objects9.length);
                            queue15.drainDisabled = false;
                        }
                    }
                    this.head.visible = false;
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                    this.resetAction();
                } else {
                    this.phasefloatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
                    var var612: Int;
                    var612 = 0;
                    var var617: Array<en.inter.DookuBreakableFloor>;
                    var617 = pr.Level.inlineL41(this._level.entitiesByClass, 24137);
                    while (true) {
                        if (var612 >= var617.length) {
                            break;
                        }
                        var pf: en.inter.DookuBreakableFloor;
                        pf = var617[var612];
                        var612++;
                        if (pf.customId != "platformTemporaryLittle" && pf.customId != "platformTemporaryMedium" && pf.customId != "platformTemporaryBig") {
                            continue;
                        }
                        this.phasefloatingPlatforms.push(pf);
                    }
                }
            case 11:
                this.head.visible = true;
                this.hasEntityTouchChecks = true;
                this.isOnBg = false;
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.resetAndWait(cast 2);
            case 12:
                this.frict = 0.3;
                this.cameraTrackingDisabled = false;
                if (this.nextAnticipatedAttack == en.mob.boss.DookuBeastAction.PhaseAttack) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
                    this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                }
                this.resetAction();
            case 13:
                if (this.cd.fastCheck.exists(1637875712)) {
                    super.cancelVelocities();
                    this.frict = 1.0;
                    this.dx = cast(this.fireBallInf.props.speed, Float) * this.get_wallDir();
                    var sprite4: en.mob.boss.DookuBeastSpr;
                    sprite4 = this.sprite;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        var animState3: spine.AnimationState;
                        animState3 = sprite4.anim.state;
                        var findAnimation4: spine.Animation;
                        findAnimation4 = animState3.data.skeletonData.findAnimation("atkFireball");
                        if (findAnimation4 == null) {
                            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkFireball");
                        }
                        if (findAnimation4 == null) {
                            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                        }
                        var var672: Bool;
                        var672 = true;
                        var var679: spine.AnimationState.TrackEntry;
                        if (animState3.tracks.length > 0) {
                            var679 = animState3.tracks[0];
                        } else {
                            var tracks6: Array<spine.AnimationState.TrackEntry>;
                            tracks6 = cast animState3.tracks;
                            var length8: Int;
                            length8 = tracks6.length;
                            if (length8 > 1) {
                                tracks6.splice(1, 1 - length8);
                            } else {
                                if (length8 < 1) {
                                    tracks6[1 - 1] = null;
                                }
                            }
                            var679 = null;
                        }
                        if (var679 != null) {
                            if (var679.nextTrackLast == -1.0) {
                                animState3.tracks[0] = var679.mixingFrom;
                                var queue16: spine.AnimationState.EventQueue;
                                queue16 = animState3.queue;
                                queue16.objects.push(1);
                                queue16.objects.push(var679);
                                var queue17: spine.AnimationState.EventQueue;
                                queue17 = animState3.queue;
                                queue17.objects.push(2);
                                queue17.objects.push(var679);
                                queue17.AnimationState_this.animationsChanged = true;
                                var var716: spine.AnimationState.TrackEntry;
                                var716 = var679.next;
                                while (var716 != null) {
                                    var queue18: spine.AnimationState.EventQueue;
                                    queue18 = animState3.queue;
                                    queue18.objects.push(3);
                                    var objects10: Array<Dynamic>;
                                    objects10 = queue18.objects;
                                    queue18.objects.push(var716);
                                    var716 = var716.next;
                                }
                                var679.next = null;
                                var679 = var679.mixingFrom;
                                var672 = false;
                            } else {
                                var var728: spine.AnimationState.TrackEntry;
                                var728 = var679.next;
                                while (var728 != null) {
                                    var queue19: spine.AnimationState.EventQueue;
                                    queue19 = animState3.queue;
                                    queue19.objects.push(3);
                                    var objects11: Array<Dynamic>;
                                    objects11 = queue19.objects;
                                    queue19.objects.push(var728);
                                    var728 = var728.next;
                                }
                                var679.next = null;
                            }
                        }
                        var obtain4: spine.AnimationState.TrackEntry;
                        obtain4 = animState3.trackEntryPool.obtain();
                        obtain4.trackIndex = 0;
                        obtain4.animation = findAnimation4;
                        obtain4.loop = true;
                        obtain4.eventThreshold = 0.0;
                        obtain4.attachmentThreshold = 0.0;
                        obtain4.drawOrderThreshold = 0.0;
                        obtain4.animationStart = 0.0;
                        obtain4.animationEnd = findAnimation4.getDuration();
                        obtain4.animationLast = -1.0;
                        obtain4.nextAnimationLast = -1.0;
                        obtain4.delay = 0.0;
                        obtain4.trackTime = 0.0;
                        obtain4.trackLast = -1.0;
                        obtain4.nextTrackLast = -1.0;
                        obtain4.trackEnd = 999999999.0;
                        obtain4.timeScale = 1.0;
                        obtain4.alpha = 1.0;
                        obtain4.interruptAlpha = 1.0;
                        obtain4.mixTime = 0.0;
                        var var760: Float;
                        if (var679 == null) {
                            var760 = 0.0;
                        } else {
                            var data4: spine.AnimationStateData;
                            data4 = animState3.data;
                            var animation4: spine.Animation;
                            animation4 = var679.animation;
                            if (animation4 == null) {
                                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                            }
                            if (findAnimation4 == null) {
                                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                            }
                            data4.tempAnimationStateDataKey.a1 = animation4;
                            data4.tempAnimationStateDataKey.a2 = findAnimation4;
                            var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
                            tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                            var defaultMix4: Float;
                            defaultMix4 = data4.defaultMix;
                            var get6: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
                            get6 = cast data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                            var var775: Float;
                            var775 = defaultMix4;
                            if (get6 != null) {
                                var length9: Int;
                                length9 = get6.length;
                                for (var778 in 0...length9) {
                                    var var780: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                                    var780 = get6[var778];
                                    var key4: Dynamic;
                                    key4 = var780.key;
                                    if ((var780.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                                        var value4: Dynamic;
                                        value4 = var780.value;
                                        var775 = cast(var780.value, Float);
                                        break;
                                    }
                                }
                            }
                            var760 = var775;
                        }
                        obtain4.mixDuration = var760;
                        var var794: spine.AnimationState.TrackEntry;
                        if (animState3.tracks.length > 0) {
                            var794 = animState3.tracks[0];
                        } else {
                            var tracks7: Array<spine.AnimationState.TrackEntry>;
                            tracks7 = cast animState3.tracks;
                            var length10: Int;
                            length10 = tracks7.length;
                            if (length10 > 1) {
                                tracks7.splice(1, 1 - length10);
                            } else {
                                if (length10 < 1) {
                                    tracks7[1 - 1] = null;
                                }
                            }
                            var794 = null;
                        }
                        animState3.tracks[0] = obtain4;
                        if (var794 != null) {
                            if (var672) {
                                var queue20: spine.AnimationState.EventQueue;
                                queue20 = animState3.queue;
                                queue20.objects.push(1);
                                queue20.objects.push(var794);
                            }
                            obtain4.mixingFrom = var794;
                            obtain4.mixTime = 0.0;
                            if (var794.mixingFrom != null && var794.mixDuration > 0.0) {
                                obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var794.mixTime / var794.mixDuration)));
                            }
                            var timelinesRotation4: Array<Float>;
                            timelinesRotation4 = var794.timelinesRotation;
                            (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
                        }
                        var queue21: spine.AnimationState.EventQueue;
                        queue21 = animState3.queue;
                        queue21.objects.push(0);
                        queue21.objects.push(obtain4);
                        queue21.AnimationState_this.animationsChanged = true;
                        var queue22: spine.AnimationState.EventQueue;
                        queue22 = animState3.queue;
                        if (!queue22.drainDisabled) {
                            queue22.drainDisabled = true;
                            var objects12: Array<Dynamic>;
                            objects12 = queue22.objects;
                            var listeners4: Array<spine.AnimationStateListener>;
                            listeners4 = cast queue22.AnimationState_this.listeners;
                            var var853: Int;
                            var853 = 0;
                            while (true) {
                                if (var853 >= objects12.length) {
                                    break;
                                }
                                var dyn7: Dynamic;
                                dyn7 = objects12[var853];
                                var var856: Int;
                                var856 = cast(dyn7, Int);
                                var dyn8: Dynamic;
                                dyn8 = objects12[var853 + 1];
                                var var860: spine.AnimationState.TrackEntry;
                                var860 = dyn8;
                                if (true) {
                                    var var865: Int;
                                    var var874: Int;
                                    var var883: Int;
                                    var var891: Int;
                                    var var897: spine.AnimationState;
                                    var var902: Int;
                                    var var908: spine.AnimationState;
                                    var var913: Int;
                                    var var920: Int;
                                    var dyn9: Dynamic;
                                    var var924: spine.Event;
                                    var var927: Int;
                                    switch (var856) {
                                        case 0:
                                            if (var860.listener != null) {
                                                var860.listener.start(var860);
                                            }
                                            var865 = 0;
                                            while (true) {
                                                if (var865 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var865].start(var860);
                                                var865++;
                                            }
                                        case 1:
                                            if (var860.listener != null) {
                                                var860.listener.interrupt(var860);
                                            }
                                            var874 = 0;
                                            while (true) {
                                                if (var874 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var874].interrupt(var860);
                                                var874++;
                                            }
                                        case 2:
                                            if (var860.listener != null) {
                                                var860.listener.end(var860);
                                            }
                                            var883 = 0;
                                            while (true) {
                                                if (var883 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var883].end(var860);
                                                var883++;
                                            }
                                            if (var860.listener != null) {
                                                var860.listener.dispose(var860);
                                            }
                                            var891 = 0;
                                            while (true) {
                                                if (var891 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var891].dispose(var860);
                                                var891++;
                                            }
                                            var897 = queue22.AnimationState_this;
                                            queue22.AnimationState_this.trackEntryPool.free(var860);
                                        case 3:
                                            if (var860.listener != null) {
                                                var860.listener.dispose(var860);
                                            }
                                            var902 = 0;
                                            while (true) {
                                                if (var902 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var902].dispose(var860);
                                                var902++;
                                            }
                                            var908 = queue22.AnimationState_this;
                                            queue22.AnimationState_this.trackEntryPool.free(var860);
                                        case 4:
                                            if (var860.listener != null) {
                                                var860.listener.complete(var860);
                                            }
                                            var913 = 0;
                                            while (true) {
                                                if (var913 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var913].complete(var860);
                                                var913++;
                                            }
                                        case 5:
                                            var920 = var853;
                                            var853++;
                                            dyn9 = objects12[var920 + 2];
                                            var924 = dyn9;
                                            if (var860.listener != null) {
                                                var860.listener.event(var860, var924);
                                            }
                                            var927 = 0;
                                            while (true) {
                                                if (var927 >= listeners4.length) {
                                                    break;
                                                }
                                                listeners4[var927].event(var860, var924);
                                                var927++;
                                            }
                                    }
                                }
                                var853 += 2;
                            }
                            var objects13: Array<Dynamic>;
                            objects13 = queue22.objects;
                            objects13.splice(0, objects13.length);
                            queue22.drainDisabled = false;
                        }
                    }
                    var head2: en.mob.boss.dooku.DookuHead;
                    head2 = this.head;
                    var var943: String;
                    var943 = (this.dir == 1 ? "dookuHeadRightDownOpen" : "dookuHeadLeftDownOpen");
                    var isOnFireballTravel2: (Void -> Bool);
                    isOnFireballTravel2 = this.isOnFireballTravel;
                    var var948: Null<Float> = (this.dir == 1 ? cast 65 : cast 115);
                    head2.setAndlockSpr(var943, isOnFireballTravel2, var948);
                } else {
                    this.frict = 0.3;
                    this.resetAction();
                }
            case 15:
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.BatVolley;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.resetAction();
        }
        if (this.cd.fastCheck.exists(1635778560)) {
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(180355072);
            var cd5: tool.Cooldown = this.cd;
            cd5._unsetK(1635778560);
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
            this.curAction = en.mob.boss.DookuBeastAction.Idle;
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.disableAllPhysics(true);
        super.get_mvFly().speed = this.baseMoveSpeedMul;
        this.baseFlySpot = new RandDeck(this.rseed.random);
        for (m in this.combatRoom.markers) {
            if (m.kind == "SpawnSpot") {
                this.baseFlySpot.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
        }
        this.pickNewTarget();
        super.get_mvFly().onTargetReached = this.onFlyTargetReached;
    }

    public function onFlyTargetReached(): Void {
        if (!this.cd.fastCheck.exists(1639972864)) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var rseed2: Rand = this.rseed;
            var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var20;
            cd3._setF(1639972864, (((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 + 0.2) * 2.2 * cd2.baseFps, false);
        }
    }

    public function pickNewTarget(): Void {
        var nextSpot: tool.CPoint = this.baseFlySpot.pop();
        while (this.move.getNextPoint() == nextSpot) {
            nextSpot = this.baseFlySpot.pop();
        }
        this.move.goto(nextSpot.cx, nextSpot.cy);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.cancelVelocities();
        Audio.ME.overrideMusicVolume(0.0, 1.0);
        super.setAffectS(5, 99999.0);
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.onWall = false;
        this._level.game.hero.collisionMode = CollisionMode.Normal;
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        this.onLastAnimEnd = null;
        for (m in this.combatRoom.markers) {
            if (m.kind == "CustomSpot" && m.customId == "dookuBeastSpawn") {
                this.move.goto(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy);
            }
        }
        this.sprite.anim.blendMode = h2d.BlendMode.Alpha;
        this.delayer.cancelEverything();
        this.cd.cdList = new Array();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1639972864, 99999.0 * this.cd.baseFps, false);
        super.cleanDOT();
        super.cancelVelocities();
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(10);
        super.removeAllAffects(133);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(192937984);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(195035136);
        var cd5: tool.Cooldown = this.cd;
        cd5._unsetK(197132288);
        var cd6: tool.Cooldown = this.cd;
        cd6._unsetK(1642070016);
        var cd7: tool.Cooldown = this.cd;
        cd7._unsetK(1635778560);
        var cd8: tool.Cooldown = this.cd;
        cd8._unsetK(1637875712);
        this.dx = 0.0;
        this.dy = 0.0;
        this.frict = 0.3;
        this.sprite.resetGlowToBaseColor();
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            sprite2.anim.state.setAnimationByName(0, "death", false);
        }
        this.head.visible = false;
        var cd9: tool.Cooldown = this.cd;
        cd9._setF(1629487104, 99999.0 * this.cd.baseFps, false);
        var cd10: tool.Cooldown = this.cd;
        cd10._setF(180355072, 99999.0 * this.cd.baseFps, false);
        var gc: GameCinematic = new GameCinematic();
        var var80: User = (this._level == null ? null : this._level.game.user);
        var80.story.counters.set("killedDookuBeast", 1);
        if (a != null && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.VampireKiller)) {
            this._level.game.endGameAchievements.push(EAchievement.FEAT_VKILLER_KILL_DOOKU);
        }
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.shakeReversedS(2.0, 2.0, 3.5), 0, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e != this) {
                gc.cm.__add(() -> e.kill(), 0, null);
            }
        }
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_beast_die.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2000, null);
        gc.cm.__add(function(): Void {
        }, 3000, null);
        gc.cm.__add(() -> Audio.ME.stopMusic(null), 0, null);
        gc.cm.__add(() -> this.lvlDisp.stopThunder(), 0, null);
        gc.cm.__add(() -> this.giveAchievements(), 0, null);
        gc.cm.__add(function(): Void { this._level.game.hero.noDamageDuringBossBattle = null; }, 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        var var22: String;
        var var83: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var91: tool.InventItemKind;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        var isTrainingOrBossRush: Bool = this._level.game.isTraining() || this._level.game.isBossRush();
        for (loot in this.loots) {
            switch ((loot : LootType)) {
                case InvItem(item):
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var itemKind: tool.InventItemKind;
                        itemKind = item.kind;
                        switch (itemKind) {
                            case Weapon(enumParam192):
                                var22 = enumParam192;
                            case Active(enumParam193):
                                var22 = enumParam193;
                            case Talisman(enumParam194):
                                var22 = enumParam194;
                            case BagItem(enumParam195):
                                var22 = enumParam195;
                            case __D_Passive:
                                var22 = null;
                            case Consumable(enumParam196):
                                var22 = enumParam196;
                            case PreciousLoot(enumParam197):
                                var22 = enumParam197;
                            case Meta(enumParam198):
                                var22 = enumParam198;
                            case Perk(enumParam199):
                                var22 = enumParam199;
                            case Skin(enumParam200):
                                var22 = enumParam200;
                            case Head(enumParam201):
                                var22 = enumParam201;
                            case Aspect(enumParam202):
                                var22 = enumParam202;
                            case BossRushStatueUnlock(enumParam203):
                                var22 = enumParam203;
                        }
                        item._itemData = dataItem.byId.get(var22);
                    }
                    var83 = (cast item._itemData);
                    if (var83.group == 9) {
                        var22 = "BossRune1";
                        if (var83.id != "BossRune1") {
                            var22 = "BossRune2";
                            if (var83.id != "BossRune2") {
                                var22 = "BossRune3";
                                if (var83.id != "BossRune3") {
                                    var22 = "BossRune4";
                                    if (var83.id != "BossRune4") {
                                        var22 = "BossRune5";
                                        if (var83.id == "BossRune5") {
                                            if (!isTrainingOrBossRush) {
                                                var91 = item.kind;
                                                switch (var91) {
                                                    case Weapon(enumParam204):
                                                        var22 = enumParam204;
                                                    case Active(enumParam205):
                                                        var22 = enumParam205;
                                                    case Talisman(enumParam206):
                                                        var22 = enumParam206;
                                                    case BagItem(enumParam207):
                                                        var22 = enumParam207;
                                                    case __D_Passive:
                                                        var22 = null;
                                                    case Consumable(enumParam208):
                                                        var22 = enumParam208;
                                                    case PreciousLoot(enumParam209):
                                                        var22 = enumParam209;
                                                    case Meta(enumParam210):
                                                        var22 = enumParam210;
                                                    case Perk(enumParam211):
                                                        var22 = enumParam211;
                                                    case Skin(enumParam212):
                                                        var22 = enumParam212;
                                                    case Head(enumParam213):
                                                        var22 = enumParam213;
                                                    case Aspect(enumParam214):
                                                        var22 = enumParam214;
                                                    case BossRushStatueUnlock(enumParam215):
                                                        var22 = enumParam215;
                                                }
                                                Main.ME.user.deathItem = var22;
                                            }
                                            this.loots.remove(loot);
                                            break;
                                        }
                                    } else {
                                        if (!isTrainingOrBossRush) {
                                            var91 = item.kind;
                                            switch (var91) {
                                                case Weapon(enumParam216):
                                                    var22 = enumParam216;
                                                case Active(enumParam217):
                                                    var22 = enumParam217;
                                                case Talisman(enumParam218):
                                                    var22 = enumParam218;
                                                case BagItem(enumParam219):
                                                    var22 = enumParam219;
                                                case __D_Passive:
                                                    var22 = null;
                                                case Consumable(enumParam220):
                                                    var22 = enumParam220;
                                                case PreciousLoot(enumParam221):
                                                    var22 = enumParam221;
                                                case Meta(enumParam222):
                                                    var22 = enumParam222;
                                                case Perk(enumParam223):
                                                    var22 = enumParam223;
                                                case Skin(enumParam224):
                                                    var22 = enumParam224;
                                                case Head(enumParam225):
                                                    var22 = enumParam225;
                                                case Aspect(enumParam226):
                                                    var22 = enumParam226;
                                                case BossRushStatueUnlock(enumParam227):
                                                    var22 = enumParam227;
                                            }
                                            Main.ME.user.deathItem = var22;
                                        }
                                        this.loots.remove(loot);
                                        break;
                                    }
                                } else {
                                    if (!isTrainingOrBossRush) {
                                        var91 = item.kind;
                                        switch (var91) {
                                            case Weapon(enumParam228):
                                                var22 = enumParam228;
                                            case Active(enumParam229):
                                                var22 = enumParam229;
                                            case Talisman(enumParam230):
                                                var22 = enumParam230;
                                            case BagItem(enumParam231):
                                                var22 = enumParam231;
                                            case __D_Passive:
                                                var22 = null;
                                            case Consumable(enumParam232):
                                                var22 = enumParam232;
                                            case PreciousLoot(enumParam233):
                                                var22 = enumParam233;
                                            case Meta(enumParam234):
                                                var22 = enumParam234;
                                            case Perk(enumParam235):
                                                var22 = enumParam235;
                                            case Skin(enumParam236):
                                                var22 = enumParam236;
                                            case Head(enumParam237):
                                                var22 = enumParam237;
                                            case Aspect(enumParam238):
                                                var22 = enumParam238;
                                            case BossRushStatueUnlock(enumParam239):
                                                var22 = enumParam239;
                                        }
                                        Main.ME.user.deathItem = var22;
                                    }
                                    this.loots.remove(loot);
                                    break;
                                }
                            } else {
                                if (!isTrainingOrBossRush) {
                                    var91 = item.kind;
                                    switch (var91) {
                                        case Weapon(enumParam240):
                                            var22 = enumParam240;
                                        case Active(enumParam241):
                                            var22 = enumParam241;
                                        case Talisman(enumParam242):
                                            var22 = enumParam242;
                                        case BagItem(enumParam243):
                                            var22 = enumParam243;
                                        case __D_Passive:
                                            var22 = null;
                                        case Consumable(enumParam244):
                                            var22 = enumParam244;
                                        case PreciousLoot(enumParam245):
                                            var22 = enumParam245;
                                        case Meta(enumParam246):
                                            var22 = enumParam246;
                                        case Perk(enumParam247):
                                            var22 = enumParam247;
                                        case Skin(enumParam248):
                                            var22 = enumParam248;
                                        case Head(enumParam249):
                                            var22 = enumParam249;
                                        case Aspect(enumParam250):
                                            var22 = enumParam250;
                                        case BossRushStatueUnlock(enumParam251):
                                            var22 = enumParam251;
                                    }
                                    Main.ME.user.deathItem = var22;
                                }
                                this.loots.remove(loot);
                                break;
                            }
                        } else {
                            if (!isTrainingOrBossRush) {
                                var91 = item.kind;
                                switch (var91) {
                                    case Weapon(enumParam252):
                                        var22 = enumParam252;
                                    case Active(enumParam253):
                                        var22 = enumParam253;
                                    case Talisman(enumParam254):
                                        var22 = enumParam254;
                                    case BagItem(enumParam255):
                                        var22 = enumParam255;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam256):
                                        var22 = enumParam256;
                                    case PreciousLoot(enumParam257):
                                        var22 = enumParam257;
                                    case Meta(enumParam258):
                                        var22 = enumParam258;
                                    case Perk(enumParam259):
                                        var22 = enumParam259;
                                    case Skin(enumParam260):
                                        var22 = enumParam260;
                                    case Head(enumParam261):
                                        var22 = enumParam261;
                                    case Aspect(enumParam262):
                                        var22 = enumParam262;
                                    case BossRushStatueUnlock(enumParam263):
                                        var22 = enumParam263;
                                }
                                Main.ME.user.deathItem = var22;
                            }
                            this.loots.remove(loot);
                            break;
                        }
                    }
                default:
            }
        }
        super.onDie();
        if (this.head != null) {
            this.head.destroy();
        }
        if (this.magmaBall != null) {
            this.magmaBall.destroy();
        }
        if (this.alertGradients.length > 0) {
            for (ag in this.alertGradients) {
                if (ag != null && ag.parent != null) {
                    ag.parent.removeChild(ag);
                }
            }
        }
        if (this.alertSmokes.length > 0) {
            for (as in this.alertSmokes) {
                if (as != null && as.parent != null) {
                    as.parent.removeChild(as);
                }
            }
        }
        var flashBangMaskSpr: HSprite = this.flashBangMask.spr;
        if (flashBangMaskSpr != null && flashBangMaskSpr.parent != null) {
            flashBangMaskSpr.parent.removeChild(flashBangMaskSpr);
        }
        this.flashBangMask.proc.destroyed = true;
        this._level.game.data.stopGameTime = true;
        super.giveAchievements();
        if (!isTrainingOrBossRush) {
            this._level.game.endGameLoots = this.loots.copy();
            new KillDookuBeastCinem();
        } else {
            var var37: Null<Float> = 0.5;
            var var38: Null<Float> = 0.2;
            if (var38 == null) {
                var38 = 0.1;
            }
            if (var37 == null) {
                var37 = 0.35;
            }
            this._level.fx.customMask(16777215, cast(var37, Float), 0.04, cast(var38, Float), cast(var38, Float) * 1.5, null);
            this._level.fx.heavyMobDeath(this, 9987943);
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            en.BodyPart.fromEntity(this, [535815], 2.0, cast 2, null, null, null, null, null);
            en.BodyPart.fromEntity(this, [12271937], 2.0, cast 2, null, null, null, null, null);
            this._level.viewport.cancelShake();
        }
    }

    public override function get_headX(): Float {
        if (this.sprite != null && this.sprite.headBone != null) {
            return this.cx * 24 + this.sprite.headBone.worldX * this.dir + this.xr * 24.0;
        }
        return super.get_headX();
    }

    public override function get_headY(): Float {
        if (this.sprite != null && this.sprite.headBone != null) {
            return this.cy * 24 + this.sprite.headBone.worldY - this.sprite.headBone.y + this.yr * 24.0;
        }
        return super.get_headY();
    }

    public function getJawX(): Float {
        return this.get_headX() + Math.cos(this.head.targetAngle * 0.01745329238) * 24.0 * 1.3;
    }

    public function getJawY(): Float {
        return this.get_headY() + 24.0 + Math.sin(this.head.targetAngle * 0.01745329238) * 24.0 * 1.3;
    }

    public function getLeftHandX(reverseDir: Bool = false): Float {
        var var11: Float = this.cx * 24 + this.dookuHandOffset;
        var leftHandBoneWorldX: Float = this.sprite.leftHandBone.worldX;
        var var14: Int = (reverseDir ? -this.dir : this.dir);
        return var11 + (leftHandBoneWorldX * var14 - this.sprite.leftHandBone.x) + this.xr * 24.0;
    }

    public function getLeftHandY(): Float {
        return this.cy * 24 + this.sprite.leftHandBone.worldY - this.sprite.leftHandBone.y + this.yr * 24.0;
    }

    public override function onLeaveMap(): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.laserInf = super.getOldSkillInfos("headLaser");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.laserInf);
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(this.laserInf.radius);
        var announced: Array<Bool> = [false];
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var var36: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var138: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var148: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var179: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get3: Array<Dynamic>;
        var var192: Float;
        var length3: Int;
        var var51: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var53: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var262: Int;
        var dyn: Dynamic;
        var var265: Int;
        var dyn2: Dynamic;
        var var269: spine.AnimationState.TrackEntry;
        var var273: Int;
        var var281: Int;
        var var290: Int;
        var var298: Int;
        var var308: Int;
        var var319: Int;
        var var326: Int;
        var dyn3: Dynamic;
        var var62: spine.Event;
        var var332: Int;
        var objects2: Array<Dynamic>;
        atk.playChargeSfx(null, null);
        this.sprite.lerpGlowColorTo(16759927, 16730441);
        var cd2: tool.Cooldown = this.cd;
        var var72: Float = Math.ffloor(this.laserInf.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1614807040);
        if (get2 == null || !(var72 < get2.frames) || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(1614807040, var72);
                    cd2.fastCheck.set(1614807040, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var var86: Array<Dynamic> = announced;
        var86[0] = false;
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkSmallLaserStart");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkSmallLaserStart");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var104: Bool = true;
            if (animState.tracks.length > 0) {
                var36 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var36 = null;
            }
            if (var36 != null) {
                if (var36.nextTrackLast == -1.0) {
                    animState.tracks[0] = var36.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var36);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var36);
                    queue3.AnimationState_this.animationsChanged = true;
                    var138 = var36.next;
                    while (var138 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var138);
                        var138 = var138.next;
                    }
                    var36.next = null;
                    var36 = var36.mixingFrom;
                    var104 = false;
                } else {
                    var148 = var36.next;
                    while (var148 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var148);
                        var148 = var148.next;
                    }
                    var36.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var36 == null) {
                var179 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var36.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get3 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var192 = defaultMix2;
                if (get3 != null) {
                    length3 = get3.length;
                    for (var195 in 0...length3) {
                        var51 = get3[var195];
                        if ((var51.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var192 = cast(var51.value, Float);
                            break;
                        }
                    }
                }
                var179 = var192;
            }
            obtain2.mixDuration = var179;
            if (animState.tracks.length > 0) {
                var53 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var53 = null;
            }
            animState.tracks[0] = obtain2;
            if (var53 != null) {
                if (var104) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var53);
                }
                obtain2.mixingFrom = var53;
                obtain2.mixTime = 0.0;
                if (var53.mixingFrom != null && var53.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var53.mixTime / var53.mixDuration)));
                }
                timelinesRotation2 = var53.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var262 = 0;
                while (var262 < objects3.length) {
                    dyn = objects3[var262];
                    var265 = cast(dyn, Int);
                    dyn2 = objects3[var262 + 1];
                    var269 = dyn2;
                    if (true) {
                        switch (var265) {
                            case 0:
                                if (var269.listener != null) {
                                    var269.listener.start(var269);
                                }
                                var273 = 0;
                                while (var273 < listeners2.length) {
                                    listeners2[var273].start(var269);
                                    var273++;
                                }
                            case 1:
                                if (var269.listener != null) {
                                    var269.listener.interrupt(var269);
                                }
                                var281 = 0;
                                while (var281 < listeners2.length) {
                                    listeners2[var281].interrupt(var269);
                                    var281++;
                                }
                            case 2:
                                if (var269.listener != null) {
                                    var269.listener.end(var269);
                                }
                                var290 = 0;
                                while (var290 < listeners2.length) {
                                    listeners2[var290].end(var269);
                                    var290++;
                                }
                                if (var269.listener != null) {
                                    var269.listener.dispose(var269);
                                }
                                var298 = 0;
                                while (var298 < listeners2.length) {
                                    listeners2[var298].dispose(var269);
                                    var298++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var269);
                            case 3:
                                if (var269.listener != null) {
                                    var269.listener.dispose(var269);
                                }
                                var308 = 0;
                                while (var308 < listeners2.length) {
                                    listeners2[var308].dispose(var269);
                                    var308++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var269);
                            case 4:
                                if (var269.listener != null) {
                                    var269.listener.complete(var269);
                                }
                                var319 = 0;
                                while (var319 < listeners2.length) {
                                    listeners2[var319].complete(var269);
                                    var319++;
                                }
                            case 5:
                                var326 = var262;
                                var262++;
                                dyn3 = objects3[var326 + 2];
                                var62 = dyn3;
                                if (var269.listener != null) {
                                    var269.listener.event(var269, var62);
                                }
                                var332 = 0;
                                while (var332 < listeners2.length) {
                                    listeners2[var332].event(var269, var62);
                                    var332++;
                                }
                        }
                    }
                    var262 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        return;
    };
        atk.dynOnCharging = function(__lam0: Float): Void { __anon_29277(__ClosureCtx_14684.Ctx(atk, announced, this), __lam0); };
        atk.dynOnExecute = (this_) -> {
        var var22: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var123: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var133: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var30: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get3: Array<Dynamic>;
        var var40: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var229: Int;
        var dyn: Dynamic;
        var var232: Int;
        var dyn2: Dynamic;
        var var236: spine.AnimationState.TrackEntry;
        var var240: Int;
        var var248: Int;
        var var257: Int;
        var var265: Int;
        var var275: Int;
        var var286: Int;
        var var293: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var299: Int;
        var objects2: Array<Dynamic>;
        var cdInst: tool.Cooldown.CdInst;
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkSmallLaserLoop");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkSmallLaserLoop");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var6: Bool = true;
            if (animState.tracks.length > 0) {
                var22 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    animState.tracks[0] = var22.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var22);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var22);
                    queue3.AnimationState_this.animationsChanged = true;
                    var123 = var22.next;
                    while (var123 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var123);
                        var123 = var123.next;
                    }
                    var22.next = null;
                    var22 = var22.mixingFrom;
                    var6 = false;
                } else {
                    var133 = var22.next;
                    while (var133 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var133);
                        var133 = var133.next;
                    }
                    var22.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            var30 = 0.0;
            obtain2.mixTime = 0.0;
            if (var22 == null) {
                var30 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var22.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get3 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var40 = defaultMix2;
                if (get3 != null) {
                    length3 = get3.length;
                    for (var162 in 0...length3) {
                        var41 = get3[var162];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var30 = var40;
            }
            obtain2.mixDuration = var30;
            if (animState.tracks.length > 0) {
                var43 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            animState.tracks[0] = obtain2;
            if (var43 != null) {
                if (var6) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var43);
                }
                obtain2.mixingFrom = var43;
                obtain2.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation2 = var43.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var229 = 0;
                while (var229 < objects3.length) {
                    dyn = objects3[var229];
                    var232 = cast(dyn, Int);
                    dyn2 = objects3[var229 + 1];
                    var236 = dyn2;
                    if (true) {
                        switch (var232) {
                            case 0:
                                if (var236.listener != null) {
                                    var236.listener.start(var236);
                                }
                                var240 = 0;
                                while (var240 < listeners2.length) {
                                    listeners2[var240].start(var236);
                                    var240++;
                                }
                            case 1:
                                if (var236.listener != null) {
                                    var236.listener.interrupt(var236);
                                }
                                var248 = 0;
                                while (var248 < listeners2.length) {
                                    listeners2[var248].interrupt(var236);
                                    var248++;
                                }
                            case 2:
                                if (var236.listener != null) {
                                    var236.listener.end(var236);
                                }
                                var257 = 0;
                                while (var257 < listeners2.length) {
                                    listeners2[var257].end(var236);
                                    var257++;
                                }
                                if (var236.listener != null) {
                                    var236.listener.dispose(var236);
                                }
                                var265 = 0;
                                while (var265 < listeners2.length) {
                                    listeners2[var265].dispose(var236);
                                    var265++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var236);
                            case 3:
                                if (var236.listener != null) {
                                    var236.listener.dispose(var236);
                                }
                                var275 = 0;
                                while (var275 < listeners2.length) {
                                    listeners2[var275].dispose(var236);
                                    var275++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var236);
                            case 4:
                                if (var236.listener != null) {
                                    var236.listener.complete(var236);
                                }
                                var286 = 0;
                                while (var286 < listeners2.length) {
                                    listeners2[var286].complete(var236);
                                    var286++;
                                }
                            case 5:
                                var293 = var229;
                                var229++;
                                dyn3 = objects3[var293 + 2];
                                var52 = dyn3;
                                if (var236.listener != null) {
                                    var236.listener.event(var236, var52);
                                }
                                var299 = 0;
                                while (var299 < listeners2.length) {
                                    listeners2[var299].event(var236, var52);
                                    var299++;
                                }
                        }
                    }
                    var229 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.floatingPlatforms[this.actualTl[this.targetIndex].pf].addForce(cast(this.laserInf.props.move, Float));
        var var324: en.mob.boss.DookuBeast = this;
        var324.targetIndex++;
        var cd3: tool.Cooldown = this.cd;
        var cd2: tool.Cooldown = this.cd;
        var30 = cast(this.laserInf.props.duration, Float);
        var30 *= this.bossRushModifiers.laserDurationMul;
        var30 *= this.get_diffReduc() * 1.1;
        var30 *= cd2.baseFps;
        var var345: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd3.fastCheck.get(192937984);
        if (get2 == null || !(var345 < get2.frames) || !false) {
            if (var345 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd3.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd3.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var345;
                } else {
                    cdInst = new tool.Cooldown.CdInst(192937984, var345);
                    cd3.fastCheck.set(192937984, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        var30 = cast(this.laserInf.props.duration, Float);
        var30 *= this.bossRushModifiers.laserDurationMul;
        var30 *= this.get_diffReduc();
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.05, var30);
        }
        this._level.viewport.shakeS(1.0, 1.0, 0.5);
        var var387: Null<Float> = 0.15;
        var var73: Null<Float> = 0.3;
        if (var73 == null) {
            var73 = 0.1;
        }
        if (var387 == null) {
            var387 = 0.35;
        }
        this._level.fx.customMask(16711680, cast(var387, Float), 0.04, cast(var73, Float), cast(var73, Float) * 1.5, null);
        atk.playReleaseSfx(null, null);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var e: Event = audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        e.holdWhile(this.isLasering, true, 0.2, null);
        this.sprite.resetGlowToBaseColor();
        this.head.unlockHead();
        return;
    };
        this.onHeroLaserInf = super.getOldSkillInfos("onHeroHeadLaser");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(this.onHeroLaserInf);
        atk1.ignoreInterrupt = true;
        atk1.addSurroundingCircle(this.onHeroLaserInf.radius);
        var announced1: Array<Bool> = [false];
        atk1.dynOnChargeStart = () -> {
        var var31: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var108: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var118: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var149: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var48: Float;
        var length3: Int;
        var var49: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var51: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var231: Int;
        var dyn: Dynamic;
        var var234: Int;
        var dyn2: Dynamic;
        var var238: spine.AnimationState.TrackEntry;
        var var242: Int;
        var var250: Int;
        var var259: Int;
        var var267: Int;
        var var277: Int;
        var var288: Int;
        var var295: Int;
        var dyn3: Dynamic;
        var var60: spine.Event;
        var var301: Int;
        var objects2: Array<Dynamic>;
        atk1.playChargeSfx(null, null);
        this.sprite.lerpGlowColorTo(16759927, 16730441, cast 6, cast 15);
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkLaserLoad");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLaserLoad");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var78: Bool = true;
            if (animState.tracks.length > 0) {
                var31 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var31 = null;
            }
            if (var31 != null) {
                if (var31.nextTrackLast == -1.0) {
                    animState.tracks[0] = var31.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var31);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var31);
                    queue3.AnimationState_this.animationsChanged = true;
                    var108 = var31.next;
                    while (var108 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var108);
                        var108 = var108.next;
                    }
                    var31.next = null;
                    var31 = var31.mixingFrom;
                    var78 = false;
                } else {
                    var118 = var31.next;
                    while (var118 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var118);
                        var118 = var118.next;
                    }
                    var31.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var31 == null) {
                var149 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var31.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var48 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var164 in 0...length3) {
                        var49 = get2[var164];
                        if ((var49.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var48 = cast(var49.value, Float);
                            break;
                        }
                    }
                }
                var149 = var48;
            }
            obtain2.mixDuration = var149;
            if (animState.tracks.length > 0) {
                var51 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var51 = null;
            }
            animState.tracks[0] = obtain2;
            if (var51 != null) {
                if (var78) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var51);
                }
                obtain2.mixingFrom = var51;
                obtain2.mixTime = 0.0;
                if (var51.mixingFrom != null && var51.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var51.mixTime / var51.mixDuration)));
                }
                timelinesRotation2 = var51.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var231 = 0;
                while (var231 < objects3.length) {
                    dyn = objects3[var231];
                    var234 = cast(dyn, Int);
                    dyn2 = objects3[var231 + 1];
                    var238 = dyn2;
                    if (true) {
                        switch (var234) {
                            case 0:
                                if (var238.listener != null) {
                                    var238.listener.start(var238);
                                }
                                var242 = 0;
                                while (var242 < listeners2.length) {
                                    listeners2[var242].start(var238);
                                    var242++;
                                }
                            case 1:
                                if (var238.listener != null) {
                                    var238.listener.interrupt(var238);
                                }
                                var250 = 0;
                                while (var250 < listeners2.length) {
                                    listeners2[var250].interrupt(var238);
                                    var250++;
                                }
                            case 2:
                                if (var238.listener != null) {
                                    var238.listener.end(var238);
                                }
                                var259 = 0;
                                while (var259 < listeners2.length) {
                                    listeners2[var259].end(var238);
                                    var259++;
                                }
                                if (var238.listener != null) {
                                    var238.listener.dispose(var238);
                                }
                                var267 = 0;
                                while (var267 < listeners2.length) {
                                    listeners2[var267].dispose(var238);
                                    var267++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var238);
                            case 3:
                                if (var238.listener != null) {
                                    var238.listener.dispose(var238);
                                }
                                var277 = 0;
                                while (var277 < listeners2.length) {
                                    listeners2[var277].dispose(var238);
                                    var277++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var238);
                            case 4:
                                if (var238.listener != null) {
                                    var238.listener.complete(var238);
                                }
                                var288 = 0;
                                while (var288 < listeners2.length) {
                                    listeners2[var288].complete(var238);
                                    var288++;
                                }
                            case 5:
                                var295 = var231;
                                var231++;
                                dyn3 = objects3[var295 + 2];
                                var60 = dyn3;
                                if (var238.listener != null) {
                                    var238.listener.event(var238, var60);
                                }
                                var301 = 0;
                                while (var301 < listeners2.length) {
                                    listeners2[var301].event(var238, var60);
                                    var301++;
                                }
                        }
                    }
                    var231 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        var var315: Float = this.headlaserTargetX / 24.0;
        this.head.targetAndLock(Std.int(var315), this._level.game.hero.cy);
        this.head.visible = false;
        var var323: Array<Dynamic> = announced1;
        var323[0] = false;
        return;
    };
        atk1.dynOnCharging = (this_) -> {
        var var19: Float;
        var var25: Array<Dynamic>;
        var var6: Bool = announced1[0];
        if (!var6) {
            var chargeF2: Float = atk1.chargeF;
            if (chargeF2 > 0.0) {
                var19 = atk1.framesToSec(atk1.chargeF);
            } else {
                var19 = 0.0;
            }
            if (var19 <= 0.32) {
                this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                var25 = announced1;
                var25[0] = true;
            }
        }
        return;
    };
        atk1.dynOnExecute = function(__lam0: Float): Void { __anon_29281(__ClosureCtx_14692.Ctx(this, atk1), __lam0); };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("targetHeadLaser");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk2.ignoreInterrupt = true;
        atk2.addSurroundingCircle(inf.radius);
        var announced2: Array<Bool> = [false];
        atk2.dynOnChargeStart = function(): Void { __anon_29285(__ClosureCtx_14695.Ctx(this, inf, atk2, announced2)); };
        atk2.dynOnCharging = (this_) -> {
        var var19: Float;
        var var25: Array<Dynamic>;
        var var6: Bool = announced2[0];
        if (!var6) {
            var chargeF2: Float = atk2.chargeF;
            if (chargeF2 > 0.0) {
                var19 = atk2.framesToSec(atk2.chargeF);
            } else {
                var19 = 0.0;
            }
            if (var19 <= 0.32) {
                this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                var25 = announced2;
                var25[0] = true;
            }
        }
        return;
    };
        atk2.dynOnExecute = function(__lam0: Float): Void { __anon_29287(__ClosureCtx_14697.Ctx(this, inf, atk2), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("screenFlight");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk3.ignoreInterrupt = true;
        atk3.addSurroundingCircle(inf1.radius);
        atk3.chargeMul = this.get_diffReduc();
        atk3.dynOnChargeStart = () -> {
        var animState2: spine.AnimationState;
        var findAnimation3: spine.Animation;
        var var80: Bool;
        var var29: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var108: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var118: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var obtain3: spine.AnimationState.TrackEntry;
        var var149: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var47: Float;
        var length6: Int;
        var var48: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var50: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var queue14: spine.AnimationState.EventQueue;
        var queue15: spine.AnimationState.EventQueue;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var231: Int;
        var dyn4: Dynamic;
        var var234: Int;
        var dyn5: Dynamic;
        var var238: spine.AnimationState.TrackEntry;
        var var242: Int;
        var var250: Int;
        var var259: Int;
        var var267: Int;
        var var277: Int;
        var var288: Int;
        var var295: Int;
        var dyn6: Dynamic;
        var var59: spine.Event;
        var var301: Int;
        var objects4: Array<Dynamic>;
        var tPf: en.inter.DookuBreakableFloor = this.getPfOnXPos(this._level.game.hero.cx);
        if (tPf != null) {
            var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                animState2 = sprite3.anim.state;
                findAnimation3 = animState2.data.skeletonData.findAnimation("goUp");
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "goUp");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var80 = true;
                if (animState2.tracks.length > 0) {
                    var29 = animState2.tracks[0];
                } else {
                    tracks4 = animState2.tracks;
                    length5 = tracks4.length;
                    if (length5 > 1) {
                        tracks4.splice(1, 1 - length5);
                    } else {
                        if (length5 < 1) {
                            tracks4[1 - 1] = null;
                        }
                    }
                    var29 = null;
                }
                if (var29 != null) {
                    if (var29.nextTrackLast == -1.0) {
                        animState2.tracks[0] = var29.mixingFrom;
                        queue9 = animState2.queue;
                        queue9.objects.push(1);
                        queue9.objects.push(var29);
                        queue10 = animState2.queue;
                        queue10.objects.push(2);
                        queue10.objects.push(var29);
                        queue10.AnimationState_this.animationsChanged = true;
                        var108 = var29.next;
                        while (var108 != null) {
                            queue11 = animState2.queue;
                            queue11.objects.push(3);
                            queue11.objects.push(var108);
                            var108 = var108.next;
                        }
                        var29.next = null;
                        var29 = var29.mixingFrom;
                        var80 = false;
                    } else {
                        var118 = var29.next;
                        while (var118 != null) {
                            queue12 = animState2.queue;
                            queue12.objects.push(3);
                            queue12.objects.push(var118);
                            var118 = var118.next;
                        }
                        var29.next = null;
                    }
                }
                obtain3 = animState2.trackEntryPool.obtain();
                obtain3.trackIndex = 0;
                obtain3.animation = findAnimation3;
                obtain3.loop = false;
                obtain3.eventThreshold = 0.0;
                obtain3.attachmentThreshold = 0.0;
                obtain3.drawOrderThreshold = 0.0;
                obtain3.animationStart = 0.0;
                obtain3.animationEnd = findAnimation3.getDuration();
                obtain3.animationLast = -1.0;
                obtain3.nextAnimationLast = -1.0;
                obtain3.delay = 0.0;
                obtain3.trackTime = 0.0;
                obtain3.trackLast = -1.0;
                obtain3.nextTrackLast = -1.0;
                obtain3.trackEnd = 999999999.0;
                obtain3.timeScale = 1.0;
                obtain3.alpha = 1.0;
                obtain3.interruptAlpha = 1.0;
                obtain3.mixTime = 0.0;
                if (var29 == null) {
                    var149 = 0.0;
                } else {
                    data3 = animState2.data;
                    animation3 = var29.animation;
                    if (animation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data3.tempAnimationStateDataKey.a1 = animation3;
                    data3.tempAnimationStateDataKey.a2 = findAnimation3;
                    tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                    defaultMix3 = data3.defaultMix;
                    get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                    var47 = defaultMix3;
                    if (get3 != null) {
                        length6 = get3.length;
                        for (var164 in 0...length6) {
                            var48 = get3[var164];
                            if ((var48.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                var47 = cast(var48.value, Float);
                                break;
                            }
                        }
                    }
                    var149 = var47;
                }
                obtain3.mixDuration = var149;
                if (animState2.tracks.length > 0) {
                    var50 = animState2.tracks[0];
                } else {
                    tracks5 = animState2.tracks;
                    length7 = tracks5.length;
                    if (length7 > 1) {
                        tracks5.splice(1, 1 - length7);
                    } else {
                        if (length7 < 1) {
                            tracks5[1 - 1] = null;
                        }
                    }
                    var50 = null;
                }
                animState2.tracks[0] = obtain3;
                if (var50 != null) {
                    if (var80) {
                        queue13 = animState2.queue;
                        queue13.objects.push(1);
                        queue13.objects.push(var50);
                    }
                    obtain3.mixingFrom = var50;
                    obtain3.mixTime = 0.0;
                    if (var50.mixingFrom != null && var50.mixDuration > 0.0) {
                        obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var50.mixTime / var50.mixDuration)));
                    }
                    timelinesRotation3 = var50.timelinesRotation;
                    (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
                }
                queue14 = animState2.queue;
                queue14.objects.push(0);
                queue14.objects.push(obtain3);
                queue14.AnimationState_this.animationsChanged = true;
                queue15 = animState2.queue;
                if (!queue15.drainDisabled) {
                    queue15.drainDisabled = true;
                    objects5 = queue15.objects;
                    listeners3 = queue15.AnimationState_this.listeners;
                    var231 = 0;
                    while (var231 < objects5.length) {
                        dyn4 = objects5[var231];
                        var234 = cast(dyn4, Int);
                        dyn5 = objects5[var231 + 1];
                        var238 = dyn5;
                        if (true) {
                            switch (var234) {
                                case 0:
                                    if (var238.listener != null) {
                                        var238.listener.start(var238);
                                    }
                                    var242 = 0;
                                    while (var242 < listeners3.length) {
                                        listeners3[var242].start(var238);
                                        var242++;
                                    }
                                case 1:
                                    if (var238.listener != null) {
                                        var238.listener.interrupt(var238);
                                    }
                                    var250 = 0;
                                    while (var250 < listeners3.length) {
                                        listeners3[var250].interrupt(var238);
                                        var250++;
                                    }
                                case 2:
                                    if (var238.listener != null) {
                                        var238.listener.end(var238);
                                    }
                                    var259 = 0;
                                    while (var259 < listeners3.length) {
                                        listeners3[var259].end(var238);
                                        var259++;
                                    }
                                    if (var238.listener != null) {
                                        var238.listener.dispose(var238);
                                    }
                                    var267 = 0;
                                    while (var267 < listeners3.length) {
                                        listeners3[var267].dispose(var238);
                                        var267++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var238);
                                case 3:
                                    if (var238.listener != null) {
                                        var238.listener.dispose(var238);
                                    }
                                    var277 = 0;
                                    while (var277 < listeners3.length) {
                                        listeners3[var277].dispose(var238);
                                        var277++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var238);
                                case 4:
                                    if (var238.listener != null) {
                                        var238.listener.complete(var238);
                                    }
                                    var288 = 0;
                                    while (var288 < listeners3.length) {
                                        listeners3[var288].complete(var238);
                                        var288++;
                                    }
                                case 5:
                                    var295 = var231;
                                    var231++;
                                    dyn6 = objects5[var295 + 2];
                                    var59 = dyn6;
                                    if (var238.listener != null) {
                                        var238.listener.event(var238, var59);
                                    }
                                    var301 = 0;
                                    while (var301 < listeners3.length) {
                                        listeners3[var301].event(var238, var59);
                                        var301++;
                                    }
                            }
                        }
                        var231 += 2;
                    }
                    objects4 = queue15.objects;
                    objects4.splice(0, objects4.length);
                    queue15.drainDisabled = false;
                }
            }
            atk3.playChargeSfx(null, null);
            this.frict = 1.0;
            this.cancelVelocities();
            this.cameraTrackingDisabled = true;
            this.cleanDOT();
            this.removeAllAffects(94);
            for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                    ammo.fallFromEntity(true);
                }
            }
            this.onLastAnimEnd = () -> {
        var var102: Int;
        var var46: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var length6: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var173: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var204: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var217: Float;
        var length3: Int;
        var var60: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var62: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var287: Int;
        var dyn: Dynamic;
        var var290: Int;
        var dyn2: Dynamic;
        var var294: spine.AnimationState.TrackEntry;
        var dyn6: Int;
        var var306: Int;
        var var315: Int;
        var var323: Int;
        var var333: Int;
        var var344: Int;
        var var351: Int;
        var dyn3: Dynamic;
        var var71: spine.Event;
        var var357: Int;
        var objects2: Array<Dynamic>;
        var var406: Float;
        var var438: Float;
        var var452: Float;
        var var512: Float;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        this.onLastAnimEnd = null;
        this.head.visible = false;
        this.hei = 60.0;
        this.radius = 96.0;
        atk3.playReleaseSfx(null, null);
        var var83: en.mob.boss.DookuBeast = this;
        var fx2: Fx = this._level.fx;
        var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
        var var93: Float = this._level.viewport.x - this._level.viewport.wid / 2.0;
        var var26: en.inter.DookuBreakableFloor = tPf;
        var var28: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
        if (var26 == var28) {
            var102 = tPf.attractPoint.cy + 3;
        } else {
            var102 = tPf.attractPoint.cy;
        }
        var83.stompFxWarningMid = fx2.playDookuAnim(sbDookuFx2, "fxOutsideWarning/fxOutsideWarning", var93 + 96.0, var102 * 24, 1, false, 90, null, null);
        this.stompFxWarningMid.rotation = -Math.PI / 2.0;
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkDashDestrPlatform");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkDashDestrPlatform");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var obtain3: Bool = true;
            if (animState.tracks.length > 0) {
                var46 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var46 = null;
            }
            if (var46 != null) {
                if (var46.nextTrackLast == -1.0) {
                    animState.tracks[0] = var46.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var46);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var46);
                    queue3.AnimationState_this.animationsChanged = true;
                    length6 = var46.next;
                    while (length6 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(length6);
                        length6 = length6.next;
                    }
                    var46.next = null;
                    var46 = var46.mixingFrom;
                    obtain3 = false;
                } else {
                    var173 = var46.next;
                    while (var173 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var173);
                        var173 = var173.next;
                    }
                    var46.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var46 == null) {
                var204 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var46.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var217 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var220 in 0...length3) {
                        var60 = get2[var220];
                        if ((var60.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var217 = cast(var60.value, Float);
                            break;
                        }
                    }
                }
                var204 = var217;
            }
            obtain2.mixDuration = var204;
            if (animState.tracks.length > 0) {
                var62 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var62 = null;
            }
            animState.tracks[0] = obtain2;
            if (var62 != null) {
                if (obtain3) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var62);
                }
                obtain2.mixingFrom = var62;
                obtain2.mixTime = 0.0;
                if (var62.mixingFrom != null && var62.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var62.mixTime / var62.mixDuration)));
                }
                timelinesRotation2 = var62.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var287 = 0;
                while (var287 < objects3.length) {
                    dyn = objects3[var287];
                    var290 = cast(dyn, Int);
                    dyn2 = objects3[var287 + 1];
                    var294 = dyn2;
                    if (true) {
                        switch (var290) {
                            case 0:
                                if (var294.listener != null) {
                                    var294.listener.start(var294);
                                }
                                dyn6 = 0;
                                while (dyn6 < listeners2.length) {
                                    listeners2[dyn6].start(var294);
                                    dyn6++;
                                }
                            case 1:
                                if (var294.listener != null) {
                                    var294.listener.interrupt(var294);
                                }
                                var306 = 0;
                                while (var306 < listeners2.length) {
                                    listeners2[var306].interrupt(var294);
                                    var306++;
                                }
                            case 2:
                                if (var294.listener != null) {
                                    var294.listener.end(var294);
                                }
                                var315 = 0;
                                while (var315 < listeners2.length) {
                                    listeners2[var315].end(var294);
                                    var315++;
                                }
                                if (var294.listener != null) {
                                    var294.listener.dispose(var294);
                                }
                                var323 = 0;
                                while (var323 < listeners2.length) {
                                    listeners2[var323].dispose(var294);
                                    var323++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var294);
                            case 3:
                                if (var294.listener != null) {
                                    var294.listener.dispose(var294);
                                }
                                var333 = 0;
                                while (var333 < listeners2.length) {
                                    listeners2[var333].dispose(var294);
                                    var333++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var294);
                            case 4:
                                if (var294.listener != null) {
                                    var294.listener.complete(var294);
                                }
                                var344 = 0;
                                while (var344 < listeners2.length) {
                                    listeners2[var344].complete(var294);
                                    var344++;
                                }
                            case 5:
                                var351 = var287;
                                var287++;
                                dyn3 = objects3[var351 + 2];
                                var71 = dyn3;
                                if (var294.listener != null) {
                                    var294.listener.event(var294, var71);
                                }
                                var357 = 0;
                                while (var357 < listeners2.length) {
                                    listeners2[var357].event(var294, var71);
                                    var357++;
                                }
                        }
                    }
                    var287 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        var var368: en.inter.DookuBreakableFloor = tPf;
        var var373: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
        if (var368 == var373) {
            var var385: Int = this.floatingPlatforms[0].get_rightX() - 50;
            this.setPosCase(var385, tPf.attractPoint.cy + 3, null, null);
            var var398: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
            var chargeF2: Float = atk3.chargeF;
            if (chargeF2 > 0.0) {
                var406 = atk3.framesToSec(atk3.chargeF);
            } else {
                var406 = 0.0;
            }
            var398.target(var406);
        } else {
            var var416: Int = this.floatingPlatforms[0].get_rightX() - 50;
            this.setPosCase(var416, tPf.attractPoint.cy - 1, null, null);
            var var429: en.inter.DookuBreakableFloor = this.floatingPlatforms[0];
            var chargeF3: Float = atk3.chargeF;
            if (chargeF3 > 0.0) {
                var438 = atk3.framesToSec(atk3.chargeF);
            } else {
                var438 = 0.0;
            }
            var429.target(var438);
            var var443: en.inter.DookuBreakableFloor = this.floatingPlatforms[2];
            var chargeF4: Float = atk3.chargeF;
            if (chargeF4 > 0.0) {
                var452 = atk3.framesToSec(atk3.chargeF);
            } else {
                var452 = 0.0;
            }
            var443.target(var452);
            if (this.floatingPlatforms[1].cd.fastCheck.exists(834666496)) {
                this.floatingPlatforms[1].respawn();
            }
        }
        this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
        this.cancelVelocities();
        var fx3: Fx = this._level.fx;
        var var489: Float = this.cx + this.xr;
        var var492: en.inter.DookuBreakableFloor = tPf;
        var var497: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
        if (var492 == var497) {
            var512 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        } else {
            var512 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 72.0;
        }
        fx3.dookuFlightScreenPreview(var489 * 24.0, var512, 0.0, 2400.0, 1.0, 3480693);
        return;
        };
        } else {
            this.resetAction();
        }
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.cancelVelocities();
        var var23: Float = cast(inf1.props.duration, Float) * this.get_diffReduc();
        this.setAffectS(5, var23);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.get_diffReduc() * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1642070016);
        if (get2 == null || !(var38 < get2.frames) || !false) {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1642070016, var38);
                    cd2.fastCheck.set(1642070016, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.dx = cast(inf1.props.speed, Float);
        this.dy = 0.0;
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("platformStompFromBg");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk4.ignoreInterrupt = true;
        atk4.addSurroundingCircle(inf2.radius);
        atk4.chargeMul = this.get_diffReduc();
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null);
        if (this.targetStpPf == null) {
            this.resetAndWait(inf2.lockAiAfter);
        }
        this._level.fx.attackAnnounceOutOfScreen(null, this.targetStpPf.get_pfCenterX(), this._level.viewport.y - this._level.viewport.hei / 2.0 - 1200.0, this._level.viewport);
        var fx2: Fx = this._level.fx;
        var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
        var pfCenterX: Float = this.targetStpPf.get_pfCenterX();
        this.stompFxWarningTop = fx2.playDookuAnim(sbDookuFx2, "fxOutsideWarning/fxOutsideWarning", pfCenterX, this._level.viewport.y - this._level.viewport.hei / 2.0 + 96.0, 1, false, 90, null, null);
        return;
    };
        atk4.dynOnExecute = function(__lam0: Float): Void { __anon_29292(__ClosureCtx_14697.Ctx(this, inf2, atk4), __lam0); };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("platformStomp");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk5.addSurroundingCircle(inf3.radius);
        var announced3: Array<Bool> = [false];
        atk5.dynOnChargeStart = function(): Void { __anon_29296(__ClosureCtx_14695.Ctx(this, inf3, atk5, announced3)); };
        atk5.dynOnCharging = (atk) -> {
        var chargeF2: Float;
        var var52: Float;
        var var76: Array<Dynamic>;
        if (this.targetStpPf != null) {
            var var8: Float = this.basePos.cx * 24;
            var newFootX: Int = Std.int(var8 + (this.targetStpPf.get_pfCenterX() - var8) * atk);
            var var37: Float = this.basePos.cy * 24;
            var newFootY: Int = Std.int(var37 + (this.targetStpPf.get_floorY() * 24 - var37) * atk);
            this.setPosPixel(newFootX, newFootY);
            var var17: Bool = announced3[0];
            if (!var17) {
                chargeF2 = atk5.chargeF;
                if (chargeF2 > 0.0) {
                    var52 = atk5.framesToSec(atk5.chargeF);
                } else {
                    var52 = 0.0;
                }
                if (var52 <= 0.32) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, null);
                    var76 = announced3;
                    var76[0] = true;
                }
            }
        }
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("wallRocks");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk6.ignoreInterrupt = true;
        atk6.addSurroundingCircle(inf4.radius);
        atk6.dynOnExecute = function(__lam0: Float): Void { __anon_29302(__ClosureCtx_14697.Ctx(this, inf4, atk6), __lam0); };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grabWall");
        var s: OldSkill = super.createOldSkill(inf5.id, null);
        s.ignoreInterrupt = true;
        s.setTimers(inf5.charge, inf5.coolDown, inf5.lockAiAfter);
        s.dynOnChargeStart = function() {
        var var24: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var98: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var108: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var139: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var41: Float;
        var length3: Int;
        var var42: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var221: Int;
        var dyn: Dynamic;
        var var224: Int;
        var dyn2: Dynamic;
        var var228: spine.AnimationState.TrackEntry;
        var var232: Int;
        var var240: Int;
        var var249: Int;
        var var257: Int;
        var var267: Int;
        var var278: Int;
        var var285: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var291: Int;
        var objects2: Array<Dynamic>;
        this.pickedWallIdx = this.getClosestWallPos();
        this.pickedWallIdx = this.get_otherWallIdx();
        var var57: Int = (this.get_wallDir() >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var57) {
            this.onDirChange(var57);
        }
        this.dir = var57;
        this.basePos = new tool.CPoint(this.cx, this.cy);
        var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
        if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = arg0Sprite.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("hangTheTowerLoad");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "hangTheTowerLoad");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var69: Bool = true;
            if (animState.tracks.length > 0) {
                var24 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var24 = null;
            }
            if (var24 != null) {
                if (var24.nextTrackLast == -1.0) {
                    animState.tracks[0] = var24.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var24);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var24);
                    queue3.AnimationState_this.animationsChanged = true;
                    var98 = var24.next;
                    while (var98 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var98);
                        var98 = var98.next;
                    }
                    var24.next = null;
                    var24 = var24.mixingFrom;
                    var69 = false;
                } else {
                    var108 = var24.next;
                    while (var108 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var108);
                        var108 = var108.next;
                    }
                    var24.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var24 == null) {
                var139 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var24.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var41 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var154 in 0...length3) {
                        var42 = get2[var154];
                        if ((var42.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var41 = cast(var42.value, Float);
                            break;
                        }
                    }
                }
                var139 = var41;
            }
            obtain2.mixDuration = var139;
            if (animState.tracks.length > 0) {
                var44 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState.tracks[0] = obtain2;
            if (var44 != null) {
                if (var69) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var44);
                }
                obtain2.mixingFrom = var44;
                obtain2.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation2 = var44.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var221 = 0;
                while (var221 < objects3.length) {
                    dyn = objects3[var221];
                    var224 = cast(dyn, Int);
                    dyn2 = objects3[var221 + 1];
                    var228 = dyn2;
                    if (true) {
                        switch (var224) {
                            case 0:
                                if (var228.listener != null) {
                                    var228.listener.start(var228);
                                }
                                var232 = 0;
                                while (var232 < listeners2.length) {
                                    listeners2[var232].start(var228);
                                    var232++;
                                }
                            case 1:
                                if (var228.listener != null) {
                                    var228.listener.interrupt(var228);
                                }
                                var240 = 0;
                                while (var240 < listeners2.length) {
                                    listeners2[var240].interrupt(var228);
                                    var240++;
                                }
                            case 2:
                                if (var228.listener != null) {
                                    var228.listener.end(var228);
                                }
                                var249 = 0;
                                while (var249 < listeners2.length) {
                                    listeners2[var249].end(var228);
                                    var249++;
                                }
                                if (var228.listener != null) {
                                    var228.listener.dispose(var228);
                                }
                                var257 = 0;
                                while (var257 < listeners2.length) {
                                    listeners2[var257].dispose(var228);
                                    var257++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var228);
                            case 3:
                                if (var228.listener != null) {
                                    var228.listener.dispose(var228);
                                }
                                var267 = 0;
                                while (var267 < listeners2.length) {
                                    listeners2[var267].dispose(var228);
                                    var267++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var228);
                            case 4:
                                if (var228.listener != null) {
                                    var228.listener.complete(var228);
                                }
                                var278 = 0;
                                while (var278 < listeners2.length) {
                                    listeners2[var278].complete(var228);
                                    var278++;
                                }
                            case 5:
                                var285 = var221;
                                var221++;
                                dyn3 = objects3[var285 + 2];
                                var53 = dyn3;
                                if (var228.listener != null) {
                                    var228.listener.event(var228, var53);
                                }
                                var291 = 0;
                                while (var291 < listeners2.length) {
                                    listeners2[var291].event(var228, var53);
                                    var291++;
                                }
                        }
                    }
                    var221 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
    };
        s.dynOnCharging = function(__lam0: Float): Void { __anon_29307(__ClosureCtx_14708.Ctx(this, s), __lam0); };
        s.dynOnExecute = function(_arg: Float) {
        this.onWall = true;
        this.forcedNextAttack = en.mob.boss.DookuBeastAction.WallRocks;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.pickNextAction();
    };
        this.mobSpawnInf = super.getOldSkillInfos("spawnMobs");
        var s1: OldSkill = super.createOldSkill(this.mobSpawnInf.id, null);
        s1.ignoreInterrupt = true;
        s1.setTimers(this.mobSpawnInf.charge, this.mobSpawnInf.coolDown, this.mobSpawnInf.lockAiAfter);
        s1.chargeMul = this.get_diffReduc();
        s1.dynOnChargeStart = function() {
        Audio.ME.playUIEvent(hxd.Res.load(this.mobSpawnInf.sfxCharge).toSound(), null);
        this.onScream();
    };
        s1.dynOnCharging = function(r): Void { this._level.viewport.shakeS(0.3, 0.3, 0.4); };
        s1.dynOnExecute = function(__lam0: Float): Void { __anon_29311(__ClosureCtx_14708.Ctx(this, s1), __lam0); };
        inf = super.getOldSkillInfos("goBackground");
        var s2: OldSkill = super.createOldSkill(inf.id, null);
        s2.ignoreInterrupt = true;
        s2.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        s2.dynOnChargeStart = function(): Void { __anon_29314(__ClosureCtx_14708.Ctx(this, s2)); };
        s2.dynOnCharging = (r) -> {};
        s2.dynOnExecute = function(__lam0: Float): Void { __anon_29318(__ClosureCtx_14701.Ctx(this, inf), __lam0); };
        this.phaseAttackInf = super.getOldSkillInfos("phaseAttack");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(this.phaseAttackInf);
        atk7.addSurroundingCircle(this.phaseAttackInf.radius);
        atk7.dynOnExecute = function(_arg: Float) {
        var arg0Delayer: Delayer;
        var arg0Rseed4: Rand;
        var seed2: Float;
        var var274: Float;
        var var60: Int;
        var var276: hl.Ref<Int>;
        var var64: hl.Bytes;
        var var277: String;
        var var66: (Void -> Void);
        var var67: Float;
        var var68: Float;
        var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Wrap.Repeat);
        var fogShader: Foggy = new Foggy(tex);
        fogShader.speed__ = 0.015;
        fogShader.contrib__ = 1.0;
        fogShader.constModified = true;
        fogShader.mode__ = 2;
        fogShader.alpha__ = 1.0;
        var var14: Null<Float> = 0.5;
        var var15: Null<Float> = 0.5;
        if (var15 == null) {
            var15 = 0.0;
        }
        if (var14 == null) {
            var14 = 0.0;
        }
        var alertGradient: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor");
        if (null != null) {
            null.addChild(alertGradient);
        }
        var alertGradientPivot: SpritePivot = alertGradient.pivot;
        alertGradientPivot.centerFactorX = cast(var14, Float);
        alertGradientPivot.centerFactorY = cast(var15, Float);
        alertGradientPivot.usingFactor = true;
        alertGradientPivot.isUndefined = false;
        if (null != null) {
            alertGradient.smooth = null;
        }
        var emitterSpotX: Float = this.lvlDisp.emitterSpot.x;
        var emitterSpotY: Float = this.lvlDisp.emitterSpot.y;
        alertGradient.posChanged = true;
        alertGradient.x = emitterSpotX;
        alertGradient.posChanged = true;
        alertGradient.y = emitterSpotY;
        alertGradient.posChanged = true;
        alertGradient.scaleX = 2000.0;
        alertGradient.posChanged = true;
        alertGradient.scaleY = 1.0;
        alertGradient.blendMode = h2d.BlendMode.Add;
        alertGradient.alpha = 0.0;
        this._level.scroller.addChildAt(alertGradient, Const.DP_FOREGROUND_FX);
        this.alertGradients.push(alertGradient);
        var var96: Null<Float> = 0.5;
        var var98: Null<Float> = 0.5;
        if (var98 == null) {
            var98 = 0.0;
        }
        if (var96 == null) {
            var96 = 0.0;
        }
        var alertGradient1: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor");
        if (null != null) {
            null.addChild(alertGradient1);
        }
        var alertGradient1Pivot: SpritePivot = alertGradient1.pivot;
        alertGradient1Pivot.centerFactorX = cast(var96, Float);
        alertGradient1Pivot.centerFactorY = cast(var98, Float);
        alertGradient1Pivot.usingFactor = true;
        alertGradient1Pivot.isUndefined = false;
        if (null != null) {
            alertGradient1.smooth = null;
        }
        var emitterSpotX2: Float = this.lvlDisp.emitterSpot.x;
        var emitterSpotY2: Float = this.lvlDisp.emitterSpot.y;
        alertGradient1.posChanged = true;
        alertGradient1.x = emitterSpotX2;
        alertGradient1.posChanged = true;
        alertGradient1.y = emitterSpotY2;
        alertGradient1.posChanged = true;
        alertGradient1.scaleX = 2000.0;
        alertGradient1.posChanged = true;
        alertGradient1.scaleY = 1.0;
        alertGradient1.blendMode = h2d.BlendMode.Add;
        alertGradient1.alpha = 0.0;
        this._level.scroller.addChildAt(alertGradient1, Const.DP_FOREGROUND_FX);
        this.alertGradients.push(alertGradient1);
        var var134: Null<Float> = 0.5;
        var var136: Null<Float> = 0.5;
        if (var136 == null) {
            var136 = 0.0;
        }
        if (var134 == null) {
            var134 = 0.0;
        }
        var alertGradient11: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor");
        if (null != null) {
            null.addChild(alertGradient11);
        }
        var alertGradient11Pivot: SpritePivot = alertGradient11.pivot;
        alertGradient11Pivot.centerFactorX = cast(var134, Float);
        alertGradient11Pivot.centerFactorY = cast(var136, Float);
        alertGradient11Pivot.usingFactor = true;
        alertGradient11Pivot.isUndefined = false;
        if (null != null) {
            alertGradient11.smooth = null;
        }
        var emitterSpotX3: Float = this.lvlDisp.emitterSpot.x;
        var emitterSpotY3: Float = this.lvlDisp.emitterSpot.y;
        alertGradient11.posChanged = true;
        alertGradient11.x = emitterSpotX3;
        alertGradient11.posChanged = true;
        alertGradient11.y = emitterSpotY3;
        alertGradient11.posChanged = true;
        alertGradient11.scaleX = 2000.0;
        alertGradient11.posChanged = true;
        alertGradient11.scaleY = 1.0;
        alertGradient11.blendMode = h2d.BlendMode.Add;
        alertGradient11.alpha = 0.0;
        this._level.scroller.addChildAt(alertGradient11, Const.DP_FOREGROUND_FX);
        this.alertGradients.push(alertGradient11);
        var createSmoke: ((Int, Int) -> Void) = (__lam0: Int, __lam1: Int) -> __anon_29320(__ClosureCtx_14716.Ctx(this, fogShader), __lam0, __lam1);
        createSmoke(0, 0);
        createSmoke(1, 0);
        createSmoke(2, 0);
        createSmoke(3, 0);
        createSmoke(4, 0);
        createSmoke(5, 0);
        createSmoke(6, 0);
        createSmoke(7, 0);
        createSmoke(8, 0);
        createSmoke(9, 0);
        for (j in 0...10) {
            createSmoke(j, 9);
        }
        this.phasefloatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_phaseAttack_giantFireBall.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var magmaBallSpeed: Null<Float> = this.phaseAttackInf.props.speed;
        if (this.get_hardMode() && !this.bossRushModifiers.enabled) {
            var var222: Float = cast(magmaBallSpeed, Float);
            magmaBallSpeed = var222 * this.get_diffMult();
        }
        var var226: pr.Level = this._level;
        var var234: Int = Std.int(this.floatingPlatforms[1].get_pfCenterX() / 24.0);
        var var242: Int = this.floatingPlatforms[1].get_floorY() - 50;
        var propsDistance: Float = cast(this.phaseAttackInf.props.distance, Float);
        var propsHeight: Float = cast(this.phaseAttackInf.props.height, Float);
        var var253: Int = Std.int(cast(this.phaseAttackInf.power, Float) * this.get_diffMult());
        var dookuMagmaBall: en.mob.boss.dooku.DookuMagmaBall = new en.mob.boss.dooku.DookuMagmaBall(var226, var234, var242, this, cast(magmaBallSpeed, Float), propsDistance, propsHeight, var253);
        dookuMagmaBall.init();
        this.magmaBall = dookuMagmaBall;
        var spawnInterval: Float = cast(this.phaseAttackInf.props.duration, Float) / cast(this.phaseAttackInf.props.count, Int);
        var propsCount: Int = cast(this.phaseAttackInf.props.count, Int);
        var diffMult: Float = this.get_diffMult();
        var var266: Float = propsCount * diffMult;
        var var270: Int = Std.int(var266 * this.bossRushModifiers.phaseAttackFireballMul);
        for (i in 0...var270) {
            arg0Delayer = this.delayer;
            arg0Rseed4 = this.rseed;
            seed2 = arg0Rseed4.seed;
            var274 = (arg0Rseed4.seed * 16807.0) % 2147483647.0;
            arg0Rseed4.seed = var274;
            var60 = i;
            var276 = new hl.Ref(var60);
            var64 = Native.n6267_itos(var60, var276);
            var277 = "phaseAttackInf" + (@:privateAccess String.__alloc__(var64, var60));
            var66 = function() {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, Std.int(cast(this.fireBallInf.power, Float) / 3.0), null);
        var arg0Rseed: Rand = this.rseed;
        var var35: Float = (arg0Rseed.seed * 16807.0) % 2147483647.0;
        arg0Rseed.seed = var35;
        var var46: Float = Math.PI / 2.0 * (0.8 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
        var propsMove: Null<Float> = this.fireBallInf.props.move;
        var arg0Rseed2: Rand = this.rseed;
        var var52: Float = (arg0Rseed2.seed * 16807.0) % 2147483647.0;
        arg0Rseed2.seed = var52;
        var bu: en.bu.DookuBFireBall = new en.bu.DookuBFireBall(this, atk, var46, cast(propsMove, Float) * (0.8 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.30000000000000004) * this.get_diffMult(), 10289152);
        bu.init();
        var arg0Rseed3: Rand = this.rseed;
        var var76: Float = (this.floatingPlatforms[0].get_leftX() - 2) * 24;
        var var88: Float = (this.floatingPlatforms[2].get_rightX() + 2) * 24;
        var var92: Float = (arg0Rseed3.seed * 16807.0) % 2147483647.0;
        arg0Rseed3.seed = var92;
        bu.initOrigin(var76 + ((Std.int(var92) & 1073741823) : Int) % 10007 / 10007.0 * (var88 - var76), this.skyBallYSpawnPos);
        bu.maxDist = 2040.0;
        };
            var67 = i;
            var60 = Std.int(var274);
            var60 = var60 & 1073741823;
            var60 = var60 % 10007;
            var68 = var60;
            arg0Delayer.addS(var277, var66, spawnInterval * var67 * (0.8 + var68 / 10007.0 * 0.3999999999999999));
        }
    };
        this.phaseAttackEndInf = super.getOldSkillInfos("phaseAttackEnd");
        atk7 = super.createOldMobSkill(this.phaseAttackEndInf);
        atk7.ignoreInterrupt = true;
        atk7.addSurroundingCircle(this.phaseAttackEndInf.radius);
        atk7.dynOnChargeStart = () -> {};
        atk7.dynOnExecute = function(_arg: Float) {
        this.sprite.anim.blendMode = h2d.BlendMode.None;
        this.setDepth(Const.DP_ROOM_MAIN);
        this.head.setDepth(Const.DP_ROOM_MAIN);
        this.head.visible = true;
        this.hasEntityTouchChecks = true;
        this.isOnBg = false;
        this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.resetAndWait(this.phaseAttackEndInf.lockAiAfter * this.get_diffReduc());
    };
        this.fireBallInf = super.getOldSkillInfos("fireBall");
        atk7 = super.createOldMobSkill(this.fireBallInf);
        atk7.ignoreInterrupt = true;
        atk7.addSurroundingCircle(this.fireBallInf.radius);
        atk7.chargeMul = this.get_diffReduc();
        atk7.dynOnChargeStart = () -> {
        var var30: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var110: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var120: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var151: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var47: Float;
        var length3: Int;
        var var48: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var50: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var233: Int;
        var dyn: Dynamic;
        var var236: Int;
        var dyn2: Dynamic;
        var var240: spine.AnimationState.TrackEntry;
        var var244: Int;
        var var252: Int;
        var var261: Int;
        var var269: Int;
        var var279: Int;
        var var290: Int;
        var var297: Int;
        var dyn3: Dynamic;
        var var59: spine.Event;
        var var303: Int;
        var objects2: Array<Dynamic>;
        atk7.playChargeSfx(null, null);
        this.pickedWallIdx = this.getClosestWallPos();
        var var65: Int = (-this.get_wallDir() >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var65) {
            this.onDirChange(var65);
        }
        this.dir = var65;
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkFireballLoad");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkFireballLoad");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var81: Bool = true;
            if (animState.tracks.length > 0) {
                var30 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var30 = null;
            }
            if (var30 != null) {
                if (var30.nextTrackLast == -1.0) {
                    animState.tracks[0] = var30.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var30);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var30);
                    queue3.AnimationState_this.animationsChanged = true;
                    var110 = var30.next;
                    while (var110 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var110);
                        var110 = var110.next;
                    }
                    var30.next = null;
                    var30 = var30.mixingFrom;
                    var81 = false;
                } else {
                    var120 = var30.next;
                    while (var120 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var120);
                        var120 = var120.next;
                    }
                    var30.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var30 == null) {
                var151 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var30.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var47 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var166 in 0...length3) {
                        var48 = get2[var166];
                        if ((var48.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var47 = cast(var48.value, Float);
                            break;
                        }
                    }
                }
                var151 = var47;
            }
            obtain2.mixDuration = var151;
            if (animState.tracks.length > 0) {
                var50 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var50 = null;
            }
            animState.tracks[0] = obtain2;
            if (var50 != null) {
                if (var81) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var50);
                }
                obtain2.mixingFrom = var50;
                obtain2.mixTime = 0.0;
                if (var50.mixingFrom != null && var50.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var50.mixTime / var50.mixDuration)));
                }
                timelinesRotation2 = var50.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var233 = 0;
                while (var233 < objects3.length) {
                    dyn = objects3[var233];
                    var236 = cast(dyn, Int);
                    dyn2 = objects3[var233 + 1];
                    var240 = dyn2;
                    if (true) {
                        switch (var236) {
                            case 0:
                                if (var240.listener != null) {
                                    var240.listener.start(var240);
                                }
                                var244 = 0;
                                while (var244 < listeners2.length) {
                                    listeners2[var244].start(var240);
                                    var244++;
                                }
                            case 1:
                                if (var240.listener != null) {
                                    var240.listener.interrupt(var240);
                                }
                                var252 = 0;
                                while (var252 < listeners2.length) {
                                    listeners2[var252].interrupt(var240);
                                    var252++;
                                }
                            case 2:
                                if (var240.listener != null) {
                                    var240.listener.end(var240);
                                }
                                var261 = 0;
                                while (var261 < listeners2.length) {
                                    listeners2[var261].end(var240);
                                    var261++;
                                }
                                if (var240.listener != null) {
                                    var240.listener.dispose(var240);
                                }
                                var269 = 0;
                                while (var269 < listeners2.length) {
                                    listeners2[var269].dispose(var240);
                                    var269++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var240);
                            case 3:
                                if (var240.listener != null) {
                                    var240.listener.dispose(var240);
                                }
                                var279 = 0;
                                while (var279 < listeners2.length) {
                                    listeners2[var279].dispose(var240);
                                    var279++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var240);
                            case 4:
                                if (var240.listener != null) {
                                    var240.listener.complete(var240);
                                }
                                var290 = 0;
                                while (var290 < listeners2.length) {
                                    listeners2[var290].complete(var240);
                                    var290++;
                                }
                            case 5:
                                var297 = var233;
                                var233++;
                                dyn3 = objects3[var297 + 2];
                                var59 = dyn3;
                                if (var240.listener != null) {
                                    var240.listener.event(var240, var59);
                                }
                                var303 = 0;
                                while (var303 < listeners2.length) {
                                    listeners2[var303].event(var240, var59);
                                    var303++;
                                }
                        }
                    }
                    var233 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.basePos = new tool.CPoint(this.cx, this.cy);
        return;
    };
        atk7.dynOnCharging = function(r: Float) {
        var var5: Float = this.basePos.cx * 24;
        var newFootX: Int = Std.int(var5 + (this.wallPos[this.pickedWallIdx].cx * 24 - var5) * r);
        var var31: Float = this.basePos.cy * 24;
        var newFootY: Int = Std.int(var31 + ((this.wallPos[this.pickedWallIdx].cy + cast(this.fireBallInf.props.height, Float)) * 24.0 - var31) * r);
        this.setPosPixel(newFootX, newFootY);
    };
        atk7.dynOnExecute = function(_arg: Float) {
        var var22: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var97: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var107: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var138: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get3: Array<Dynamic>;
        var var40: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var220: Int;
        var dyn: Dynamic;
        var var223: Int;
        var dyn2: Dynamic;
        var var227: spine.AnimationState.TrackEntry;
        var var231: Int;
        var var239: Int;
        var var248: Int;
        var var256: Int;
        var var266: Int;
        var var277: Int;
        var var284: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var290: Int;
        var objects2: Array<Dynamic>;
        var cdInst: tool.Cooldown.CdInst;
        var var57: Null<Float>;
        var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
        if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = arg0Sprite.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkFireball");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkFireball");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var69: Bool = true;
            if (animState.tracks.length > 0) {
                var22 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    animState.tracks[0] = var22.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var22);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var22);
                    queue3.AnimationState_this.animationsChanged = true;
                    var97 = var22.next;
                    while (var97 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var97);
                        var97 = var97.next;
                    }
                    var22.next = null;
                    var22 = var22.mixingFrom;
                    var69 = false;
                } else {
                    var107 = var22.next;
                    while (var107 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var107);
                        var107 = var107.next;
                    }
                    var22.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var22 == null) {
                var138 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var22.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get3 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var40 = defaultMix2;
                if (get3 != null) {
                    length3 = get3.length;
                    for (var153 in 0...length3) {
                        var41 = get3[var153];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var138 = var40;
            }
            obtain2.mixDuration = var138;
            if (animState.tracks.length > 0) {
                var43 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            animState.tracks[0] = obtain2;
            if (var43 != null) {
                if (var69) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var43);
                }
                obtain2.mixingFrom = var43;
                obtain2.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation2 = var43.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var220 = 0;
                while (var220 < objects3.length) {
                    dyn = objects3[var220];
                    var223 = cast(dyn, Int);
                    dyn2 = objects3[var220 + 1];
                    var227 = dyn2;
                    if (true) {
                        switch (var223) {
                            case 0:
                                if (var227.listener != null) {
                                    var227.listener.start(var227);
                                }
                                var231 = 0;
                                while (var231 < listeners2.length) {
                                    listeners2[var231].start(var227);
                                    var231++;
                                }
                            case 1:
                                if (var227.listener != null) {
                                    var227.listener.interrupt(var227);
                                }
                                var239 = 0;
                                while (var239 < listeners2.length) {
                                    listeners2[var239].interrupt(var227);
                                    var239++;
                                }
                            case 2:
                                if (var227.listener != null) {
                                    var227.listener.end(var227);
                                }
                                var248 = 0;
                                while (var248 < listeners2.length) {
                                    listeners2[var248].end(var227);
                                    var248++;
                                }
                                if (var227.listener != null) {
                                    var227.listener.dispose(var227);
                                }
                                var256 = 0;
                                while (var256 < listeners2.length) {
                                    listeners2[var256].dispose(var227);
                                    var256++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var227);
                            case 3:
                                if (var227.listener != null) {
                                    var227.listener.dispose(var227);
                                }
                                var266 = 0;
                                while (var266 < listeners2.length) {
                                    listeners2[var266].dispose(var227);
                                    var266++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var227);
                            case 4:
                                if (var227.listener != null) {
                                    var227.listener.complete(var227);
                                }
                                var277 = 0;
                                while (var277 < listeners2.length) {
                                    listeners2[var277].complete(var227);
                                    var277++;
                                }
                            case 5:
                                var284 = var220;
                                var220++;
                                dyn3 = objects3[var284 + 2];
                                var52 = dyn3;
                                if (var227.listener != null) {
                                    var227.listener.event(var227, var52);
                                }
                                var290 = 0;
                                while (var290 < listeners2.length) {
                                    listeners2[var290].event(var227, var52);
                                    var290++;
                                }
                        }
                    }
                    var220 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.cancelVelocities();
        this.frict = 1.0;
        var propsSpeed: Null<Float> = this.fireBallInf.props.speed;
        var wallDir: Int = this.get_wallDir();
        this.dx = cast(propsSpeed, Float) * wallDir;
        var arg0Cd: tool.Cooldown = this.cd;
        var var314: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1637875712);
        if (get2 == null || !(var314 < get2.frames) || !false) {
            if (var314 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var314;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1637875712, var314);
                    arg0Cd.fastCheck.set(1637875712, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0Head: en.mob.boss.dooku.DookuHead = this.head;
        var var334: String = (this.dir == 1 ? "dookuHeadRightDownOpen" : "dookuHeadLeftDownOpen");
        var arg0IsOnFireballTravel: (Void -> Bool) = this.isOnFireballTravel;
        if (this.dir == 1) {
            var57 = cast 65;
        } else {
            var57 = cast 115;
        }
        arg0Head.setAndlockSpr(var334, arg0IsOnFireballTravel, var57);
    };
        this.kindleInf = super.getOldSkillInfos("kindleFire");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(this.kindleInf);
        atk8.addSurroundingCircle(this.kindleInf.radius);
        atk8.dynOnChargeStart = function() {
        var var23: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var94: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var104: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var135: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var41: Float;
        var length6: Int;
        var var42: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var217: Int;
        var dyn4: Dynamic;
        var var220: Int;
        var dyn5: Dynamic;
        var var224: spine.AnimationState.TrackEntry;
        var var228: Int;
        var var236: Int;
        var var245: Int;
        var var253: Int;
        var var263: Int;
        var var274: Int;
        var var281: Int;
        var dyn6: Dynamic;
        var var53: spine.Event;
        var var287: Int;
        var objects4: Array<Dynamic>;
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        var arg0Sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (arg0Sprite2.dooku.cd == null || !arg0Sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = arg0Sprite2.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("atkKindleFireLoad");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkKindleFireLoad");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var66: Bool = true;
            if (animState2.tracks.length > 0) {
                var23 = animState2.tracks[0];
            } else {
                tracks4 = animState2.tracks;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var23.mixingFrom;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var23);
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var23);
                    queue10.AnimationState_this.animationsChanged = true;
                    var94 = var23.next;
                    while (var94 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(var94);
                        var94 = var94.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var66 = false;
                } else {
                    var104 = var23.next;
                    while (var104 != null) {
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var104);
                        var104 = var104.next;
                    }
                    var23.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            if (var23 == null) {
                var135 = 0.0;
            } else {
                data3 = animState2.data;
                animation3 = var23.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                defaultMix3 = data3.defaultMix;
                get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var41 = defaultMix3;
                if (get3 != null) {
                    length6 = get3.length;
                    for (var150 in 0...length6) {
                        var42 = get3[var150];
                        if ((var42.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var41 = cast(var42.value, Float);
                            break;
                        }
                    }
                }
                var135 = var41;
            }
            obtain3.mixDuration = var135;
            if (animState2.tracks.length > 0) {
                var44 = animState2.tracks[0];
            } else {
                tracks5 = animState2.tracks;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var44 != null) {
                if (var66) {
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var44);
                }
                obtain3.mixingFrom = var44;
                obtain3.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation3 = var44.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                objects5 = queue15.objects;
                listeners3 = queue15.AnimationState_this.listeners;
                var217 = 0;
                while (var217 < objects5.length) {
                    dyn4 = objects5[var217];
                    var220 = cast(dyn4, Int);
                    dyn5 = objects5[var217 + 1];
                    var224 = dyn5;
                    if (true) {
                        switch (var220) {
                            case 0:
                                if (var224.listener != null) {
                                    var224.listener.start(var224);
                                }
                                var228 = 0;
                                while (var228 < listeners3.length) {
                                    listeners3[var228].start(var224);
                                    var228++;
                                }
                            case 1:
                                if (var224.listener != null) {
                                    var224.listener.interrupt(var224);
                                }
                                var236 = 0;
                                while (var236 < listeners3.length) {
                                    listeners3[var236].interrupt(var224);
                                    var236++;
                                }
                            case 2:
                                if (var224.listener != null) {
                                    var224.listener.end(var224);
                                }
                                var245 = 0;
                                while (var245 < listeners3.length) {
                                    listeners3[var245].end(var224);
                                    var245++;
                                }
                                if (var224.listener != null) {
                                    var224.listener.dispose(var224);
                                }
                                var253 = 0;
                                while (var253 < listeners3.length) {
                                    listeners3[var253].dispose(var224);
                                    var253++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var224);
                            case 3:
                                if (var224.listener != null) {
                                    var224.listener.dispose(var224);
                                }
                                var263 = 0;
                                while (var263 < listeners3.length) {
                                    listeners3[var263].dispose(var224);
                                    var263++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var224);
                            case 4:
                                if (var224.listener != null) {
                                    var224.listener.complete(var224);
                                }
                                var274 = 0;
                                while (var274 < listeners3.length) {
                                    listeners3[var274].complete(var224);
                                    var274++;
                                }
                            case 5:
                                var281 = var217;
                                var217++;
                                dyn6 = objects5[var281 + 2];
                                var53 = dyn6;
                                if (var224.listener != null) {
                                    var224.listener.event(var224, var53);
                                }
                                var287 = 0;
                                while (var287 < listeners3.length) {
                                    listeners3[var287].event(var224, var53);
                                    var287++;
                                }
                        }
                    }
                    var217 += 2;
                }
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        this.fireCount = Std.int(cast(this.kindleInf.props.count, Int) * this.bossRushModifiers.firepillarCountMul);
        this.onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var88: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var98: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var129: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var42: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var queue15: Int;
        var dyn: Dynamic;
        var objects5: Int;
        var dyn2: Dynamic;
        var var218: spine.AnimationState.TrackEntry;
        var var222: Int;
        var var230: Int;
        var var239: Int;
        var var247: Int;
        var var257: Int;
        var var268: Int;
        var var275: Int;
        var dyn3: Dynamic;
        var var51: spine.Event;
        var var281: Int;
        var objects2: Array<Dynamic>;
        var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
        if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = arg0Sprite.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkKindleFireLoop");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkKindleFireLoop");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var60: Bool = true;
            if (animState.tracks.length > 0) {
                var21 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState.tracks[0] = var21.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var21);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var21);
                    queue3.AnimationState_this.animationsChanged = true;
                    var88 = var21.next;
                    while (var88 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var88);
                        var88 = var88.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var60 = false;
                } else {
                    var98 = var21.next;
                    while (var98 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var98);
                        var98 = var98.next;
                    }
                    var21.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var21 == null) {
                var129 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var21.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var39 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var144 in 0...length3) {
                        var40 = get2[var144];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var129 = var39;
            }
            obtain2.mixDuration = var129;
            if (animState.tracks.length > 0) {
                var42 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var42 = null;
            }
            animState.tracks[0] = obtain2;
            if (var42 != null) {
                if (var60) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var42);
                }
                obtain2.mixingFrom = var42;
                obtain2.mixTime = 0.0;
                if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                }
                timelinesRotation2 = var42.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                queue15 = 0;
                while (queue15 < objects3.length) {
                    dyn = objects3[queue15];
                    objects5 = cast(dyn, Int);
                    dyn2 = objects3[queue15 + 1];
                    var218 = dyn2;
                    if (true) {
                        switch (objects5) {
                            case 0:
                                if (var218.listener != null) {
                                    var218.listener.start(var218);
                                }
                                var222 = 0;
                                while (var222 < listeners2.length) {
                                    listeners2[var222].start(var218);
                                    var222++;
                                }
                            case 1:
                                if (var218.listener != null) {
                                    var218.listener.interrupt(var218);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].interrupt(var218);
                                    var230++;
                                }
                            case 2:
                                if (var218.listener != null) {
                                    var218.listener.end(var218);
                                }
                                var239 = 0;
                                while (var239 < listeners2.length) {
                                    listeners2[var239].end(var218);
                                    var239++;
                                }
                                if (var218.listener != null) {
                                    var218.listener.dispose(var218);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].dispose(var218);
                                    var247++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var218);
                            case 3:
                                if (var218.listener != null) {
                                    var218.listener.dispose(var218);
                                }
                                var257 = 0;
                                while (var257 < listeners2.length) {
                                    listeners2[var257].dispose(var218);
                                    var257++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var218);
                            case 4:
                                if (var218.listener != null) {
                                    var218.listener.complete(var218);
                                }
                                var268 = 0;
                                while (var268 < listeners2.length) {
                                    listeners2[var268].complete(var218);
                                    var268++;
                                }
                            case 5:
                                var275 = queue15;
                                queue15++;
                                dyn3 = objects3[var275 + 2];
                                var51 = dyn3;
                                if (var218.listener != null) {
                                    var218.listener.event(var218, var51);
                                }
                                var281 = 0;
                                while (var281 < listeners2.length) {
                                    listeners2[var281].event(var218, var51);
                                    var281++;
                                }
                        }
                    }
                    queue15 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.createFirePillar();
        this.onLastAnimEnd = null;
        };
    };
        inf = super.getOldSkillInfos("batVolley");
        atk8 = super.createOldMobSkill(inf);
        atk8.ignoreInterrupt = true;
        var propsCount2: Int = cast(inf.props.count, Int);
        var var31: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            var31[propsCount2 - 1] = cast(null, Int);
        }
        this.batVolleySpawnOrder = var31;
        var propsCount3: Null<Int> = inf.props.count;
        for (i in 0...cast(propsCount3, Int)) {
            this.batVolleySpawnOrder[i] = i;
        }
        atk8.addSurroundingCircle(inf.radius);
        atk8.chargeMul = this.get_diffReduc();
        atk8.dynOnChargeStart = () -> {
        var animState: spine.AnimationState;
        var findAnimation2: spine.Animation;
        var var91: Bool;
        var var32: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var121: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var131: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var obtain2: spine.AnimationState.TrackEntry;
        var var162: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var49: Float;
        var length3: Int;
        var var50: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var52: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var queue7: spine.AnimationState.EventQueue;
        var queue8: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var244: Int;
        var dyn: Dynamic;
        var var247: Int;
        var dyn2: Dynamic;
        var var251: spine.AnimationState.TrackEntry;
        var var255: Int;
        var var263: Int;
        var var272: Int;
        var var280: Int;
        var var290: Int;
        var var301: Int;
        var var308: Int;
        var dyn3: Dynamic;
        var var61: spine.Event;
        var var314: Int;
        var objects2: Array<Dynamic>;
        var animState2: spine.AnimationState;
        var findAnimation3: spine.Animation;
        var var346: Bool;
        var var353: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var390: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var402: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var obtain3: spine.AnimationState.TrackEntry;
        var var434: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var449: Float;
        var length6: Int;
        var var454: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var468: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var queue14: spine.AnimationState.EventQueue;
        var queue15: spine.AnimationState.EventQueue;
        var objects4: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var528: Int;
        var dyn4: Dynamic;
        var var531: Int;
        var dyn5: Dynamic;
        var var535: spine.AnimationState.TrackEntry;
        var var540: Int;
        var var549: Int;
        var var558: Int;
        var var566: Int;
        var var577: Int;
        var var588: Int;
        var var595: Int;
        var dyn6: Dynamic;
        var var599: spine.Event;
        var var602: Int;
        var objects5: Array<Dynamic>;
        atk8.playChargeSfx(null, null);
        var rseed2: Rand = this.rseed;
        var var66: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var66;
        var var69: Int = ((Std.int(var66) & 1073741823) : Int) % 2;
        this.batPickedDir = var69 * 2 - 1;
        this.head.visible = false;
        if (this.batPickedDir * this.dir == 1) {
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                animState = sprite2.anim.state;
                findAnimation2 = animState.data.skeletonData.findAnimation("atkBatSwarmRight");
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkBatSwarmRight");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var91 = true;
                if (animState.tracks.length > 0) {
                    var32 = animState.tracks[0];
                } else {
                    tracks2 = animState.tracks;
                    length2 = tracks2.length;
                    if (length2 > 1) {
                        tracks2.splice(1, 1 - length2);
                    } else {
                        if (length2 < 1) {
                            tracks2[1 - 1] = null;
                        }
                    }
                    var32 = null;
                }
                if (var32 != null) {
                    if (var32.nextTrackLast == -1.0) {
                        animState.tracks[0] = var32.mixingFrom;
                        queue2 = animState.queue;
                        queue2.objects.push(1);
                        queue2.objects.push(var32);
                        queue3 = animState.queue;
                        queue3.objects.push(2);
                        queue3.objects.push(var32);
                        queue3.AnimationState_this.animationsChanged = true;
                        var121 = var32.next;
                        while (var121 != null) {
                            queue4 = animState.queue;
                            queue4.objects.push(3);
                            queue4.objects.push(var121);
                            var121 = var121.next;
                        }
                        var32.next = null;
                        var32 = var32.mixingFrom;
                        var91 = false;
                    } else {
                        var131 = var32.next;
                        while (var131 != null) {
                            queue5 = animState.queue;
                            queue5.objects.push(3);
                            queue5.objects.push(var131);
                            var131 = var131.next;
                        }
                        var32.next = null;
                    }
                }
                obtain2 = animState.trackEntryPool.obtain();
                obtain2.trackIndex = 0;
                obtain2.animation = findAnimation2;
                obtain2.loop = false;
                obtain2.eventThreshold = 0.0;
                obtain2.attachmentThreshold = 0.0;
                obtain2.drawOrderThreshold = 0.0;
                obtain2.animationStart = 0.0;
                obtain2.animationEnd = findAnimation2.getDuration();
                obtain2.animationLast = -1.0;
                obtain2.nextAnimationLast = -1.0;
                obtain2.delay = 0.0;
                obtain2.trackTime = 0.0;
                obtain2.trackLast = -1.0;
                obtain2.nextTrackLast = -1.0;
                obtain2.trackEnd = 999999999.0;
                obtain2.timeScale = 1.0;
                obtain2.alpha = 1.0;
                obtain2.interruptAlpha = 1.0;
                obtain2.mixTime = 0.0;
                if (var32 == null) {
                    var162 = 0.0;
                } else {
                    data2 = animState.data;
                    animation2 = var32.animation;
                    if (animation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data2.tempAnimationStateDataKey.a1 = animation2;
                    data2.tempAnimationStateDataKey.a2 = findAnimation2;
                    tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                    defaultMix2 = data2.defaultMix;
                    get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                    var49 = defaultMix2;
                    if (get2 != null) {
                        length3 = get2.length;
                        for (var177 in 0...length3) {
                            var50 = get2[var177];
                            if ((var50.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                                var49 = cast(var50.value, Float);
                                break;
                            }
                        }
                    }
                    var162 = var49;
                }
                obtain2.mixDuration = var162;
                if (animState.tracks.length > 0) {
                    var52 = animState.tracks[0];
                } else {
                    tracks3 = animState.tracks;
                    length4 = tracks3.length;
                    if (length4 > 1) {
                        tracks3.splice(1, 1 - length4);
                    } else {
                        if (length4 < 1) {
                            tracks3[1 - 1] = null;
                        }
                    }
                    var52 = null;
                }
                animState.tracks[0] = obtain2;
                if (var52 != null) {
                    if (var91) {
                        queue6 = animState.queue;
                        queue6.objects.push(1);
                        queue6.objects.push(var52);
                    }
                    obtain2.mixingFrom = var52;
                    obtain2.mixTime = 0.0;
                    if (var52.mixingFrom != null && var52.mixDuration > 0.0) {
                        obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var52.mixTime / var52.mixDuration)));
                    }
                    timelinesRotation2 = var52.timelinesRotation;
                    (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
                }
                queue7 = animState.queue;
                queue7.objects.push(0);
                queue7.objects.push(obtain2);
                queue7.AnimationState_this.animationsChanged = true;
                queue8 = animState.queue;
                if (!queue8.drainDisabled) {
                    queue8.drainDisabled = true;
                    objects3 = queue8.objects;
                    listeners2 = queue8.AnimationState_this.listeners;
                    var244 = 0;
                    while (var244 < objects3.length) {
                        dyn = objects3[var244];
                        var247 = cast(dyn, Int);
                        dyn2 = objects3[var244 + 1];
                        var251 = dyn2;
                        if (true) {
                            switch (var247) {
                                case 0:
                                    if (var251.listener != null) {
                                        var251.listener.start(var251);
                                    }
                                    var255 = 0;
                                    while (var255 < listeners2.length) {
                                        listeners2[var255].start(var251);
                                        var255++;
                                    }
                                case 1:
                                    if (var251.listener != null) {
                                        var251.listener.interrupt(var251);
                                    }
                                    var263 = 0;
                                    while (var263 < listeners2.length) {
                                        listeners2[var263].interrupt(var251);
                                        var263++;
                                    }
                                case 2:
                                    if (var251.listener != null) {
                                        var251.listener.end(var251);
                                    }
                                    var272 = 0;
                                    while (var272 < listeners2.length) {
                                        listeners2[var272].end(var251);
                                        var272++;
                                    }
                                    if (var251.listener != null) {
                                        var251.listener.dispose(var251);
                                    }
                                    var280 = 0;
                                    while (var280 < listeners2.length) {
                                        listeners2[var280].dispose(var251);
                                        var280++;
                                    }
                                    queue8.AnimationState_this.trackEntryPool.free(var251);
                                case 3:
                                    if (var251.listener != null) {
                                        var251.listener.dispose(var251);
                                    }
                                    var290 = 0;
                                    while (var290 < listeners2.length) {
                                        listeners2[var290].dispose(var251);
                                        var290++;
                                    }
                                    queue8.AnimationState_this.trackEntryPool.free(var251);
                                case 4:
                                    if (var251.listener != null) {
                                        var251.listener.complete(var251);
                                    }
                                    var301 = 0;
                                    while (var301 < listeners2.length) {
                                        listeners2[var301].complete(var251);
                                        var301++;
                                    }
                                case 5:
                                    var308 = var244;
                                    var244++;
                                    dyn3 = objects3[var308 + 2];
                                    var61 = dyn3;
                                    if (var251.listener != null) {
                                        var251.listener.event(var251, var61);
                                    }
                                    var314 = 0;
                                    while (var314 < listeners2.length) {
                                        listeners2[var314].event(var251, var61);
                                        var314++;
                                    }
                            }
                        }
                        var244 += 2;
                    }
                    objects2 = queue8.objects;
                    objects2.splice(0, objects2.length);
                    queue8.drainDisabled = false;
                }
            }
        } else {
            var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                animState2 = sprite3.anim.state;
                findAnimation3 = animState2.data.skeletonData.findAnimation("atkBatSwarmLeft");
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkBatSwarmLeft");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var346 = true;
                if (animState2.tracks.length > 0) {
                    var353 = animState2.tracks[0];
                } else {
                    tracks4 = animState2.tracks;
                    length5 = tracks4.length;
                    if (length5 > 1) {
                        tracks4.splice(1, 1 - length5);
                    } else {
                        if (length5 < 1) {
                            tracks4[1 - 1] = null;
                        }
                    }
                    var353 = null;
                }
                if (var353 != null) {
                    if (var353.nextTrackLast == -1.0) {
                        animState2.tracks[0] = var353.mixingFrom;
                        queue9 = animState2.queue;
                        queue9.objects.push(1);
                        queue9.objects.push(var353);
                        queue10 = animState2.queue;
                        queue10.objects.push(2);
                        queue10.objects.push(var353);
                        queue10.AnimationState_this.animationsChanged = true;
                        var390 = var353.next;
                        while (var390 != null) {
                            queue11 = animState2.queue;
                            queue11.objects.push(3);
                            queue11.objects.push(var390);
                            var390 = var390.next;
                        }
                        var353.next = null;
                        var353 = var353.mixingFrom;
                        var346 = false;
                    } else {
                        var402 = var353.next;
                        while (var402 != null) {
                            queue12 = animState2.queue;
                            queue12.objects.push(3);
                            queue12.objects.push(var402);
                            var402 = var402.next;
                        }
                        var353.next = null;
                    }
                }
                obtain3 = animState2.trackEntryPool.obtain();
                obtain3.trackIndex = 0;
                obtain3.animation = findAnimation3;
                obtain3.loop = false;
                obtain3.eventThreshold = 0.0;
                obtain3.attachmentThreshold = 0.0;
                obtain3.drawOrderThreshold = 0.0;
                obtain3.animationStart = 0.0;
                obtain3.animationEnd = findAnimation3.getDuration();
                obtain3.animationLast = -1.0;
                obtain3.nextAnimationLast = -1.0;
                obtain3.delay = 0.0;
                obtain3.trackTime = 0.0;
                obtain3.trackLast = -1.0;
                obtain3.nextTrackLast = -1.0;
                obtain3.trackEnd = 999999999.0;
                obtain3.timeScale = 1.0;
                obtain3.alpha = 1.0;
                obtain3.interruptAlpha = 1.0;
                obtain3.mixTime = 0.0;
                if (var353 == null) {
                    var434 = 0.0;
                } else {
                    data3 = animState2.data;
                    animation3 = var353.animation;
                    if (animation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data3.tempAnimationStateDataKey.a1 = animation3;
                    data3.tempAnimationStateDataKey.a2 = findAnimation3;
                    tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                    defaultMix3 = data3.defaultMix;
                    get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                    var449 = defaultMix3;
                    if (get3 != null) {
                        length6 = get3.length;
                        for (var452 in 0...length6) {
                            var454 = get3[var452];
                            if ((var454.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                var449 = cast(var454.value, Float);
                                break;
                            }
                        }
                    }
                    var434 = var449;
                }
                obtain3.mixDuration = var434;
                if (animState2.tracks.length > 0) {
                    var468 = animState2.tracks[0];
                } else {
                    tracks5 = animState2.tracks;
                    length7 = tracks5.length;
                    if (length7 > 1) {
                        tracks5.splice(1, 1 - length7);
                    } else {
                        if (length7 < 1) {
                            tracks5[1 - 1] = null;
                        }
                    }
                    var468 = null;
                }
                animState2.tracks[0] = obtain3;
                if (var468 != null) {
                    if (var346) {
                        queue13 = animState2.queue;
                        queue13.objects.push(1);
                        queue13.objects.push(var468);
                    }
                    obtain3.mixingFrom = var468;
                    obtain3.mixTime = 0.0;
                    if (var468.mixingFrom != null && var468.mixDuration > 0.0) {
                        obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var468.mixTime / var468.mixDuration)));
                    }
                    timelinesRotation3 = var468.timelinesRotation;
                    (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
                }
                queue14 = animState2.queue;
                queue14.objects.push(0);
                queue14.objects.push(obtain3);
                queue14.AnimationState_this.animationsChanged = true;
                queue15 = animState2.queue;
                if (!queue15.drainDisabled) {
                    queue15.drainDisabled = true;
                    objects4 = queue15.objects;
                    listeners3 = queue15.AnimationState_this.listeners;
                    var528 = 0;
                    while (var528 < objects4.length) {
                        dyn4 = objects4[var528];
                        var531 = cast(dyn4, Int);
                        dyn5 = objects4[var528 + 1];
                        var535 = dyn5;
                        if (true) {
                            switch (var531) {
                                case 0:
                                    if (var535.listener != null) {
                                        var535.listener.start(var535);
                                    }
                                    var540 = 0;
                                    while (var540 < listeners3.length) {
                                        listeners3[var540].start(var535);
                                        var540++;
                                    }
                                case 1:
                                    if (var535.listener != null) {
                                        var535.listener.interrupt(var535);
                                    }
                                    var549 = 0;
                                    while (var549 < listeners3.length) {
                                        listeners3[var549].interrupt(var535);
                                        var549++;
                                    }
                                case 2:
                                    if (var535.listener != null) {
                                        var535.listener.end(var535);
                                    }
                                    var558 = 0;
                                    while (var558 < listeners3.length) {
                                        listeners3[var558].end(var535);
                                        var558++;
                                    }
                                    if (var535.listener != null) {
                                        var535.listener.dispose(var535);
                                    }
                                    var566 = 0;
                                    while (var566 < listeners3.length) {
                                        listeners3[var566].dispose(var535);
                                        var566++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var535);
                                case 3:
                                    if (var535.listener != null) {
                                        var535.listener.dispose(var535);
                                    }
                                    var577 = 0;
                                    while (var577 < listeners3.length) {
                                        listeners3[var577].dispose(var535);
                                        var577++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var535);
                                case 4:
                                    if (var535.listener != null) {
                                        var535.listener.complete(var535);
                                    }
                                    var588 = 0;
                                    while (var588 < listeners3.length) {
                                        listeners3[var588].complete(var535);
                                        var588++;
                                    }
                                case 5:
                                    var595 = var528;
                                    var528++;
                                    dyn6 = objects4[var595 + 2];
                                    var599 = dyn6;
                                    if (var535.listener != null) {
                                        var535.listener.event(var535, var599);
                                    }
                                    var602 = 0;
                                    while (var602 < listeners3.length) {
                                        listeners3[var602].event(var535, var599);
                                        var602++;
                                    }
                            }
                        }
                        var528 += 2;
                    }
                    objects5 = queue15.objects;
                    objects5.splice(0, objects5.length);
                    queue15.drainDisabled = false;
                }
            }
        }
        this.sprite.lerpGlowColorTo(11982760, 3700253);
        return;
    };
        atk8.dynOnExecute = function(__lam0: Float): Void { __anon_29335(__ClosureCtx_14697.Ctx(this, inf, atk8), __lam0); };
        this.grabInf = super.getOldSkillInfos("grab");
        var atk9: tool.skill.OldMobSkill = super.createOldMobSkill(this.grabInf);
        atk9.addSurroundingCircle(this.grabInf.radius);
        var announced4: Array<Bool> = [false];
        atk9.chargeMul = this.get_diffReduc();
        atk9.dynOnChargeStart = () -> {
        var var27: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var98: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var108: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var139: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var45: Float;
        var length3: Int;
        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var48: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var221: Int;
        var dyn: Dynamic;
        var var224: Int;
        var dyn2: Dynamic;
        var var228: spine.AnimationState.TrackEntry;
        var var232: Int;
        var var240: Int;
        var var249: Int;
        var var257: Int;
        var var267: Int;
        var var278: Int;
        var var285: Int;
        var dyn3: Dynamic;
        var var57: spine.Event;
        var var291: Int;
        var objects2: Array<Dynamic>;
        atk9.playChargeSfx(null, null);
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkGrabLoad");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabLoad");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var70: Bool = true;
            if (animState.tracks.length > 0) {
                var27 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var27 = null;
            }
            if (var27 != null) {
                if (var27.nextTrackLast == -1.0) {
                    animState.tracks[0] = var27.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var27);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var27);
                    queue3.AnimationState_this.animationsChanged = true;
                    var98 = var27.next;
                    while (var98 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var98);
                        var98 = var98.next;
                    }
                    var27.next = null;
                    var27 = var27.mixingFrom;
                    var70 = false;
                } else {
                    var108 = var27.next;
                    while (var108 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var108);
                        var108 = var108.next;
                    }
                    var27.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var27 == null) {
                var139 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var27.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var45 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var154 in 0...length3) {
                        var46 = get2[var154];
                        if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var45 = cast(var46.value, Float);
                            break;
                        }
                    }
                }
                var139 = var45;
            }
            obtain2.mixDuration = var139;
            if (animState.tracks.length > 0) {
                var48 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var48 = null;
            }
            animState.tracks[0] = obtain2;
            if (var48 != null) {
                if (var70) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var48);
                }
                obtain2.mixingFrom = var48;
                obtain2.mixTime = 0.0;
                if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
                }
                timelinesRotation2 = var48.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var221 = 0;
                while (var221 < objects3.length) {
                    dyn = objects3[var221];
                    var224 = cast(dyn, Int);
                    dyn2 = objects3[var221 + 1];
                    var228 = dyn2;
                    if (true) {
                        switch (var224) {
                            case 0:
                                if (var228.listener != null) {
                                    var228.listener.start(var228);
                                }
                                var232 = 0;
                                while (var232 < listeners2.length) {
                                    listeners2[var232].start(var228);
                                    var232++;
                                }
                            case 1:
                                if (var228.listener != null) {
                                    var228.listener.interrupt(var228);
                                }
                                var240 = 0;
                                while (var240 < listeners2.length) {
                                    listeners2[var240].interrupt(var228);
                                    var240++;
                                }
                            case 2:
                                if (var228.listener != null) {
                                    var228.listener.end(var228);
                                }
                                var249 = 0;
                                while (var249 < listeners2.length) {
                                    listeners2[var249].end(var228);
                                    var249++;
                                }
                                if (var228.listener != null) {
                                    var228.listener.dispose(var228);
                                }
                                var257 = 0;
                                while (var257 < listeners2.length) {
                                    listeners2[var257].dispose(var228);
                                    var257++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var228);
                            case 3:
                                if (var228.listener != null) {
                                    var228.listener.dispose(var228);
                                }
                                var267 = 0;
                                while (var267 < listeners2.length) {
                                    listeners2[var267].dispose(var228);
                                    var267++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var228);
                            case 4:
                                if (var228.listener != null) {
                                    var228.listener.complete(var228);
                                }
                                var278 = 0;
                                while (var278 < listeners2.length) {
                                    listeners2[var278].complete(var228);
                                    var278++;
                                }
                            case 5:
                                var285 = var221;
                                var221++;
                                dyn3 = objects3[var285 + 2];
                                var57 = dyn3;
                                if (var228.listener != null) {
                                    var228.listener.event(var228, var57);
                                }
                                var291 = 0;
                                while (var291 < listeners2.length) {
                                    listeners2[var291].event(var228, var57);
                                    var291++;
                                }
                        }
                    }
                    var221 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.head.visible = false;
        this.basePos = new tool.CPoint(this.cx, this.cy);
        this.grabS = 0.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        var var317: Array<Dynamic> = announced4;
        var317[0] = false;
        return;
    };
        atk9.dynOnCharging = (atk) -> {
        var var17: Float;
        var var67: Float;
        var var92: Array<Dynamic>;
        var var6: Float = this.basePos.cx * 24;
        var gameHero: en.Hero = this._level.game.hero;
        var var12: Float = (gameHero.spr != null ? gameHero.spr.x : (gameHero.cx + gameHero.xr) * 24.0);
        var newFootX: Int = Std.int(var6 + (var12 - var6) * atk);
        var var46: Float = this.basePos.cy * 24;
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2.spr != null) {
            var17 = gameHero2.spr.y;
        } else {
            var17 = (gameHero2.cy + gameHero2.yr) * 24.0;
        }
        var newFootY: Int = Std.int(var46 + (var17 - var46) * atk);
        this.setPosPixel(newFootX, newFootY);
        var var22: Bool = announced4[0];
        if (!var22) {
            var chargeF2: Float = atk9.chargeF;
            if (chargeF2 > 0.0) {
                var67 = atk9.framesToSec(atk9.chargeF);
            } else {
                var67 = 0.0;
            }
            if (var67 <= 0.32) {
                this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, null);
                var92 = announced4;
                var92[0] = true;
            }
        }
        if (this._level.game.hero.cd.fastCheck.exists(264241152)) {
            atk9.interrupt();
        }
        return;
    };
        atk9.dynOnExecute = function(__lam0: Float): Void { __anon_29343(__ClosureCtx_14692.Ctx(this, atk9), __lam0); };
        atk9.dynOnInterrupt = function(_arg: Float) {
        var var24: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var93: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var103: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var134: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var42: Float;
        var length3: Int;
        var var43: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var45: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var216: Int;
        var dyn: Dynamic;
        var var219: Int;
        var dyn2: Dynamic;
        var var223: spine.AnimationState.TrackEntry;
        var var227: Int;
        var var235: Int;
        var var244: Int;
        var var252: Int;
        var var262: Int;
        var var273: Int;
        var var280: Int;
        var dyn3: Dynamic;
        var var54: spine.Event;
        var var286: Int;
        var objects2: Array<Dynamic>;
        this.onLastAnimEnd = null;
        this.head.visible = true;
        var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
        if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = arg0Sprite.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var65: Bool = true;
            if (animState.tracks.length > 0) {
                var24 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var24 = null;
            }
            if (var24 != null) {
                if (var24.nextTrackLast == -1.0) {
                    animState.tracks[0] = var24.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var24);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var24);
                    queue3.AnimationState_this.animationsChanged = true;
                    var93 = var24.next;
                    while (var93 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var93);
                        var93 = var93.next;
                    }
                    var24.next = null;
                    var24 = var24.mixingFrom;
                    var65 = false;
                } else {
                    var103 = var24.next;
                    while (var103 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var103);
                        var103 = var103.next;
                    }
                    var24.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var24 == null) {
                var134 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var24.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var42 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var149 in 0...length3) {
                        var43 = get2[var149];
                        if ((var43.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var42 = cast(var43.value, Float);
                            break;
                        }
                    }
                }
                var134 = var42;
            }
            obtain2.mixDuration = var134;
            if (animState.tracks.length > 0) {
                var45 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var45 = null;
            }
            animState.tracks[0] = obtain2;
            if (var45 != null) {
                if (var65) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var45);
                }
                obtain2.mixingFrom = var45;
                obtain2.mixTime = 0.0;
                if (var45.mixingFrom != null && var45.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var45.mixTime / var45.mixDuration)));
                }
                timelinesRotation2 = var45.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var216 = 0;
                while (var216 < objects3.length) {
                    dyn = objects3[var216];
                    var219 = cast(dyn, Int);
                    dyn2 = objects3[var216 + 1];
                    var223 = dyn2;
                    if (true) {
                        switch (var219) {
                            case 0:
                                if (var223.listener != null) {
                                    var223.listener.start(var223);
                                }
                                var227 = 0;
                                while (var227 < listeners2.length) {
                                    listeners2[var227].start(var223);
                                    var227++;
                                }
                            case 1:
                                if (var223.listener != null) {
                                    var223.listener.interrupt(var223);
                                }
                                var235 = 0;
                                while (var235 < listeners2.length) {
                                    listeners2[var235].interrupt(var223);
                                    var235++;
                                }
                            case 2:
                                if (var223.listener != null) {
                                    var223.listener.end(var223);
                                }
                                var244 = 0;
                                while (var244 < listeners2.length) {
                                    listeners2[var244].end(var223);
                                    var244++;
                                }
                                if (var223.listener != null) {
                                    var223.listener.dispose(var223);
                                }
                                var252 = 0;
                                while (var252 < listeners2.length) {
                                    listeners2[var252].dispose(var223);
                                    var252++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var223);
                            case 3:
                                if (var223.listener != null) {
                                    var223.listener.dispose(var223);
                                }
                                var262 = 0;
                                while (var262 < listeners2.length) {
                                    listeners2[var262].dispose(var223);
                                    var262++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var223);
                            case 4:
                                if (var223.listener != null) {
                                    var223.listener.complete(var223);
                                }
                                var273 = 0;
                                while (var273 < listeners2.length) {
                                    listeners2[var273].complete(var223);
                                    var273++;
                                }
                            case 5:
                                var280 = var216;
                                var216++;
                                dyn3 = objects3[var280 + 2];
                                var54 = dyn3;
                                if (var223.listener != null) {
                                    var223.listener.event(var223, var54);
                                }
                                var286 = 0;
                                while (var286 < listeners2.length) {
                                    listeners2[var286].event(var223, var54);
                                    var286++;
                                }
                        }
                    }
                    var216 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        this.resetAndWait(this.grabInf.lockAiAfter);
    };
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        var lowBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[0].cx, cy: this.aerialSpawnPos[0].cy + 3, dirX: 1, dirY: 0 };
        var lowBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[1].cx, cy: this.aerialSpawnPos[1].cy + 2, dirX: -1, dirY: 0 };
        this.bossRushModifiers.lowBatVolleys = [lowBatVolley0, lowBatVolley1];
        var highBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[0].cx, cy: this.aerialSpawnPos[0].cy, dirX: 1, dirY: 0 };
        var highBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[1].cx, cy: this.aerialSpawnPos[1].cy - 1, dirX: -1, dirY: 0 };
        this.bossRushModifiers.highBatVolleys = [highBatVolley0, highBatVolley1];
        var vertBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[0].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[0].get_floorY() - 25), dirX: 0, dirY: 1 };
        var vertBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[1].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[1].get_floorY() - 25), dirX: 0, dirY: 1 };
        var vertBatVolley2: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[2].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[2].get_floorY() - 25), dirX: 0, dirY: 1 };
        this.bossRushModifiers.vertBatVolleys = [vertBatVolley0, vertBatVolley1, vertBatVolley2];
        this.bossRushModifiers.batVolleyWaveDelay = 2.0;
        this.bossRushModifiers.batVolleyCountMul = 0.25;
        this.bossRushModifiers.batVolleyHeightMul = 0.3;
        this.bossRushModifiers.batVolleyDelayMul = 2.0;
        this.bossRushModifiers.laserDurationMul = 0.66;
        this.bossRushModifiers.laserSpeedMul = 3.0;
        this.bossRushModifiers.bigLaserPlatformDestroyDelay = 0.5;
        this.bossRushModifiers.bigLaserPlatformMoveMul = 2.0;
        this.bossRushModifiers.wallRocksCountMul = 1.4;
        this.bossRushModifiers.spawnMobMul = 2.0;
        this.bossRushModifiers.phaseAttackFireballMul = 2.0;
        this.bossRushModifiers.fireballDelayMul = 0.5;
        this.bossRushModifiers.firepillarCountMul = 1.75;
    }

    public function onAnimEnd(name: String): Void {
        if (this.onLastAnimEnd != null) {
            this.onLastAnimEnd();
        }
        if (name == "atkKindleFireLoop") {
            this.createFirePillar();
            this.fireCount--;
            if (this.fireCount > 0) {
                var sprite2: en.mob.boss.DookuBeastSpr;
                sprite2 = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite2.anim.state.setAnimationByName(0, "atkKindleFireLoop", false);
                }
            } else {
                this.fireCount = 0;
                var sprite3: en.mob.boss.DookuBeastSpr;
                sprite3 = this.sprite;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite3.anim.state.setAnimationByName(0, "atkKindleFireEnd", false);
                }
                this.onLastAnimEnd = function() {
        this.onLastAnimEnd = null;
        this.resetAndWait(this.kindleInf.lockAiAfter);
    };
            }
        }
        if (name == "hangTheTowerLoad") {
            var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                sprite4.anim.state.setAnimationByName(0, "hangTheTower", true);
            }
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkHangTower/fxAtk", (this.cx + this.xr) * 24.0 + this.dir * 7.45 * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + -55.199999999999996, this.dir, true, 120, null, null);
        }
        if (name == "hangTheTowerEnd") {
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                sprite5.anim.state.setAnimationByName(0, "idle", true);
            }
        }
        if (name == "introduction") {
            this.head.visible = true;
            var sprite6: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite6.dooku.cd == null || !sprite6.dooku.cd.fastCheck.exists(1629487104)) {
                sprite6.anim.state.setAnimationByName(0, "idle", true);
            }
        }
        if (name == "atkFireballEnd" || name == "atkKindleFireEnd") {
            var sprite7: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite7.dooku.cd == null || !sprite7.dooku.cd.fastCheck.exists(1629487104)) {
                sprite7.anim.state.setAnimationByName(0, "idle", true);
            }
            this.resetAndWait(this.fireBallInf.lockAiAfter);
        }
    }

    public function spawnTempPlatforms(): Void {
        for (m in this.combatRoom.markers) {
            var smallCustomId: String;
            smallCustomId = "PhasePfSmall";
            var medCustomId: String;
            medCustomId = "PhasePfMed";
            var largeCustomId: String;
            largeCustomId = "PhasePfLarge";
            if (this.bossRushModifiers.enabled) {
                var var16: String;
                var16 = smallCustomId + "Modified";
                smallCustomId = var16;
                var var44: String;
                var44 = medCustomId + "Modified";
                medCustomId = var44;
                largeCustomId = largeCustomId + "Modified";
            }
            var pfT: en.inter.DookuBreakableFloor;
            pfT = null;
            if (m.kind == "CustomSpot" && m.customId == smallCustomId) {
                var var19: pr.Level;
                var19 = this._level;
                var var52: Int;
                var52 = this.combatRoom.x + m.cx;
                var var55: Int;
                var55 = this.combatRoom.y + m.cy;
                var var21: Null<Int>;
                var21 = -18;
                var rseed2: Rand;
                rseed2 = this.rseed;
                var var59: Float;
                var59 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var59;
                var var27: Null<Float>;
                var27 = ((Std.int(var59) & 1073741823) : Int) % 10007 / 10007.0 * 0.6;
                if (var27 == null) {
                    var27 = cast 0;
                }
                if (var21 == null) {
                    var21 = 0;
                }
                var dookuBreakableFloor: en.inter.DookuBreakableFloor;
                dookuBreakableFloor = new en.inter.DookuBreakableFloor(var19, var52, var55, "platformTemporaryLittle", var21, var27);
                dookuBreakableFloor.init();
                pfT = dookuBreakableFloor;
            }
            if (m.kind == "CustomSpot" && m.customId == medCustomId) {
                var var75: pr.Level;
                var75 = this._level;
                var var79: Int;
                var79 = this.combatRoom.x + m.cx;
                var var83: Int;
                var83 = this.combatRoom.y + m.cy;
                var var85: Null<Int>;
                var85 = -20;
                var rseed3: Rand;
                rseed3 = this.rseed;
                var var91: Float;
                var91 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var91;
                var var103: Null<Float>;
                var103 = 0.6 + ((Std.int(var91) & 1073741823) : Int) % 10007 / 10007.0 * 0.7000000000000001;
                if (var103 == null) {
                    var103 = cast 0;
                }
                if (var85 == null) {
                    var85 = 0;
                }
                var dookuBreakableFloor2: en.inter.DookuBreakableFloor;
                dookuBreakableFloor2 = new en.inter.DookuBreakableFloor(var75, var79, var83, "platformTemporaryMedium", var85, var103);
                dookuBreakableFloor2.init();
                pfT = dookuBreakableFloor2;
            }
            if (m.kind == "CustomSpot" && m.customId == largeCustomId) {
                var var114: pr.Level;
                var114 = this._level;
                var var118: Int;
                var118 = this.combatRoom.x + m.cx;
                var var122: Int;
                var122 = this.combatRoom.y + m.cy;
                var var124: Null<Int>;
                var124 = -25;
                var rseed4: Rand;
                rseed4 = this.rseed;
                var var130: Float;
                var130 = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = var130;
                var var143: Null<Float>;
                var143 = 1.6 + ((Std.int(var130) & 1073741823) : Int) % 10007 / 10007.0 * 0.8999999999999999;
                if (var143 == null) {
                    var143 = cast 0;
                }
                if (var124 == null) {
                    var124 = 0;
                }
                var dookuBreakableFloor3: en.inter.DookuBreakableFloor;
                dookuBreakableFloor3 = new en.inter.DookuBreakableFloor(var114, var118, var122, "platformTemporaryBig", var124, var143);
                dookuBreakableFloor3.init();
                pfT = dookuBreakableFloor3;
                var pointer: Pointer;
                pointer = new Pointer(dookuBreakableFloor3, Lang.t.untranslated(""), -1.0, 4031942);
                pointer.killOnReach = true;
                pointer.closeDistCase = 2.0;
                pointer.areaOffsetX = (pfT.offsetX + pfT.cwid / 2.0) * 24.0 - 12.0;
                pointer.areaOffsetY = pfT.offsetY * 24;
            }
            if (pfT != null) {
                pfT.setDepth(Const.DP_FOREGROUND_FX);
                this.phasefloatingPlatforms.push(pfT);
            }
        }
        if (this.magmaBall != null) {
            var magmaBallCd: tool.Cooldown = this.magmaBall.cd;
            magmaBallCd._setF(1627389952, 0.5 * this.magmaBall.cd.baseFps, false);
        }
    }

    public function onMagmaBallHitBottom(bcx: Int, bcy: Int): Void {
        this.forcedNextAttack = en.mob.boss.DookuBeastAction.PhaseAttackEnd;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        var r: Int = 1080;
        var a: tool.Area = new tool.Area(r, null);
        a.setAbsolutePos(bcx * 24, bcy * 24);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var78: tool.Team = this._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            var var16: Bool;
            var e1: Entity;
            e1 = e.next();
            if (e1 != this && e1.life > 0) {
                if (!(e1.life > 0 && !e1.destroyed)) {
                    var16 = false;
                } else {
                    if (e1.useRectHitbox) {
                        var var24: Bool;
                        if (a.isCircle) {
                            var var81: Float;
                            if (a.relativeTo == null) {
                                var81 = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                var81 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var81 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (a.relativeTo == null) {
                                    var106 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
                                    var106 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = var106 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var24 = false;
                            }
                            var var29: Bool;
                            if (var24) {
                                var var134: Float;
                                if (a.relativeTo == null) {
                                    var134 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        var134 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
                                        var134 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = var134 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            if (var29) {
                                var var184: Float;
                                if (a.relativeTo == null) {
                                    var184 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        var184 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        var184 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = var184 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var16 = false;
                            }
                        } else {
                            var var239: Float;
                            if (a.relativeTo == null) {
                                var239 = a.x;
                            } else {
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                var239 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var239 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                var var262: Float;
                                if (a.relativeTo == null) {
                                    var262 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    var262 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = var262 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                            } else {
                                var24 = false;
                            }
                            var var331: Bool;
                            if (var24) {
                                var var285: Float;
                                if (a.relativeTo == null) {
                                    var285 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        var285 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        var285 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                var331 = var285 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                var331 = false;
                            }
                            if (var331) {
                                var var333: Float;
                                if (a.relativeTo == null) {
                                    var333 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        var333 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        var333 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = var333 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                var16 = false;
                            }
                        }
                    } else {
                        var var24: Bool;
                        if (a.isCircle) {
                            var var383: Float;
                            if (a.relativeTo == null) {
                                var383 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                var383 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var397: Float;
                            if (a.relativeTo == null) {
                                var397 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    var397 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    var397 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var var432: Float;
                            var432 = (e1.cx + e1.xr) * 24.0;
                            var var441: Float;
                            var441 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var16 = (var383 - var432) * (var383 - var432) + (var397 - var441) * (var397 - var441) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var468: Float;
                            if (a.relativeTo == null) {
                                var468 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                var468 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var468 - a.widPx * 0.5 - e1.radius * 0.75) {
                                var var495: Float;
                                if (a.relativeTo == null) {
                                    var495 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    var495 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = (e1.cx + e1.xr) * 24.0 < var495 + a.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var24 = false;
                            }
                            var var570: Bool;
                            if (var24) {
                                var var522: Float;
                                if (a.relativeTo == null) {
                                    var522 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        var522 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        var522 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                var570 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var522 - a.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var570 = false;
                            }
                            if (var570) {
                                var var573: Float;
                                if (a.relativeTo == null) {
                                    var573 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        var573 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
                                        aRelativeTo21 = a.relativeTo;
                                        var573 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var573 + a.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var16 = false;
                            }
                        }
                    }
                }
            } else {
                var16 = false;
            }
            if (var16 && super.isOpponent(e1)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.phaseAttackEndInf.power, null);
                atk.addTag(9);
                atk.addTag(7);
                atk.addTag(5);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        this.floatingPlatforms[0].killPf(cast 7, 0, true);
        this.floatingPlatforms[1].killPf(cast 0, 0, true);
        this.floatingPlatforms[2].killPf(cast 7, 0, true);
        var var646: Null<Float> = 0.35;
        var var40: Null<Float> = cast 2;
        if (var40 == null) {
            var40 = 0.1;
        }
        if (var646 == null) {
            var646 = 0.35;
        }
        this._level.fx.customMask(10092544, cast(var646, Float), 0.04, cast(var40, Float), cast(var40, Float) * 1.5, null);
        this._level.viewport.cancelShake();
        this._level.viewport.shakeS(2.0, 2.0, 2.0);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.7, 0.5);
        }
        this._level.fx.dookuGiantMagmaBallExplosion(this.sbDookuFx, this.lvlDisp.emitterSpot.x, this.lvlDisp.emitterSpot.y);
        if (Main.ME.options.lightFlashes) {
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.flashBangMask.spr.alpha;
            }, function(_setV: Dynamic): Void {
                this.flashBangMask.spr.alpha = cast(_setV, Float);
            }, this.flashBangMask.spr.alpha, 0.0, 800.0);
        }
        if (this.alertGradients.length > 0) {
            for (ag in this.alertGradients) {
                if (ag != null && ag.parent != null) {
                    ag.parent.removeChild(ag);
                }
            }
        }
        if (this.alertSmokes.length > 0) {
            for (as in this.alertSmokes) {
                if (as != null && as.parent != null) {
                    as.parent.removeChild(as);
                }
            }
        }
        for (pft in this.phasefloatingPlatforms) {
            if (pft.customId == "platformTemporaryBig") {
                this.delayer.addS("PhasePfLargeDestr", () -> {
        this._level.fx.wallFragmentExplosion(pft.get_pfCenterX(), pft.get_rFootY(), pft.get_rFootY() + 1.0, 1997013);
        this._level.fx.stoneExplosion(pft.get_pfCenterX(), pft.get_rFootY(), 48.0, 1841690, null, null);
        this._level.fx.shockwave(pft.get_pfCenterX(), pft.get_rFootY(), 48.0);
        pft.destroy();
        return;
    }, 0.5);
            } else {
                this._level.fx.wallFragmentExplosion(pft.get_pfCenterX(), pft.get_rFootY(), pft.get_rFootY() + 1.0, 1997013);
                this._level.fx.stoneExplosion(pft.get_pfCenterX(), pft.get_rFootY(), 48.0, 1841690, null, null);
                this._level.fx.shockwave(pft.get_pfCenterX(), pft.get_rFootY(), 48.0);
                pft.destroy();
            }
        }
        this.phasefloatingPlatforms = null;
        this.magmaBall.destroy();
        this.magmaBall = null;
        this.resetAndWait(this.phaseAttackInf.lockAiAfter);
    }

    public function resetScreenFlightPos(): Void {
        this.head.visible = true;
        super.removeAllAffects(5);
        this.isOnBg = false;
        super.cancelVelocities();
        this.frict = 0.3;
        super.disableAllPhysics(true);
        this.hei = 312.0;
        this.radius = 84.0;
    }

    public function createFirePillar(): Void {
        this.firePillarCount++;
        this._level.lAudio.playEvent(hxd.Res.load(this.kindleInf.sfxCharge).toSound(), null, null, null);
        if (this.bossRushModifiers.enabled && (this.firePillarCount : Int) % 3 == 0) {
            (new en.FirePillarHorizontal(this, "kindleFire", this._level.game.hero.cx, this._level.game.hero.cy, cast(this.kindleInf.props.height, Float), cast(this.kindleInf.props.width, Float), cast(this.kindleInf.props.delay, Float), null)).init();
        } else {
            var newPf: en.inter.DookuBreakableFloor = this.getPfOnXPos(this._level.game.hero.cx, false, true, cast 0);
            (new en.FirePillar(this, "kindleFire", this._level.game.hero.cx, this._level.game.hero.cy, cast(this.kindleInf.props.width, Float), cast(this.kindleInf.props.height, Float), cast(this.kindleInf.props.delay, Float), newPf)).init();
        }
    }

    public function createRock(x: Float, y: Float, vel: Float, dmg: Int, big: Bool = false): Void {
        if (this._level.game.hasCinematic() || this.life <= 0 || this.destroyed) {
            return;
        }
        this._level.fx.dookuGrabWall(this.getLeftHandX(true) + (this.dir == -1 ? 72 : 96) * -this.dir, this.getLeftHandY(), -this.dir);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
        atk.addTag(7);
        var bu: en.bu.DookuRock;
        if (big) {
            var dookuRockBig: en.bu.DookuRockBig = new en.bu.DookuRockBig(this, atk);
            dookuRockBig.init();
            bu = dookuRockBig;
        } else {
            var dookuRock: en.bu.DookuRock = new en.bu.DookuRock(this, atk);
            dookuRock.init();
            bu = dookuRock;
        }
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/purpleDLC_dookuBeast_wallRocks_release.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
        bu.initOrigin(x, y);
        var rseed2: Rand = this.rseed;
        var var55: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var55;
        bu.dy = -1.0 * (0.8 + ((Std.int(var55) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
        bu.dx = vel;
    }

    public function createFireBall(): Void {
        if (!this._level.game.hasCinematic() && this.life > 0 && !this.destroyed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.fireBallInf.power, null);
            var bu: en.bu.DookuBFireBall = new en.bu.DookuBFireBall(this, atk, this.head.targetAngle * 0.01745329238, cast(this.fireBallInf.props.move, Float), 10289152);
            bu.init();
            this._level.lAudio.playEventAt(hxd.Res.load(this.fireBallInf.sfxRelease).toSound(), this.get_headX(), this.get_headY(), null, null, null);
            bu.initOrigin(this.getJawX(), this.getJawY());
            bu.onBulletHit = (this_, e) -> {
        if (this_ == this.aTarget) {
            this._level.lAudio.playEvent(hxd.Res.load(this.fireBallInf.sfxHit).toSound(), null, null, null);
        } else {
            this._level.lAudio.playEventAt(hxd.Res.load(this.fireBallInf.sfxHit).toSound(), (bu.cx + bu.xr) * 24.0, (bu.cy + bu.yr) * 24.0 - bu.hei * 0.5, null, null, null);
        }
        return;
    };
            var spitFx: HParticle = this._level.fx.playDookuAnim(this.sbDookuFx, "fxSpitFire", this.get_headX(), this.get_headY() + 30.0, this.dir);
            this._level.fx.attachToEntity(spitFx, this, null, null);
            return;
        }
    }

    public function spawnBatVolley(cx: Int, cy: Int, dirX: Int, dirY: Int, count: Int, delayQ: Float, batVolleySpawnOrder: Array<Int>, height: Int, speed: Float, power: Dynamic, sineAmp: Float, sineFreq: Float, cb: (Void -> Void)): Void {
        var horOffsetMul: Int = (dirX == 0 ? 1 : 0);
        var verOffsetMul: Int = (dirY == 0 ? 1 : 0);
        var horOffset: Float = height / 2.0 * 24.0 * horOffsetMul;
        var verOffset: Float = height / 2.0 * 24.0 * verOffsetMul;
        var fxX: Int = cx * 24;
        var fxY: Int = cy * 24;
        this._level.fx.attackAnnounceOutOfScreen(null, (fxX : Float), (fxY : Float), this._level.viewport);
        this._level.fx.attackAnnounceOutOfScreen(null, fxX + horOffset, fxY + verOffset, this._level.viewport);
        this._level.fx.attackAnnounceOutOfScreen(null, fxX - horOffset, fxY - verOffset, this._level.viewport);
        var ang: Float = Math.atan2(dirY, dirX);
        var curSpawnOrder: Array<Int> = batVolleySpawnOrder.copy();
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
        a.addTag(7);
        for (sx in 0...Std.int(count)) {
            var delay: Float;
            delay = sx * delayQ;
            this.delayer.addS("shootBat", () -> {
        var dir: Int = (dirX == -1 ? -1 : 1);
        var managerDookuBatManager: en.DookuBatManager = this.manager.dookuBatManager;
        var diffMult: Float = this.get_diffMult();
        var b: en.bu.DookuBatBullet = managerDookuBatManager.createBat(this, a, ang, speed * diffMult, dir, sineAmp, sineFreq, false);
        b.maxDist = 2400.0;
        b.sprite.scaleX = dir;
        var offset: Float = (height / 2.0 - curSpawnOrder[sx] * (height / count)) * 24.0;
        var diffX: Float = offset * (dirY == 0 ? 0 : 1);
        var diffY: Float = offset * (dirX == 0 ? 0 : 1);
        b.initOrigin(cx * 24 + diffX, cy * 24 + diffY);
        if (cb != null) {
            cb();
        }
        return;
    }, delay);
        }
    }

    public function getActionCooldown(action: en.mob.boss.DookuBeastAction): Float {
        var pf: en.inter.DookuBreakableFloor;
        switch (action) {
            case Idle:
                return 0.0;
            case HeadLaser:
                var var20: Int = 0;
                var floatingPlatforms2: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (var20 >= floatingPlatforms2.length) {
                        break;
                    }
                    pf = floatingPlatforms2[var20];
                    var20++;
                    if (pf.cd != null && (pf.cd.fastCheck.exists(1623195648) || pf.cd.fastCheck.exists(834666496))) {
                        return 1000.0;
                    }
                }
                var oldSkill: OldSkill = super.getOldSkill("headLaser");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "headLaser";
                }
                var var17: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                return var17.framesToSec(var17.coolDownF);
            case OnHeroHeadLaser:
                var oldSkill2: OldSkill = super.getOldSkill("onHeroHeadLaser");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "onHeroHeadLaser";
                }
                var var44: tool.skill.OldMobSkill = Std.downcast(oldSkill2, tool.skill.OldMobSkill);
                return var44.framesToSec(var44.coolDownF);
            case TargetedHeadLaser:
                var oldSkill3: OldSkill = super.getOldSkill("targetHeadLaser");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "targetHeadLaser";
                }
                var var56: tool.skill.OldMobSkill = Std.downcast(oldSkill3, tool.skill.OldMobSkill);
                return var56.framesToSec(var56.coolDownF);
            case ScreenFlight:
                var oldSkill4: OldSkill = super.getOldSkill("screenFlight");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "screenFlight";
                }
                var var68: tool.skill.OldMobSkill = Std.downcast(oldSkill4, tool.skill.OldMobSkill);
                return var68.framesToSec(var68.coolDownF);
            case SpawnMobs:
                var var71: Int = 0;
                var var75: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                while (true) {
                    if (var71 >= var75.length) {
                        break;
                    }
                    var m: en.Mob;
                    m = var75[var71];
                    var71++;
                    if (m != this) {
                        return 1000.0;
                    }
                }
                var var81: Int = 0;
                var floatingPlatforms3: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (var81 >= floatingPlatforms3.length) {
                        break;
                    }
                    pf = floatingPlatforms3[var81];
                    var81++;
                    if (pf.cd != null && (pf.cd.fastCheck.exists(1623195648) || pf.cd.fastCheck.exists(834666496))) {
                        return 1000.0;
                    }
                }
                var oldSkill5: OldSkill = super.getOldSkill("spawnMobs");
                return oldSkill5.framesToSec(oldSkill5.coolDownF);
            case WallRocks:
                var oldSkill6: OldSkill = super.getOldSkill("wallRocks");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "wallRocks";
                }
                var var110: tool.skill.OldMobSkill = Std.downcast(oldSkill6, tool.skill.OldMobSkill);
                return var110.framesToSec(var110.coolDownF);
            case GrabWall:
                return 0.0;
            case PfStompFromBg:
                return 0.0;
            case PfStomp:
                return 0.0;
            case PhaseAttack:
                return 0.0;
            case PhaseAttackEnd:
                return 0.0;
            case GoBackground:
                return 0.0;
            case FireBall:
                var oldSkill7: OldSkill = super.getOldSkill("fireBall");
                if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "fireBall";
                }
                var var128: tool.skill.OldMobSkill = Std.downcast(oldSkill7, tool.skill.OldMobSkill);
                return var128.framesToSec(var128.coolDownF);
            case KindleFire:
                var oldSkill8: OldSkill = super.getOldSkill("kindleFire");
                if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "kindleFire";
                }
                var var140: tool.skill.OldMobSkill = Std.downcast(oldSkill8, tool.skill.OldMobSkill);
                return var140.framesToSec(var140.coolDownF);
            case BatVolley:
                var oldSkill9: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                var var152: tool.skill.OldMobSkill = Std.downcast(oldSkill9, tool.skill.OldMobSkill);
                return var152.framesToSec(var152.coolDownF);
            case Grab:
                var oldSkill10: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                var var164: tool.skill.OldMobSkill = Std.downcast(oldSkill10, tool.skill.OldMobSkill);
                return var164.framesToSec(var164.coolDownF);
            default:
                return 0.0;
        }
    }

    public function createAlly(posX: Int, posY: Int, k: String, elite: Null<Bool> = false): en.Mob {
        var var7: pr.Level = this._level;
        var var11: LevelMap = (this._level == null ? null : this._level.map);
        var e: en.Mob = en.Mob.create(k, var7, posX, posY, var11.mobDmgTier);
        e.setAffectS(35, 99999.0);
        e.setAffectS(63, 3.0);
        e.setNemesisTarget(this.aTarget);
        e.disableDeathSplatter = true;
        e.disableSplatter = true;
        e.forceBodyPart = true;
        var i: Int = 0;
        var countAffect2: Int = super.countAffect(115);
        while (i < countAffect2) {
            i++;
            e.setAffectS(115, 99999.0, cast 0, null);
        }
        e.reveal();
        if (cast(elite, Bool)) {
            e.setElite(true);
            e.setAffectS(28, 1.0);
            e.lockAiS(3.0);
        } else {
            e.setAffectS(28, 1.0);
            e.lockAiS(1.5);
        }
        if (k == "HauntedArmor") {
            (cast e : en.mob.HauntedArmor).awake();
        }
        return e;
    }

    public function isLasering(): Bool {
        if (this.life > 0 && !this.destroyed && this.cd != null) {
            if (!this.cd.fastCheck.exists(192937984) && !this.cd.fastCheck.exists(195035136)) {
                return this.cd.fastCheck.exists(197132288);
            }
            return true;
        }
        return false;
    }

    public function isOnFireballTravel(): Bool {
        if (this.life > 0 && !this.destroyed && this.cd != null) {
            return this.cd.fastCheck.exists(1637875712);
        }
        return false;
    }

    public function checkAllActionInCD(deck: RandDeck): Bool {
        for (action in (cast (cast (deck.a)) : Array<en.mob.boss.DookuBeastAction>)) {
            if (this.getActionCooldown(action) <= 0.0) {
                return false;
            }
        }
        return true;
    }

    public override function interruptSkills(): Void {
    }

    public function resetAndWait(waitTime: Float = 2.0): Void {
        var waitTime1: Float = this.adaptWaitTime(waitTime);
        this.reset();
        super.cancelVelocities();
        if (waitTime1 > 0.0) {
            var cd2: tool.Cooldown = this.cd;
            waitTime1 *= this.cd.baseFps;
            cd2._setF(180355072, waitTime1, false);
        }
    }

    public function adaptWaitTime(waitTime: Float): Float {
        if ((this.bossLevel >= 2 || this.get_hardMode()) && this.curAction == en.mob.boss.DookuBeastAction.FireBall) {
            waitTime = 0.0;
        }
        return waitTime;
    }

    public function adaptNextAnticipatedAttack(newAction: en.mob.boss.DookuBeastAction): Void {
        if ((this.bossLevel >= 2 || this.get_hardMode()) && newAction == en.mob.boss.DookuBeastAction.FireBall) {
            this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PfStomp;
        }
    }

    public function resetAction(): Void {
        this.reset();
        super.cancelVelocities();
        this.pickNextAction();
    }

    public function reset(): Void {
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.onWall = false;
        super.removeAllAffects(5);
        this._level.game.hero.collisionMode = CollisionMode.Normal;
        super.unlockAi();
    }

    public function pickNextAction(): Void {
        if (this.curAction != en.mob.boss.DookuBeastAction.Idle) {
            return;
        }
        var newAction: en.mob.boss.DookuBeastAction = en.mob.boss.DookuBeastAction.Idle;
        if (this.forcedNextAttack != null) {
            newAction = this.forcedNextAttack;
            this.forcedNextAttack = null;
        } else {
            var phaseDeck: RandDeck = (this.bossLevel < 2 ? this.phase1Action : this.phase2Action);
            var var18: en.mob.boss.DookuBeastAction;
            if (this.nextAnticipatedAttack != null) {
                var18 = this.nextAnticipatedAttack;
                newAction = var18;
            } else {
                var18 = phaseDeck.pop();
                newAction = var18;
            }
            if (this.checkAllActionInCD(phaseDeck)) {
                this.resetAndWait(cast 1);
            }
            if (var18 != null) {
                while (this.getActionCooldown(newAction) > 0.0) {
                    newAction = phaseDeck.pop();
                }
            }
            this.nextAnticipatedAttack = phaseDeck.pop();
        }
        this.adaptNextAnticipatedAttack(newAction);
        this.lastAction = newAction;
        this.setAction(newAction);
    }

    public function setAction(newAction: en.mob.boss.DookuBeastAction, isAQueueAttack: Bool = false): Void {
        this.curAction = newAction;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(180355072);
        if (!this.startAction(newAction, isAQueueAttack)) {
            this.resetAndWait(cast 1);
        }
    }

    public function startAction(action: en.mob.boss.DookuBeastAction, isAQueueAttack: Bool = false): Bool {
        this.move.stop();
        this.anchorPoint = this.lvlDisp.getParallax("DBA_moon");
        switch (action) {
            case Idle:
                return false;
            case HeadLaser:
                if (!isAQueueAttack) {
                    this.queueCount = 2;
                    this.targetIndex = 0;
                }
                this.laserS = 0.0;
                this.actualTl = this.laserTl.pop();
                this.headlaserTargetX = this.actualTl[this.targetIndex].pos * 24;
                this.headlaserTargetY = this.maxBattleZoneY;
                var oldSkill: OldSkill = super.getOldSkill("headLaser");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "headLaser";
                }
                return Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
            case OnHeroHeadLaser:
                this.headlaserTargetX = this._level.game.hero.cx * 24;
                this.headlaserTargetY = this._level.game.hero.cy * 24;
                var oldSkill2: OldSkill = super.getOldSkill("onHeroHeadLaser");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "onHeroHeadLaser";
                }
                return Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepare(null);
            case TargetedHeadLaser:
                this.laserS = 0.0;
                this.targetHLPf = this.getPfOnXPos(this.cx);
                if (this.targetHLPf == null) {
                    this.resetAction();
                    return true;
                }
                this.headlaserTargetX = this.targetHLPf.get_rightX() * 24;
                this.headlaserTargetY = this.maxBattleZoneY;
                var oldSkill3: OldSkill = super.getOldSkill("targetHeadLaser");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "targetHeadLaser";
                }
                return Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepare(null);
            case ScreenFlight:
                var oldSkill4: OldSkill = super.getOldSkill("screenFlight");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "screenFlight";
                }
                return Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepare(null);
            case SpawnMobs:
                return super.getOldSkill("spawnMobs").prepare(null);
            case WallRocks:
                if (!this.onWall) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
                    this.resetAction();
                    return true;
                }
                var oldSkill5: OldSkill = super.getOldSkill("wallRocks");
                if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "wallRocks";
                }
                return Std.downcast(oldSkill5, tool.skill.OldMobSkill).prepare(null);
            case GrabWall:
                return super.getOldSkill("grabWall").prepare(null);
            case PfStompFromBg:
                this.targetStpPf = this.getPfOnXPos(this._level.game.hero.cx);
                if (this.targetStpPf == null) {
                    this.resetAction();
                    return true;
                }
                var oldSkill6: OldSkill = super.getOldSkill("platformStompFromBg");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "platformStompFromBg";
                }
                return Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepare(null);
            case PfStomp:
                this.targetStpPf = this.getPfOnXPos(this.cx);
                if (this.targetStpPf == null) {
                    this.resetAction();
                    return true;
                }
                var oldSkill7: OldSkill = super.getOldSkill("platformStomp");
                if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "platformStomp";
                }
                return Std.downcast(oldSkill7, tool.skill.OldMobSkill).prepare(null);
            case PhaseAttack:
                var oldSkill8: OldSkill = super.getOldSkill("phaseAttack");
                if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "phaseAttack";
                }
                return Std.downcast(oldSkill8, tool.skill.OldMobSkill).prepare(null);
            case PhaseAttackEnd:
                var oldSkill9: OldSkill = super.getOldSkill("phaseAttackEnd");
                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "phaseAttackEnd";
                }
                return Std.downcast(oldSkill9, tool.skill.OldMobSkill).prepare(null);
            case GoBackground:
                return super.getOldSkill("goBackground").prepare(null);
            case FireBall:
                var oldSkill10: OldSkill = super.getOldSkill("fireBall");
                if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "fireBall";
                }
                return Std.downcast(oldSkill10, tool.skill.OldMobSkill).prepare(null);
            case KindleFire:
                var oldSkill11: OldSkill = super.getOldSkill("kindleFire");
                if (!Std.is(oldSkill11, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "kindleFire";
                }
                return Std.downcast(oldSkill11, tool.skill.OldMobSkill).prepare(null);
            case BatVolley:
                var oldSkill12: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                return Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepare(null);
            case Grab:
                var oldSkill13: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill13, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                return Std.downcast(oldSkill13, tool.skill.OldMobSkill).prepare(null);
            default:
                return false;
        }
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.3, 1.0);
        }
        var audioTmp4 = this._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_shout.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
    }

    public override function canLevelUp(): Bool {
        if (!super.hasSkillCharging() && this.life > 0) {
            if (super.aiLocked()) {
                return this.cd.fastCheck.exists(180355072);
            }
            return true;
        }
        return false;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "headLaser") {
            this.queueCount--;
            if (this.queueCount > 0) {
                this.targetIndex++;
                this.setAction(en.mob.boss.DookuBeastAction.HeadLaser, true);
                return;
            }
            if (this.queueCount == 0) {
                this.setAction(en.mob.boss.DookuBeastAction.OnHeroHeadLaser, false);
                return;
            }
        } else {
            if (k == "screenFlight") {
                this.resetScreenFlightPos();
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.pickNextAction();
            } else {
                if (k == "onHeroHeadLaser") {
                    this.sprite.resetGlowToBaseColor();
                } else {
                    if (k == "throwingRock") {
                        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                            sprite2.anim.state.setAnimationByName(0, "hangTheTowerEnd", false);
                        }
                    } else {
                        if (k == "fireBall") {
                            var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                                sprite3.anim.state.setAnimationByName(0, "atkFireballEnd", false);
                            }
                            this.frict = 0.3;
                        }
                    }
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.fastCheck.exists(1642070016)) {
            if (super.isOpponent(e) && !e.cd._hasSetF(1650458624, e.cd.baseFps, false)) {
                tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("screenFlight").power, null, e);
            }
            if (Std.is(e, en.inter.DookuBreakableFloor)) {
                var pf: en.inter.DookuBreakableFloor;
                pf = (cast e : en.inter.DookuBreakableFloor);
                var gameController: tool.Controller.ControllerAccess;
                gameController = this._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.3, 0.2);
                }
                pf.killPf(null);
            }
        }
    }

    public override function pickColorBlink(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            if (a.dmgType == DamageType.Physical) {
                this.colorBlink((Main.ME != null && Main.ME.options.noBlood == false ? 16711680 : 16221445), 0.9, 0.15);
            } else {
                if (a.dmgType == DamageType.BleedExplosion) {
                    this.colorBlink(11813835, 0.9, 0.15);
                }
            }
        }
    }

    public override function colorBlink(c: Int, pow_: Null<Float> = 1.0, t: Null<Float> = 0.1): Void {
        var var6: Null<Float> = cast(pow_, Float) / 1.5;
        var spr: HSprite = (this.damageSprOverride != null ? this.damageSprOverride : this.spr);
        if (this.destroyed || spr == null) {
            return;
        }
        if (this.sprite.anim.get_colorMatrix() == null) {
            this.sprite.anim.set_colorMatrix(h3d.Matrix.I());
        }
        var powers: hl.NativeArray<Null<Float>> = new hl.NativeArray<Null<Float>>(1);
        powers[0] = var6;
        var blinkPow: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(powers);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return blinkPow[0];
        }, function(_setV: Dynamic): Void {
            blinkPow[0] = _setV;
        }, null, 0.0, cast(t, Float) * 1000.0);
        var tween: Tween = _tween;
        _tween.onUpdate = () -> {
        if (this.destroyed) {
            _tween.endWithoutCallbacks();
            return;
        }
        var colorMatrix: h3d.Matrix = this.sprite.anim.get_colorMatrix();
        this.colorBlend(colorMatrix, c, cast(blinkPow[0], Float));
        return;
    };
        _tween.onEnd = function() {
        if (this.destroyed) {
            return;
        }
        this.sprite.anim.set_colorMatrix(this.colorMatrix);
    };
        this.head.colorBlink(c, var6, t);
    }

    public function getPfOnXPos(xPos: Int, returnCloserIfNull: Bool = true, forceEnabled: Bool = true, safeOffset: Float = 1.0): en.inter.DookuBreakableFloor {
        var pf: en.inter.DookuBreakableFloor = null;
        for (pf_it in this.floatingPlatforms) {
            pf = pf_it;
            if (!pf.enabled && forceEnabled || !(xPos >= pf.get_leftX() - safeOffset)) {
                continue;
            }
            if (pf.get_rightX() + safeOffset >= xPos) {
                return pf;
            }
        }
        var closer: en.inter.DookuBreakableFloor = null;
        var floatingPlatforms2: Array<en.inter.DookuBreakableFloor>;
        if (returnCloserIfNull) {
            floatingPlatforms2 = cast this.floatingPlatforms;
        } else {
            return null;
        }
        for (pf in floatingPlatforms2) {
            if (!pf.enabled && forceEnabled) {
                continue;
            }
            if (closer == null) {
                closer = pf;
            } else {
                var var40: Float;
                var40 = Math.abs(Math.abs(xPos) - Math.abs(pf.get_pfCenterX() / 24.0));
                var var47: Float;
                var47 = Math.abs(Math.abs(xPos) - Math.abs(closer.get_pfCenterX() / 24.0));
                if (var40 < var47) {
                    closer = pf;
                }
            }
        }
        return closer;
    }

    public function getClosestWallPos(): Int {
        var var7: Float = this.wallPos[0].cx * 24;
        var var8: Float = this.wallPos[0].cy * 24;
        var var35: Float = (this.cx + this.xr) * 24.0;
        var var43: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var50: Float = Math.sqrt((var35 - var7) * (var35 - var7) + (var43 - var8) * (var43 - var8));
        var var60: Float = this.wallPos[1].cx * 24;
        var var70: Float = this.wallPos[1].cy * 24;
        var var74: Float = (this.cx + this.xr) * 24.0;
        var var82: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return (Math.sqrt((var74 - var60) * (var74 - var60) + (var82 - var70) * (var82 - var70)) >= var50 ? 0 : 1);
    }

    public override function behaviourAi(): Void {
        if ((this.curAction == en.mob.boss.DookuBeastAction.Idle || this.cd.fastCheck.exists(180355072)) && super.getChargingOldSkill() == null && !this.cd.fastCheck.exists(1639972864) && !this.cd.fastCheck.exists(1635778560) && !this.move.hasTarget() && !this.onWall) {
            this.pickNewTarget();
        }
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        if (this.cd.fastCheck.exists(1635778560) && this.nextAnticipatedAttack != en.mob.boss.DookuBeastAction.PhaseAttack && (this.bossLevel > 1 || this.get_hardMode()) && !this.cd.fastCheck.exists(195035136) && this.curAction == en.mob.boss.DookuBeastAction.Idle && this.life > 0 && !this.destroyed && Math.abs(Math.abs(this.cx) - Math.abs(this._level.game.hero.cx)) < 6.0) {
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.TargetedHeadLaser;
            this.pickNextAction();
        }
        if (this.canPickANewAction()) {
            this.pickNextAction();
        }
    }

    public function canPickANewAction(): Bool {
        if (this.curAction == en.mob.boss.DookuBeastAction.Idle && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(180355072) && !this.cd.fastCheck.exists(1635778560)) {
            return !this.isLasering();
        }
        return false;
    }

    public override function postUpdate(): Void {
        if (this.cd.fastCheck.exists(1646264320) && this.targetGrabPf != null) {
            var var55: Float = (this.cx + this.xr) * 24.0;
            var newFootX: Int = Std.int(var55 + (this.targetGrabPf.get_pfCenterX() - var55) * (this.grabS * super.get_tmod()));
            var var65: Float = (this.cy + this.yr) * 24.0;
            var newFootY: Int = Std.int(var65 + (this.targetGrabPf.get_rFootY() - var65) * (this.grabS * super.get_tmod()));
            super.setPosPixel(newFootX, newFootY);
            var x: Float = this.getLeftHandX();
            var y: Float = this.getLeftHandY();
            this._level.game.hero.cx = Std.int(x / 24.0);
            this._level.game.hero.cy = Std.int(y / 24.0) + 2;
            this._level.game.hero.xr = (x - this._level.game.hero.cx * 24) / 24.0;
            this._level.game.hero.yr = (y - this._level.game.hero.cy * 24) / 24.0;
            if (this.dookuFist != null) {
                var dookuFist2: HSprite;
                dookuFist2 = this.dookuFist;
                dookuFist2.posChanged = true;
                dookuFist2.x = x;
                dookuFist2.posChanged = true;
                dookuFist2.y = y;
            }
        }
        super.postUpdate();
        this.sprite.update();
        var x2: Float = this.get_headX();
        var y2: Float = this.get_headY();
        this.head.cx = Std.int(x2 / 24.0);
        this.head.cy = Std.int(y2 / 24.0);
        this.head.xr = (x2 - this.head.cx * 24) / 24.0;
        this.head.yr = (y2 - this.head.cy * 24) / 24.0;
        this.head.dx = this.dx;
        this.head.dy = this.dy;
        if (this.cd.fastCheck.exists(192937984) || this.cd.fastCheck.exists(197132288)) {
            if (this.cd.fastCheck.exists(192937984)) {
                var headlaserTargetX2: Float;
                headlaserTargetX2 = this.headlaserTargetX;
                this.headlaserTargetX = headlaserTargetX2 + (this.actualTl[this.targetIndex].pos * 24 - headlaserTargetX2) * (this.laserS * super.get_tmod());
            }
            this.applyLaser(this.getJawX(), this.getJawY(), this.headlaserTargetX, this.headlaserTargetY, (this.headlaserTargetX > this.get_headX() ? 1 : -1));
        } else if (this.cd.fastCheck.exists(195035136)) {
            var headlaserTargetX3: Float;
            headlaserTargetX3 = this.headlaserTargetX;
            this.headlaserTargetX = headlaserTargetX3 + (this.targetHLPf.get_leftX() * 24 - headlaserTargetX3) * (this.laserS * super.get_tmod());
            this.applyLaser(this.getJawX(), this.getJawY(), this.headlaserTargetX, this.headlaserTargetY, (this.headlaserTargetX > this.get_headX() ? 1 : -1));
        }
        if (super.isChargingSkill("headLaser") || super.isChargingSkill("targetHeadLaser")) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var var203: Float;
                var203 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var203 < 0.0 ? 0.0 : (var203 > 1.0 ? 1.0 : var203));
            }
            if (!this.cd._hasSetF(1656750080, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.dookuLaserCharge(r, this.getJawX(), this.getJawY(), 16711706);
            }
        }
        if (this.stompFxWarningTop != null && !this.stompFxWarningTop.killed) {
            this.stompFxWarningTop.y = this._level.viewport.y - this._level.viewport.hei / 2.0 + 96.0;
        }
        if (this.stompFxWarningMid != null && !this.stompFxWarningMid.killed) {
            this.stompFxWarningMid.x = this._level.viewport.x - this._level.viewport.wid / 2.0 + 96.0;
        }
        if (this.isOnBg && this.anchorPoint != null) {
            var anchorPointBounds: h2d.col.Bounds = this.anchorPoint.bounds;
            var var289: Float = this.anchorPoint.x / (anchorPointBounds.xMax - anchorPointBounds.xMin) * this.anchorPoint.vwid + this.anchorPoint.view.x - this.anchorPoint.vwid * 0.5;
            var anchorPointBounds2: h2d.col.Bounds = this.anchorPoint.bounds;
            var newY: Float = this.anchorPoint.y / (anchorPointBounds2.yMax - anchorPointBounds2.yMin) * this.anchorPoint.vhei + this.anchorPoint.view.y - this.anchorPoint.vhei * 0.5;
            super.setPosPixel(var289, newY);
        }
        if (this.bossRushModifiers.enabled && this.sprite.isPlaying("atkGrabCaught")) {
            var animState: spine.AnimationState = this.sprite.anim.state;
            var var48: spine.AnimationState.TrackEntry = (animState.tracks.length > 0 ? animState.tracks[0] : null);
            var curAnimTime: Float = var48.animationLast;
            if (!this.bossRushModifiers.grabHeal && curAnimTime >= cast(this.grabInf.props.triggerDelay, Float)) {
                this.sprite.anim.timeScale = cast(this.grabInf.props.move, Float);
                this.bossRushModifiers.grabHeal = true;
            }
            if (this.bossRushModifiers.grabHeal && curAnimTime >= cast(this.grabInf.props.triggerDelay2, Float)) {
                this.sprite.anim.timeScale = 1.0;
                this.bossRushModifiers.grabHeal = false;
            }
        }
    }

    public function applyLaser(fromX: Float, fromY: Float, toX: Float, toY: Float, dir: Int): Void {
        var foundPf: Bool = false;
        for (pf in this.floatingPlatforms) {
            if (toX >= (pf.get_leftX() - 1) * 24 && (pf.get_rightX() + 1) * 24 >= toX && !pf.cd.fastCheck.exists(834666496)) {
                foundPf = true;
                this.headlaserTargetY = pf.get_floorY() * 24;
                var var20: Null<Float> = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.props.bump : this.laserInf.props.bump);
                pf.addForce(cast(var20, Float) * super.get_tmod());
            }
        }
        if (!foundPf) {
            var vecX: Float = toX - fromX;
            var vecY: Float = toY - fromY;
            var length: Float = Math.sqrt(vecX * vecX + vecY * vecY);
            var normX: Float = vecX / length;
            var normY: Float = vecY / length;
            toX += Std.int(normX * 20.0 * 24.0);
            toY += Std.int(normY * 20.0 * 24.0);
        }
        if (!this.cd._hasSetF(1652555776, 0.9, false)) {
            this._level.fx.dookuLaser(fromX, fromY, toX, toY, dir, (this.cd.fastCheck.exists(197132288) ? 1.6 : 1.0));
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var114: tool.Team;
                var114 = this._team;
                e = var114.opponentsIterator.reset(var114);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var123: Float;
                var123 = (e1.cx + e1.xr) * 24.0;
                var var133: Float;
                var133 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                var var140: Float;
                var140 = (fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY);
                var var149: Float;
                if ((fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY) == 0.0) {
                    var149 = (var123 - fromX) * (var123 - fromX) + (var133 - fromY) * (var133 - fromY);
                } else {
                    var var157: Float;
                    var157 = ((var123 - fromX) * (toX - fromX) + (var133 - fromY) * (toY - fromY)) / var140;
                    var var159: Float;
                    var159 = (var157 < 0.0 ? 0.0 : (var157 > 1.0 ? 1.0 : var157));
                    var var162: Float;
                    var162 = fromX + var159 * (toX - fromX);
                    var149 = (var123 - var162) * (var123 - var162) + (var133 - (fromY + var159 * (toY - fromY))) * (var133 - (fromY + var159 * (toY - fromY)));
                }
                var d: Float;
                d = Math.sqrt(var149);
                if (d < (this.cd.fastCheck.exists(197132288) ? 1.0 : 0.5) * 24.0) {
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !e1.cd._hasSetF(1654652928, e1.cd.baseFps, false)) {
                        var var218: Dynamic = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.power : this.laserInf.power);
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, var218, null);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.magmaBall != null) {
            super.setAffectS(5, 2.0);
        }
        var var3: Int;
        if (this.cd.fastCheck.exists(1637875712)) {
            this.dy = 0.0;
            this.dx = cast(this.fireBallInf.props.speed, Float) * this.get_wallDir();
            if (!this.cd._hasSetF(1658847232, cast(this.fireBallInf.props.delay, Float) * this.bossRushModifiers.fireballDelayMul * this.cd.baseFps, false)) {
                this.createFireBall();
            }
            var3 = this.cx;
            var wallPos2: Array<tool.CPoint> = cast this.wallPos;
            var otherWallIdx: Int = this.get_otherWallIdx();
            var length2: Int = wallPos2.length;
            var3 -= wallPos2[otherWallIdx].cx;
            var var123: Float = Math.abs(var3);
            if (var123 < 2.0) {
                var sprite2: en.mob.boss.DookuBeastSpr;
                sprite2 = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    var animState: spine.AnimationState;
                    animState = sprite2.anim.state;
                    var findAnimation2: spine.Animation;
                    findAnimation2 = animState.data.skeletonData.findAnimation("atkFireballEnd");
                    if (findAnimation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkFireballEnd");
                    }
                    if (findAnimation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                    }
                    var var134: Bool;
                    var134 = true;
                    var var39: spine.AnimationState.TrackEntry;
                    if (animState.tracks.length > 0) {
                        var39 = animState.tracks[0];
                    } else {
                        var tracks2: Array<spine.AnimationState.TrackEntry>;
                        tracks2 = cast animState.tracks;
                        var length3: Int;
                        length3 = tracks2.length;
                        if (length3 > 1) {
                            tracks2.splice(1, 1 - length3);
                        } else {
                            if (length3 < 1) {
                                tracks2[1 - 1] = null;
                            }
                        }
                        var39 = null;
                    }
                    if (var39 != null) {
                        if (var39.nextTrackLast == -1.0) {
                            animState.tracks[0] = var39.mixingFrom;
                            var queue2: spine.AnimationState.EventQueue;
                            queue2 = animState.queue;
                            queue2.objects.push(1);
                            queue2.objects.push(var39);
                            var queue3: spine.AnimationState.EventQueue;
                            queue3 = animState.queue;
                            queue3.objects.push(2);
                            queue3.objects.push(var39);
                            queue3.AnimationState_this.animationsChanged = true;
                            var var158: spine.AnimationState.TrackEntry;
                            var158 = var39.next;
                            while (var158 != null) {
                                var queue4: spine.AnimationState.EventQueue;
                                queue4 = animState.queue;
                                queue4.objects.push(3);
                                queue4.objects.push(var158);
                                var158 = var158.next;
                            }
                            var39.next = null;
                            var39 = var39.mixingFrom;
                            var134 = false;
                        } else {
                            var var165: spine.AnimationState.TrackEntry;
                            var165 = var39.next;
                            while (var165 != null) {
                                var queue5: spine.AnimationState.EventQueue;
                                queue5 = animState.queue;
                                queue5.objects.push(3);
                                queue5.objects.push(var165);
                                var165 = var165.next;
                            }
                            var39.next = null;
                        }
                    }
                    var obtain2: spine.AnimationState.TrackEntry;
                    obtain2 = animState.trackEntryPool.obtain();
                    obtain2.trackIndex = 0;
                    obtain2.animation = findAnimation2;
                    obtain2.loop = false;
                    obtain2.eventThreshold = 0.0;
                    obtain2.attachmentThreshold = 0.0;
                    obtain2.drawOrderThreshold = 0.0;
                    obtain2.animationStart = 0.0;
                    obtain2.animationEnd = findAnimation2.getDuration();
                    obtain2.animationLast = -1.0;
                    obtain2.nextAnimationLast = -1.0;
                    obtain2.delay = 0.0;
                    obtain2.trackTime = 0.0;
                    obtain2.trackLast = -1.0;
                    obtain2.nextTrackLast = -1.0;
                    obtain2.trackEnd = 999999999.0;
                    obtain2.timeScale = 1.0;
                    obtain2.alpha = 1.0;
                    obtain2.interruptAlpha = 1.0;
                    obtain2.mixTime = 0.0;
                    var var192: Float;
                    if (var39 == null) {
                        var192 = 0.0;
                    } else {
                        var data2: spine.AnimationStateData;
                        data2 = animState.data;
                        var animation2: spine.Animation;
                        animation2 = var39.animation;
                        if (animation2 == null) {
                            throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                        }
                        if (findAnimation2 == null) {
                            throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                        }
                        data2.tempAnimationStateDataKey.a1 = animation2;
                        data2.tempAnimationStateDataKey.a2 = findAnimation2;
                        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                        tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                        var defaultMix2: Float;
                        defaultMix2 = data2.defaultMix;
                        var get3: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
                        get3 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                        var var204: Float;
                        var204 = defaultMix2;
                        if (get3 != null) {
                            var length4: Int;
                            length4 = get3.length;
                            for (length2 in 0...length4) {
                                var var53: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                                var53 = get3[length2];
                                if ((var53.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                                    var204 = cast(var53.value, Float);
                                    break;
                                }
                            }
                        }
                        var192 = var204;
                    }
                    obtain2.mixDuration = var192;
                    var var55: spine.AnimationState.TrackEntry;
                    if (animState.tracks.length > 0) {
                        var55 = animState.tracks[0];
                    } else {
                        var tracks3: Array<spine.AnimationState.TrackEntry>;
                        tracks3 = cast animState.tracks;
                        var length5: Int;
                        length5 = tracks3.length;
                        if (length5 > 1) {
                            tracks3.splice(1, 1 - length5);
                        } else {
                            if (length5 < 1) {
                                tracks3[1 - 1] = null;
                            }
                        }
                        var55 = null;
                    }
                    animState.tracks[0] = obtain2;
                    if (var55 != null) {
                        if (var134) {
                            var queue6: spine.AnimationState.EventQueue;
                            queue6 = animState.queue;
                            queue6.objects.push(1);
                            queue6.objects.push(var55);
                        }
                        obtain2.mixingFrom = var55;
                        obtain2.mixTime = 0.0;
                        if (var55.mixingFrom != null && var55.mixDuration > 0.0) {
                            obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var55.mixTime / var55.mixDuration)));
                        }
                        var timelinesRotation2: Array<Float>;
                        timelinesRotation2 = var55.timelinesRotation;
                        (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
                    }
                    var queue7: spine.AnimationState.EventQueue;
                    queue7 = animState.queue;
                    queue7.objects.push(0);
                    queue7.objects.push(obtain2);
                    queue7.AnimationState_this.animationsChanged = true;
                    var queue8: spine.AnimationState.EventQueue;
                    queue8 = animState.queue;
                    if (!queue8.drainDisabled) {
                        queue8.drainDisabled = true;
                        var objects3: Array<Dynamic>;
                        objects3 = queue8.objects;
                        var listeners2: Array<spine.AnimationStateListener>;
                        listeners2 = cast queue8.AnimationState_this.listeners;
                        var3 = 0;
                        while (var3 < objects3.length) {
                            var dyn: Dynamic;
                            dyn = objects3[var3];
                            var var259: Int;
                            var259 = cast(dyn, Int);
                            var dyn2: Dynamic;
                            dyn2 = objects3[var3 + 1];
                            var var262: spine.AnimationState.TrackEntry;
                            var262 = dyn2;
                            if (true) {
                                if (var259 == 0) {
                                    if (var262.listener != null) {
                                        var262.listener.start(var262);
                                    }
                                    var var265: Int;
                                    var265 = 0;
                                    while (var265 < listeners2.length) {
                                        listeners2[var265].start(var262);
                                        var265++;
                                    }
                                } else {
                                    if (var259 == 1) {
                                        if (var262.listener != null) {
                                            var262.listener.interrupt(var262);
                                        }
                                        var var272: Int;
                                        var272 = 0;
                                        while (var272 < listeners2.length) {
                                            listeners2[var272].interrupt(var262);
                                            var272++;
                                        }
                                    } else {
                                        if (var259 == 2) {
                                            if (var262.listener != null) {
                                                var262.listener.end(var262);
                                            }
                                            var var280: Int;
                                            var280 = 0;
                                            while (var280 < listeners2.length) {
                                                listeners2[var280].end(var262);
                                                var280++;
                                            }
                                            if (var262.listener != null) {
                                                var262.listener.dispose(var262);
                                            }
                                            var var43: Int;
                                            var43 = 0;
                                            while (var43 < listeners2.length) {
                                                listeners2[var43].dispose(var262);
                                                var43++;
                                            }
                                            queue8.AnimationState_this.trackEntryPool.free(var262);
                                        } else {
                                            if (var259 == 3) {
                                                if (var262.listener != null) {
                                                    var262.listener.dispose(var262);
                                                }
                                                var var296: Int;
                                                var296 = 0;
                                                while (var296 < listeners2.length) {
                                                    listeners2[var296].dispose(var262);
                                                    var296++;
                                                }
                                                queue8.AnimationState_this.trackEntryPool.free(var262);
                                            } else {
                                                if (var259 == 4) {
                                                    if (var262.listener != null) {
                                                        var262.listener.complete(var262);
                                                    }
                                                    var var306: Int;
                                                    var306 = 0;
                                                    while (var306 < listeners2.length) {
                                                        listeners2[var306].complete(var262);
                                                        var306++;
                                                    }
                                                } else {
                                                    if (var259 == 5) {
                                                        var var312: Int;
                                                        var312 = var3;
                                                        var3++;
                                                        var dyn3: Dynamic;
                                                        dyn3 = objects3[var312 + 2];
                                                        var var64: spine.Event;
                                                        var64 = dyn3;
                                                        if (var262.listener != null) {
                                                            var262.listener.event(var262, var64);
                                                        }
                                                        var var317: Int;
                                                        var317 = 0;
                                                        while (var317 < listeners2.length) {
                                                            listeners2[var317].event(var262, var64);
                                                            var317++;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            var3 += 2;
                        }
                        var objects2: Array<Dynamic>;
                        objects2 = queue8.objects;
                        objects2.splice(0, objects2.length);
                        queue8.drainDisabled = false;
                    }
                }
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._unsetK(1637875712);
                this.frict = 0.3;
            }
        }
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(192937984) || this.cd.fastCheck.exists(195035136)) {
            this.laserS += cast(this.laserInf.props.speed, Float) * this.bossRushModifiers.laserSpeedMul * this.get_diffMult() * 0.03333333333333333;
        }
        if (this.cd.fastCheck.exists(1646264320)) {
            this.grabS += 0.0016666666666666668;
            if (this.bossRushModifiers.enabled) {
                if (!this.cd._hasSetF(1660944384, cast(this.grabInf.props.tick, Float) * this.cd.baseFps, false)) {
                    super.heal(Std.int(this.maxLife * cast(this.grabInf.props.life, Float)));
                    var propsPower2: Dynamic;
                    propsPower2 = this.grabInf.props.power2;
                    var dmg: Float;
                    if (propsPower2 == null) {
                        dmg = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsPower2);
                        switch (typeof2) {
                            case TInt, TFloat:
                                dmg = cast(propsPower2, Float);
                            case TBool:
                                dmg = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var71):
                                if (var71 != hl.types.ArrayBase) {
                                    if (var71 != String) {
                                        dmg = 0.0;
                                    } else {
                                        var var501: String = (propsPower2 == null ? null : Std.string(propsPower2));
                                        dmg = cast(Std.parseInt("0x" + var501.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var409: Array<Float>;
                                    var409 = propsPower2;
                                    var3 = var409.length;
                                    if (var3 == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var417: Float;
                                            var417 = var409[0];
                                            var var424: Float;
                                            if (null == null) {
                                                var424 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var429: Float;
                                                var429 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var429;
                                                var424 = 0.9 + ((Std.int(var429) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var438: Float;
                                            var438 = var417 * var424;
                                            var var449: Float = (Type.typeof(var409[0]) == Type.ValueType.TInt ? Std.int((var438 > 0.0 ? var438 + 0.5 : (var438 < 0.0 ? var438 - 0.5 : 0.0))) : var438);
                                            dmg = var449;
                                        } else {
                                            dmg = var409[0];
                                        }
                                    } else {
                                        if (false) {
                                            dmg = (var409[0] + var409[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var464: Float;
                                                var464 = var409[0];
                                                dmg = var464 + Math.random() * (var409[1] - var464);
                                            } else {
                                                var var478: Float;
                                                var478 = var409[0];
                                                var var486: Float;
                                                var486 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var486;
                                                dmg = var478 + ((Std.int(var486) & 1073741823) : Int) % 10007 / 10007.0 * (var409[1] - var478);
                                            }
                                        }
                                    }
                                }
                            default:
                                dmg = 0.0;
                        }
                    }
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                    a.addTag(7);
                    a.addTag(8);
                    tool.atk.AttackUtils.hit(a, this._level.game.hero);
                    var fxPts: Array<h2d.col.IPoint>;
                    fxPts = ([] : Array<h2d.col.IPoint>);
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy));
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy - 1));
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy - 2));
                    this._level.fx.flaskHealFree(this, 2337619, fxPts);
                    var var543: Null<Float>;
                    var543 = 0.15;
                    var var90: Null<Float>;
                    var90 = 0.1;
                    if (var90 == null) {
                        var90 = 0.1;
                    }
                    if (var543 == null) {
                        var543 = 0.35;
                    }
                    this._level.fx.customMask(2337619, cast(var543, Float), 0.04, cast(var90, Float), cast(var90, Float) * 1.5, null);
                    this._level.fx.healing(this, 16777215);
                    this._level.fx.healFountainSplash(this.get_headX(), this.get_headY(), 16777215);
                }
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
        if (this.dookuFist != null) {
            var dookuFist2: HSprite = this.dookuFist;
            if (dookuFist2 != null && dookuFist2.parent != null) {
                dookuFist2.parent.removeChild(dookuFist2);
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.DookuBeast.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var headlaserTargetX2: Float = this.headlaserTargetX;
        __ctx.out.addFloat(headlaserTargetX2);
        var headlaserTargetY2: Float = this.headlaserTargetY;
        __ctx.out.addFloat(headlaserTargetY2);
        var overrideHeadlaserTargetX2: Float = this.overrideHeadlaserTargetX;
        __ctx.out.addFloat(overrideHeadlaserTargetX2);
        var overrideHeadlaserTargetY2: Float = this.overrideHeadlaserTargetY;
        __ctx.out.addFloat(overrideHeadlaserTargetY2);
        var laserS2: Float = this.laserS;
        __ctx.out.addFloat(laserS2);
        var actualTl2: Array<{ var pf: Int; var pos: Int; }> = cast this.actualTl;
        if (actualTl2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var165: Int = actualTl2.length + 1;
                        if (var165 >= 0 && var165 < 128) {
                __ctx.out.addByte(var165);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var165);
            }
            for (var14 in actualTl2) {
                if (var14 == null) {
                    __ctx.out.addByte(0);
                } else {
                    var bit: Int = 0;
                    var var209: Int = bit + 1;
                    if (var209 >= 0 && var209 < 128) {
                        __ctx.out.addByte(var209);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var209);
                    }
                    var pf2: Int;
                    pf2 = var14.pf;
                    if (pf2 >= 0 && pf2 < 128) {
                        __ctx.out.addByte(pf2);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(pf2);
                    }
                    var pos16: Int;
                    pos16 = var14.pos;
                    if (pos16 >= 0 && pos16 < 128) {
                        __ctx.out.addByte(pos16);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(pos16);
                    }
                }
            }
        }
        var targetIndex2: Int = this.targetIndex;
        if (targetIndex2 >= 0 && targetIndex2 < 128) {
            __ctx.out.addByte(targetIndex2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(targetIndex2);
        }
        var queueCount2: Int = this.queueCount;
        if (queueCount2 >= 0 && queueCount2 < 128) {
            __ctx.out.addByte(queueCount2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(queueCount2);
        }
        __ctx.addKnownRef(this.targetHLPf);
        __ctx.addKnownRef(this.targetStpPf);
        var var364: Int = (this.onWall ? 1 : 0);
        __ctx.out.addByte(var364);
        var pickedWallIdx2: Int = this.pickedWallIdx;
        if (pickedWallIdx2 >= 0 && pickedWallIdx2 < 128) {
            __ctx.out.addByte(pickedWallIdx2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(pickedWallIdx2);
        }
        __ctx.addKnownRef(this.basePos);
        var fireCount2: Int = this.fireCount;
        if (fireCount2 >= 0 && fireCount2 < 128) {
            __ctx.out.addByte(fireCount2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(fireCount2);
        }
        var var437: Int = (this.isGoingBg ? 1 : 0);
        __ctx.out.addByte(var437);
        var var447: Int = (this.isOnBg ? 1 : 0);
        __ctx.out.addByte(var447);
        __ctx.addKnownRef(this.magmaBall);
        var batPickedDir2: Int = this.batPickedDir;
        if (batPickedDir2 >= 0 && batPickedDir2 < 128) {
            __ctx.out.addByte(batPickedDir2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(batPickedDir2);
        }
        __ctx.addKnownRef(this.targetGrabPf);
        var grabS2: Float = this.grabS;
        __ctx.out.addFloat(grabS2);
        var currentBossCells2: Int = this.currentBossCells;
        if (currentBossCells2 >= 0 && currentBossCells2 < 128) {
            __ctx.out.addByte(currentBossCells2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(currentBossCells2);
        }
        var hardModeBaseMult2: Float = this.hardModeBaseMult;
        __ctx.out.addFloat(hardModeBaseMult2);
        hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doSerialize(__ctx, this.curAction);
        hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doSerialize(__ctx, this.nextAnticipatedAttack);
        hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doSerialize(__ctx, this.forcedNextAttack);
        var v: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = this.bossRushModifiers;
        if (v == null) {
            __ctx.out.addByte(0);
        } else {
            var fbits: Int = 0;
            if (v.highBatVolleys != null) {
                fbits = fbits | 1;
            }
            if (v.lowBatVolleys != null) {
                fbits = fbits | 2;
            }
            if (v.vertBatVolleys != null) {
                fbits = fbits | 4;
            }
            var var596: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                __ctx.out.addByte(var596);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var596);
            }
            var vBatVolleyCountMul: Float = v.batVolleyCountMul;
            __ctx.out.addFloat(vBatVolleyCountMul);
            var vBatVolleyDelayMul: Float = v.batVolleyDelayMul;
            __ctx.out.addFloat(vBatVolleyDelayMul);
            var vBatVolleyHeightMul: Float = v.batVolleyHeightMul;
            __ctx.out.addFloat(vBatVolleyHeightMul);
            var vBatVolleyWaveDelay: Float = v.batVolleyWaveDelay;
            __ctx.out.addFloat(vBatVolleyWaveDelay);
            var vBigLaserPlatformDestroyDelay: Float = v.bigLaserPlatformDestroyDelay;
            __ctx.out.addFloat(vBigLaserPlatformDestroyDelay);
            var vBigLaserPlatformMoveMul: Float = v.bigLaserPlatformMoveMul;
            __ctx.out.addFloat(vBigLaserPlatformMoveMul);
            var var790: Int = (v.enabled ? 1 : 0);
            __ctx.out.addByte(var790);
            var vFireballDelayMul: Float = v.fireballDelayMul;
            __ctx.out.addFloat(vFireballDelayMul);
            var vFirepillarCountMul: Float = v.firepillarCountMul;
            __ctx.out.addFloat(vFirepillarCountMul);
            var var854: Int = (v.grabHeal ? 1 : 0);
            __ctx.out.addByte(var854);
            if (fbits & 1 != 0) {
                var vHighBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                vHighBatVolleys = cast v.highBatVolleys;
                if (vHighBatVolleys == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var878: Int;
                    var878 = vHighBatVolleys.length + 1;
                    if (var878 >= 0 && var878 < 128) {
                        __ctx.out.addByte(var878);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var878);
                    }
                    for (var26 in vHighBatVolleys) {
                        if (var26 == null) {
                            __ctx.out.addByte(0);
                        } else {
                            var bit: Int = 0;
                            var var925: Int = bit + 1;
                            if (var925 >= 0 && var925 < 128) {
                                __ctx.out.addByte(var925);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(var925);
                            }
                            var cx2: Int;
                            cx2 = var26.cx;
                            if (cx2 >= 0 && cx2 < 128) {
                                __ctx.out.addByte(cx2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cx2);
                            }
                            var cy2: Int;
                            cy2 = var26.cy;
                            if (cy2 >= 0 && cy2 < 128) {
                                __ctx.out.addByte(cy2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cy2);
                            }
                            var dirX2: Int;
                            dirX2 = var26.dirX;
                            if (dirX2 >= 0 && dirX2 < 128) {
                                __ctx.out.addByte(dirX2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirX2);
                            }
                            var dirY2: Int;
                            dirY2 = var26.dirY;
                            if (dirY2 >= 0 && dirY2 < 128) {
                                __ctx.out.addByte(dirY2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirY2);
                            }
                        }
                    }
                }
            }
            var vLaserDurationMul: Float = v.laserDurationMul;
            __ctx.out.addFloat(vLaserDurationMul);
            var vLaserSpeedMul: Float = v.laserSpeedMul;
            __ctx.out.addFloat(vLaserSpeedMul);
            if (fbits & 2 != 0) {
                var vLowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                vLowBatVolleys = cast v.lowBatVolleys;
                if (vLowBatVolleys == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var1148: Int;
                    var1148 = vLowBatVolleys.length + 1;
                    if (var1148 >= 0 && var1148 < 128) {
                        __ctx.out.addByte(var1148);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var1148);
                    }
                    for (var1182 in vLowBatVolleys) {
                        if (var1182 == null) {
                            __ctx.out.addByte(0);
                        } else {
                            var bit: Int = 0;
                            var var1196: Int = bit + 1;
                            if (var1196 >= 0 && var1196 < 128) {
                                __ctx.out.addByte(var1196);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(var1196);
                            }
                            var cx3: Int;
                            cx3 = var1182.cx;
                            if (cx3 >= 0 && cx3 < 128) {
                                __ctx.out.addByte(cx3);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cx3);
                            }
                            var cy3: Int;
                            cy3 = var1182.cy;
                            if (cy3 >= 0 && cy3 < 128) {
                                __ctx.out.addByte(cy3);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cy3);
                            }
                            var dirX3: Int;
                            dirX3 = var1182.dirX;
                            if (dirX3 >= 0 && dirX3 < 128) {
                                __ctx.out.addByte(dirX3);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirX3);
                            }
                            var dirY3: Int;
                            dirY3 = var1182.dirY;
                            if (dirY3 >= 0 && dirY3 < 128) {
                                __ctx.out.addByte(dirY3);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirY3);
                            }
                        }
                    }
                }
            }
            var vPhaseAttackFireballMul: Float = v.phaseAttackFireballMul;
            __ctx.out.addFloat(vPhaseAttackFireballMul);
            var vSpawnMobMul: Float = v.spawnMobMul;
            __ctx.out.addFloat(vSpawnMobMul);
            if (fbits & 4 != 0) {
                var vVertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                vVertBatVolleys = cast v.vertBatVolleys;
                if (vVertBatVolleys == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var1420: Int;
                    var1420 = vVertBatVolleys.length + 1;
                    if (var1420 >= 0 && var1420 < 128) {
                        __ctx.out.addByte(var1420);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var1420);
                    }
                    for (var1454 in vVertBatVolleys) {
                        if (var1454 == null) {
                            __ctx.out.addByte(0);
                        } else {
                            var bit: Int = 0;
                            var var1468: Int = bit + 1;
                            if (var1468 >= 0 && var1468 < 128) {
                                __ctx.out.addByte(var1468);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(var1468);
                            }
                            var cx4: Int;
                            cx4 = var1454.cx;
                            if (cx4 >= 0 && cx4 < 128) {
                                __ctx.out.addByte(cx4);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cx4);
                            }
                            var cy4: Int;
                            cy4 = var1454.cy;
                            if (cy4 >= 0 && cy4 < 128) {
                                __ctx.out.addByte(cy4);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cy4);
                            }
                            var dirX4: Int;
                            dirX4 = var1454.dirX;
                            if (dirX4 >= 0 && dirX4 < 128) {
                                __ctx.out.addByte(dirX4);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirX4);
                            }
                            var dirY4: Int;
                            dirY4 = var1454.dirY;
                            if (dirY4 >= 0 && dirY4 < 128) {
                                __ctx.out.addByte(dirY4);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(dirY4);
                            }
                        }
                    }
                }
            }
            var vWallRocksCountMul: Float = v.wallRocksCountMul;
            __ctx.out.addFloat(vWallRocksCountMul);
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("headlaserTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("headlaserTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("overrideHeadlaserTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("overrideHeadlaserTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("laserS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("actualTl");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj([{ name: "pf", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "pos", opt: false, type: hxbit.PropTypeDesc.PInt }]) : Dynamic)));
        schema.fieldsNames.push("targetIndex");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("queueCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("targetHLPf");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.DookuBreakableFloor"));
        schema.fieldsNames.push("targetStpPf");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.DookuBreakableFloor"));
        schema.fieldsNames.push("onWall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("pickedWallIdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("basePos");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("fireCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isGoingBg");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isOnBg");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("magmaBall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.dooku.DookuMagmaBall"));
        schema.fieldsNames.push("batPickedDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("targetGrabPf");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.DookuBreakableFloor"));
        schema.fieldsNames.push("grabS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("currentBossCells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hardModeBaseMult");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curAction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuBeastAction"));
        schema.fieldsNames.push("nextAnticipatedAttack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuBeastAction"));
        schema.fieldsNames.push("forcedNextAttack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuBeastAction"));
        schema.fieldsNames.push("bossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "batVolleyCountMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "batVolleyDelayMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "batVolleyHeightMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "batVolleyWaveDelay", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "bigLaserPlatformDestroyDelay", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "bigLaserPlatformMoveMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "fireballDelayMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "firepillarCountMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "grabHeal", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "highBatVolleys", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(([{ name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "cy", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirX", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirY", opt: false, type: hxbit.PropTypeDesc.PInt }])) : Dynamic)) }, { name: "laserDurationMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "laserSpeedMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "lowBatVolleys", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(([{ name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "cy", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirX", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirY", opt: false, type: hxbit.PropTypeDesc.PInt }])) : Dynamic)) }, { name: "phaseAttackFireballMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "spawnMobMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "vertBatVolleys", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(([{ name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "cy", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirX", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "dirY", opt: false, type: hxbit.PropTypeDesc.PInt }])) : Dynamic)) }, { name: "wallRocksCountMul", opt: false, type: hxbit.PropTypeDesc.PFloat }]));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.DookuBeast.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.laserS = 0.0;
        this.wallPos = ([] : Array<tool.CPoint>);
        this.onWall = false;
        this.aerialSpawnPos = ([] : Array<tool.CPoint>);
        this.isGoingBg = false;
        this.isOnBg = false;
        this.grabS = 0.0;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.firePillarCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.headlaserTargetX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.headlaserTargetY = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.overrideHeadlaserTargetX = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.overrideHeadlaserTargetY = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.laserS = float5;
        var var108: Int = __ctx.input.get(__ctx.inPos++);
        if (var108 == 128) {
            var108 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var15: Array<{ var pf: Int; var pos: Int; }>;
        if (var108 == 0) {
            var15 = null;
        } else {
            var15 = ([] : Array<{ var pf: Int; var pos: Int; }>);
            var var119: Int = var108 - 1;
            for (var18 in 0...var119) {
                var var122: Int;
                var122 = __ctx.input.get(__ctx.inPos++);
                if (var122 == 128) {
                    var122 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e0: { var pf: Int; var pos: Int; };
                if (var122 == 0) {
                    e0 = null;
                } else {
                    var var135: Int;
                    var135 = __ctx.input.get(__ctx.inPos++);
                    if (var135 == 128) {
                        var135 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    var var145: Int;
                    var145 = __ctx.input.get(__ctx.inPos++);
                    if (var145 == 128) {
                        var145 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    e0 = { pf: var135, pos: var145 };
                }
                var15[var18] = e0;
            }
        }
        this.actualTl = var15;
        var var158: Int = __ctx.input.get(__ctx.inPos++);
        if (var158 == 128) {
            var158 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.targetIndex = var158;
        var var170: Int = __ctx.input.get(__ctx.inPos++);
        if (var170 == 128) {
            var170 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.queueCount = var170;
        this.targetHLPf = (cast __ctx.getRef(en.inter.DookuBreakableFloor, en.inter.DookuBreakableFloor.__clid) : en.inter.DookuBreakableFloor);
        this.targetStpPf = (cast __ctx.getRef(en.inter.DookuBreakableFloor, en.inter.DookuBreakableFloor.__clid) : en.inter.DookuBreakableFloor);
        this.onWall = __ctx.input.get(__ctx.inPos++) != 0;
        var var194: Int = __ctx.input.get(__ctx.inPos++);
        if (var194 == 128) {
            var194 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.pickedWallIdx = var194;
        this.basePos = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var var208: Int = __ctx.input.get(__ctx.inPos++);
        if (var208 == 128) {
            var208 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fireCount = var208;
        this.isGoingBg = __ctx.input.get(__ctx.inPos++) != 0;
        this.isOnBg = __ctx.input.get(__ctx.inPos++) != 0;
        this.magmaBall = (cast __ctx.getRef(en.mob.boss.dooku.DookuMagmaBall, en.mob.boss.dooku.DookuMagmaBall.__clid) : en.mob.boss.dooku.DookuMagmaBall);
        var var236: Int = __ctx.input.get(__ctx.inPos++);
        if (var236 == 128) {
            var236 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.batPickedDir = var236;
        this.targetGrabPf = (cast __ctx.getRef(en.inter.DookuBreakableFloor, en.inter.DookuBreakableFloor.__clid) : en.inter.DookuBreakableFloor);
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.grabS = float6;
        var var258: Int = __ctx.input.get(__ctx.inPos++);
        if (var258 == 128) {
            var258 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentBossCells = var258;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hardModeBaseMult = float7;
        var __e: en.mob.boss.DookuBeastAction = hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doUnserialize(__ctx);
        this.curAction = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doUnserialize(__ctx);
        this.nextAnticipatedAttack = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_DookuBeastAction.doUnserialize(__ctx);
        this.forcedNextAttack = __e;
        var var275: Int = __ctx.input.get(__ctx.inPos++);
        if (var275 == 128) {
            var275 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var275;
        if (var275 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }> = null;
            var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }> = null;
            var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }> = null;
            var float8: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var batVolleyCountMul: Float = float8;
            var float9: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var batVolleyDelayMul: Float = float9;
            var float10: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var batVolleyHeightMul: Float = float10;
            var float11: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var batVolleyWaveDelay: Float = float11;
            var float12: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var bigLaserPlatformDestroyDelay: Float = float12;
            var float13: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var bigLaserPlatformMoveMul: Float = float13;
            var enabled: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var float14: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var fireballDelayMul: Float = float14;
            var float15: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var firepillarCountMul: Float = float15;
            var grabHeal: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var e1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; };
            if (fbits & 1 != 0) {
                var var343: Int;
                var343 = __ctx.input.get(__ctx.inPos++);
                if (var343 == 128) {
                    var343 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var59: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                if (var343 == 0) {
                    var59 = null;
                } else {
                    var59 = ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>);
                    var var358: Int;
                    var358 = var343 - 1;
                    for (var60 in 0...var358) {
                        var var361: Int;
                        var361 = __ctx.input.get(__ctx.inPos++);
                        if (var361 == 128) {
                            var361 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var361 == 0) {
                            e1 = null;
                        } else {
                            var var374: Int;
                            var374 = __ctx.input.get(__ctx.inPos++);
                            if (var374 == 128) {
                                var374 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var384: Int;
                            var384 = __ctx.input.get(__ctx.inPos++);
                            if (var384 == 128) {
                                var384 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var394: Int;
                            var394 = __ctx.input.get(__ctx.inPos++);
                            if (var394 == 128) {
                                var394 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var404: Int;
                            var404 = __ctx.input.get(__ctx.inPos++);
                            if (var404 == 128) {
                                var404 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            e1 = { cx: var374, cy: var384, dirX: var394, dirY: var404 };
                        }
                        var59[var60] = e1;
                    }
                }
                highBatVolleys = var59;
            }
            var float16: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var laserDurationMul: Float = float16;
            var float17: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var laserSpeedMul: Float = float17;
            var e11: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; };
            if (fbits & 2 != 0) {
                var var430: Int;
                var430 = __ctx.input.get(__ctx.inPos++);
                if (var430 == 128) {
                    var430 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var440: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                if (var430 == 0) {
                    var440 = null;
                } else {
                    var440 = ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>);
                    var var446: Int;
                    var446 = var430 - 1;
                    for (var447 in 0...var446) {
                        var var452: Int;
                        var452 = __ctx.input.get(__ctx.inPos++);
                        if (var452 == 128) {
                            var452 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var65: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; };
                        if (var452 == 0) {
                            e1 = null;
                            var65 = e1;
                        } else {
                            var var467: Int;
                            var467 = __ctx.input.get(__ctx.inPos++);
                            if (var467 == 128) {
                                var467 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var479: Int;
                            var479 = __ctx.input.get(__ctx.inPos++);
                            if (var479 == 128) {
                                var479 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var491: Int;
                            var491 = __ctx.input.get(__ctx.inPos++);
                            if (var491 == 128) {
                                var491 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var503: Int;
                            var503 = __ctx.input.get(__ctx.inPos++);
                            if (var503 == 128) {
                                var503 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            e11 = { cx: var467, cy: var479, dirX: var491, dirY: var503 };
                            var65 = e11;
                        }
                        var440[var447] = var65;
                    }
                }
                lowBatVolleys = var440;
            }
            var float18: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var phaseAttackFireballMul: Float = float18;
            var float19: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var spawnMobMul: Float = float19;
            if (fbits & 4 != 0) {
                var var530: Int;
                var530 = __ctx.input.get(__ctx.inPos++);
                if (var530 == 128) {
                    var530 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var540: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>;
                if (var530 == 0) {
                    var540 = null;
                } else {
                    var540 = ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>);
                    var var546: Int;
                    var546 = var530 - 1;
                    for (var547 in 0...var546) {
                        var var552: Int;
                        var552 = __ctx.input.get(__ctx.inPos++);
                        if (var552 == 128) {
                            var552 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var651: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; };
                        if (var552 == 0) {
                            e1 = null;
                            var651 = e1;
                        } else {
                            var var567: Int;
                            var567 = __ctx.input.get(__ctx.inPos++);
                            if (var567 == 128) {
                                var567 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var579: Int;
                            var579 = __ctx.input.get(__ctx.inPos++);
                            if (var579 == 128) {
                                var579 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var591: Int;
                            var591 = __ctx.input.get(__ctx.inPos++);
                            if (var591 == 128) {
                                var591 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var603: Int;
                            var603 = __ctx.input.get(__ctx.inPos++);
                            if (var603 == 128) {
                                var603 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            e11 = { cx: var567, cy: var579, dirX: var591, dirY: var603 };
                            var651 = e11;
                        }
                        var540[var547] = var651;
                    }
                }
                vertBatVolleys = var540;
            }
            var wallRocksCountMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.bossRushModifiers = { batVolleyCountMul: batVolleyCountMul, batVolleyDelayMul: batVolleyDelayMul, batVolleyHeightMul: batVolleyHeightMul, batVolleyWaveDelay: batVolleyWaveDelay, bigLaserPlatformDestroyDelay: bigLaserPlatformDestroyDelay, bigLaserPlatformMoveMul: bigLaserPlatformMoveMul, enabled: enabled, fireballDelayMul: fireballDelayMul, firepillarCountMul: firepillarCountMul, grabHeal: grabHeal, highBatVolleys: highBatVolleys, laserDurationMul: laserDurationMul, laserSpeedMul: laserSpeedMul, lowBatVolleys: lowBatVolleys, phaseAttackFireballMul: phaseAttackFireballMul, spawnMobMul: spawnMobMul, vertBatVolleys: vertBatVolleys, wallRocksCountMul: wallRocksCountMul };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.DookuBeast.__eclids;
    }

    public static function __anon_26698(var0: (Void -> Tween)): Void {
        var0();
    }

    public static function __anon_29268(): Void {
    }

    public static function __anon_29269(): Void {
    }

    public static function __anon_29277(r: __ClosureCtx_14684, atk: Float): Void {
        var var6: Bool = (switch (r) { case __ClosureCtx_14684.Ctx(_, __param, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (r) { case __ClosureCtx_14684.Ctx(__param, _, _): __param; }).chargeF;
            var var19: Float = (chargeF2 > 0.0 ? (switch (r) { case __ClosureCtx_14684.Ctx(__param, _, _): __param; }).framesToSec((switch (r) { case __ClosureCtx_14684.Ctx(__param, _, _): __param; }).chargeF) : 0.0);
            if (var19 <= 0.32) {
                (switch (r) { case __ClosureCtx_14684.Ctx(_, _, __param): __param; })._level.fx.attackAnnounceFree((switch (r) { case __ClosureCtx_14684.Ctx(_, _, __param): __param; }).get_headX(), (switch (r) { case __ClosureCtx_14684.Ctx(_, _, __param): __param; }).get_headY(), null);
                var var25: Array<Dynamic>;
                var25 = (switch (r) { case __ClosureCtx_14684.Ctx(_, __param, _): __param; });
                var25[0] = true;
            }
        }
    }

    public static function __anon_29281(_arg: __ClosureCtx_14692, this_: Float): Void {
        (switch (_arg) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = (__anon_29282).bind(_arg);
    }

    public static function __anon_29282(arg0: __ClosureCtx_14692): Void {
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.visible = true;
        var sprite3: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        var queue11: spine.AnimationState.EventQueue;
        var var31: Float;
        var var40: Float;
        var var240: Int;
        var var282: Int;
        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = sprite3.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("atkLaserHit");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLaserHit");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var3: Bool = true;
            var var22: spine.AnimationState.TrackEntry;
            if (animState2.tracks.length > 0) {
                var22 = animState2.tracks[0];
            } else {
                var tracks4: Array<Dynamic>;
                tracks4 = animState2.tracks;
                var length5: Int;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var22.mixingFrom;
                    var queue9: spine.AnimationState.EventQueue;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var22);
                    var queue10: spine.AnimationState.EventQueue;
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var22);
                    queue10.AnimationState_this.animationsChanged = true;
                    var var129: spine.AnimationState.TrackEntry;
                    var129 = var22.next;
                    while (var129 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(var129);
                        var129 = var129.next;
                    }
                    var22.next = null;
                    var22 = var22.mixingFrom;
                    var3 = false;
                } else {
                    var var138: spine.AnimationState.TrackEntry;
                    var138 = var22.next;
                    while (var138 != null) {
                        var queue12: spine.AnimationState.EventQueue;
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var138);
                        var138 = var138.next;
                    }
                    var22.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            var var167: Float;
            if (var22 == null) {
                var167 = 0.0;
            } else {
                var data3: spine.AnimationStateData;
                data3 = animState2.data;
                var animation3: spine.Animation;
                animation3 = var22.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                var31 = data3.defaultMix;
                var get4: Array<Dynamic>;
                get4 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var40 = var31;
                if (get4 != null) {
                    var length6: Int;
                    length6 = get4.length;
                    for (var181 in 0...length6) {
                        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                        var41 = get4[var181];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var167 = var40;
            }
            obtain3.mixDuration = var167;
            var var43: spine.AnimationState.TrackEntry;
            if (animState2.tracks.length > 0) {
                var43 = animState2.tracks[0];
            } else {
                var tracks5: Array<Dynamic>;
                tracks5 = animState2.tracks;
                var length7: Int;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var43 != null) {
                if (var3) {
                    var queue13: spine.AnimationState.EventQueue;
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var43);
                }
                obtain3.mixingFrom = var43;
                obtain3.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                var timelinesRotation3: Array<Float>;
                timelinesRotation3 = var43.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            var drainDisabled2: Bool = queue15.drainDisabled;
            if (!drainDisabled2) {
                queue15.drainDisabled = true;
                var objects5: Array<Dynamic>;
                objects5 = queue15.objects;
                var listeners3: Array<Dynamic>;
                listeners3 = queue15.AnimationState_this.listeners;
                var var237: Int;
                var237 = 0;
                while (var237 < objects5.length) {
                    var dyn4: Dynamic;
                    dyn4 = objects5[var237];
                    var240 = cast(dyn4, Int);
                    var dyn5: Dynamic;
                    dyn5 = objects5[var237 + 1];
                    var var244: spine.AnimationState.TrackEntry;
                    var244 = dyn5;
                    if (true) {
                        var var247: Int;
                        var var255: Int;
                        var var264: Int;
                        var var272: Int;
                        var var293: Int;
                        var var300: Int;
                        var dyn6: Dynamic;
                        var var52: spine.Event;
                        var var306: Int;
                        switch (var240) {
                            case 0:
                                if (var244.listener != null) {
                                    var244.listener.start(var244);
                                }
                                var247 = 0;
                                while (var247 < listeners3.length) {
                                    listeners3[var247].start(var244);
                                    var247++;
                                }
                            case 1:
                                if (var244.listener != null) {
                                    var244.listener.interrupt(var244);
                                }
                                var255 = 0;
                                while (var255 < listeners3.length) {
                                    listeners3[var255].interrupt(var244);
                                    var255++;
                                }
                            case 2:
                                if (var244.listener != null) {
                                    var244.listener.end(var244);
                                }
                                var264 = 0;
                                while (var264 < listeners3.length) {
                                    listeners3[var264].end(var244);
                                    var264++;
                                }
                                if (var244.listener != null) {
                                    var244.listener.dispose(var244);
                                }
                                var272 = 0;
                                while (var272 < listeners3.length) {
                                    listeners3[var272].dispose(var244);
                                    var272++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var244);
                            case 3:
                                if (var244.listener != null) {
                                    var244.listener.dispose(var244);
                                }
                                var282 = 0;
                                while (var282 < listeners3.length) {
                                    listeners3[var282].dispose(var244);
                                    var282++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var244);
                            case 4:
                                if (var244.listener != null) {
                                    var244.listener.complete(var244);
                                }
                                var293 = 0;
                                while (var293 < listeners3.length) {
                                    listeners3[var293].complete(var244);
                                    var293++;
                                }
                            case 5:
                                var300 = var237;
                                var237++;
                                dyn6 = objects5[var300 + 2];
                                var52 = dyn6;
                                if (var244.listener != null) {
                                    var244.listener.event(var244, var52);
                                }
                                var306 = 0;
                                while (var306 < listeners3.length) {
                                    listeners3[var306].event(var244, var52);
                                    var306++;
                                }
                        }
                    }
                    var237 += 2;
                }
                var objects4: Array<Dynamic>;
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var89: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var99: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var queue11: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var42: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var212: Int;
        var dyn: Dynamic;
        var var215: Int;
        var dyn2: Dynamic;
        var var219: spine.AnimationState.TrackEntry;
        var var223: Int;
        var var231: Int;
        var var240: Int;
        var var248: Int;
        var var258: Int;
        var var269: Int;
        var var276: Int;
        var dyn3: Dynamic;
        var var51: spine.Event;
        var var282: Int;
        var objects2: Array<Dynamic>;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var61: Bool = true;
            if (animState.tracks.length > 0) {
                var21 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState.tracks[0] = var21.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var21);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var21);
                    queue3.AnimationState_this.animationsChanged = true;
                    var89 = var21.next;
                    while (var89 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var89);
                        var89 = var89.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var61 = false;
                } else {
                    var99 = var21.next;
                    while (var99 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var99);
                        var99 = var99.next;
                    }
                    var21.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var21 == null) {
                queue11 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var21.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var39 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var145 in 0...length3) {
                        var40 = get2[var145];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                queue11 = var39;
            }
            obtain2.mixDuration = queue11;
            if (animState.tracks.length > 0) {
                var42 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var42 = null;
            }
            animState.tracks[0] = obtain2;
            if (var42 != null) {
                if (var61) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var42);
                }
                obtain2.mixingFrom = var42;
                obtain2.mixTime = 0.0;
                if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                }
                timelinesRotation2 = var42.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var212 = 0;
                while (var212 < objects3.length) {
                    dyn = objects3[var212];
                    var215 = cast(dyn, Int);
                    dyn2 = objects3[var212 + 1];
                    var219 = dyn2;
                    if (true) {
                        switch (var215) {
                            case 0:
                                if (var219.listener != null) {
                                    var219.listener.start(var219);
                                }
                                var223 = 0;
                                while (var223 < listeners2.length) {
                                    listeners2[var223].start(var219);
                                    var223++;
                                }
                            case 1:
                                if (var219.listener != null) {
                                    var219.listener.interrupt(var219);
                                }
                                var231 = 0;
                                while (var231 < listeners2.length) {
                                    listeners2[var231].interrupt(var219);
                                    var231++;
                                }
                            case 2:
                                if (var219.listener != null) {
                                    var219.listener.end(var219);
                                }
                                var240 = 0;
                                while (var240 < listeners2.length) {
                                    listeners2[var240].end(var219);
                                    var240++;
                                }
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var248 = 0;
                                while (var248 < listeners2.length) {
                                    listeners2[var248].dispose(var219);
                                    var248++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var219);
                            case 3:
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var258 = 0;
                                while (var258 < listeners2.length) {
                                    listeners2[var258].dispose(var219);
                                    var258++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var219);
                            case 4:
                                if (var219.listener != null) {
                                    var219.listener.complete(var219);
                                }
                                var269 = 0;
                                while (var269 < listeners2.length) {
                                    listeners2[var269].complete(var219);
                                    var269++;
                                }
                            case 5:
                                var276 = var212;
                                var212++;
                                dyn3 = objects3[var276 + 2];
                                var51 = dyn3;
                                if (var219.listener != null) {
                                    var219.listener.event(var219, var51);
                                }
                                var282 = 0;
                                while (var282 < listeners2.length) {
                                    listeners2[var282].event(var219, var51);
                                    var282++;
                                }
                        }
                    }
                    var212 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = null;
    };
        var var320: Int = Std.int((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).headlaserTargetX / 24.0);
        var pf: en.inter.DookuBreakableFloor = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).getPfOnXPos(var320, false);
        if (pf != null) {
            var31 = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.move, Float);
            var31 *= (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).bossRushModifiers.bigLaserPlatformMoveMul;
            pf.addForce(var31);
            pf.laserImpactFeedback();
        }
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cd;
        var31 = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float);
        var31 *= (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cd.baseFps;
        cd2._setF(197132288, var31, false);
        var gameController: tool.Controller.ControllerAccess = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.3, cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float));
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.viewport.shakeS(2.0, 2.0, cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float));
        var var373: Null<Float> = 0.45;
        var31 = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float);
        var31 /= 1.5;
        var var378: Null<Float> = var31;
        if (var378 == null) {
            var378 = 0.1;
        }
        if (var373 == null) {
            var373 = 0.35;
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.fx.customMask(16711680, cast(var373, Float), 0.04, cast(var378, Float), cast(var378, Float) * 1.5, null);
        (switch (arg0) { case __ClosureCtx_14692.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
        var e: Event = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.65, null, null);
        e.holdWhile((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).isLasering, true, 0.2, null);
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.unlockHead();
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.waitSprFor(cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float));
        var propsDuration: Float = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.props.duration, Float);
        var var42: Float = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onHeroLaserInf.lockAiAfter;
        var42 *= (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).resetAndWait(propsDuration + var42);
        var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).delayer.addS(null, function() {
        var var5: Int = Std.int((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).headlaserTargetX / 24.0);
        var pf: en.inter.DookuBreakableFloor = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).getPfOnXPos(var5, false);
        if (pf != null) {
            pf.killPf(null);
        }
    }, (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).bossRushModifiers.bigLaserPlatformDestroyDelay);
            var var93: en.inter.DookuBreakableFloor = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).floatingPlatforms[1];
            if (pf != var93 && (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).floatingPlatforms[1].cd.fastCheck.exists(834666496)) {
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).floatingPlatforms[1].respawn();
            }
        }
    }

    public static function __anon_29285(arg0: __ClosureCtx_14695): Void {
        if ((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetHLPf == null) {
            var var29: Float = (switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).lockAiAfter * (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).get_diffReduc();
            (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).resetAndWait(var29);
        } else {
            (switch (arg0) { case __ClosureCtx_14695.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null);
            (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite.lerpGlowColorTo(16759927, 16730441);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).cd;
            cd2._setF(1614807040, (switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).charge * (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).cd.baseFps, false);
            var var56: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_14695.Ctx(_, _, _, __param): __param; });
            var56[0] = false;
        }
    }

    public static function __anon_29287(arg0: __ClosureCtx_14697, inf: Float): Void {
        var var5: Float;
        if ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetHLPf == null) {
            var5 = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).lockAiAfter;
            var5 *= (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
            (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait(var5);
            return;
        }
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).cd;
        var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).cd;
        var5 = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration, Float);
        var5 *= (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
        var5 *= cd3.baseFps;
        cd2._setF(195035136, var5, false);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        var var63: Null<Float> = 0.15;
        var var24: Null<Float> = 0.3;
        if (var24 == null) {
            var24 = 0.1;
        }
        if (var63 == null) {
            var63 = 0.35;
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.fx.customMask(16711680, cast(var63, Float), 0.04, cast(var24, Float), cast(var24, Float) * 1.5, null);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        var e: Event = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        e.holdWhile((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).isLasering, true, 0.2, null);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite.resetGlowToBaseColor();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).head.unlockHead();
        var var89: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
        var var15: Float = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).lockAiAfter;
        var15 *= (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait(var89 + var15);
    }

    public static function __anon_29292(arg0: __ClosureCtx_14697, inf: Float): Void {
        if ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf == null) {
            (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).lockAiAfter);
            (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).stompFxWarningTop = null;
        }
        var sprite5: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite;
        var tracks8: Array<Dynamic>;
        var length11: Int;
        var animation5: spine.Animation;
        var timelinesRotation5: Array<Float>;
        var var242: spine.AnimationState.TrackEntry;
        var var246: Int;
        var var271: Int;
        var var299: Int;
        if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
            var animState4: spine.AnimationState = sprite5.anim.state;
            var findAnimation5: spine.Animation = animState4.data.skeletonData.findAnimation("atkLandingPlatformImpactFromtop");
            if (findAnimation5 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformImpactFromtop");
            }
            if (findAnimation5 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var84: Bool = true;
            var var27: spine.AnimationState.TrackEntry;
            if (animState4.tracks.length > 0) {
                var27 = animState4.tracks[0];
            } else {
                tracks8 = animState4.tracks;
                length11 = tracks8.length;
                if (length11 > 1) {
                    tracks8.splice(1, 1 - length11);
                } else {
                    if (length11 < 1) {
                        tracks8[1 - 1] = null;
                    }
                }
                var27 = null;
            }
            if (var27 != null) {
                if (var27.nextTrackLast == -1.0) {
                    animState4.tracks[0] = var27.mixingFrom;
                    var queue23: spine.AnimationState.EventQueue;
                    queue23 = animState4.queue;
                    queue23.objects.push(1);
                    queue23.objects.push(var27);
                    var queue24: spine.AnimationState.EventQueue;
                    queue24 = animState4.queue;
                    queue24.objects.push(2);
                    queue24.objects.push(var27);
                    queue24.AnimationState_this.animationsChanged = true;
                    var var112: spine.AnimationState.TrackEntry;
                    var112 = var27.next;
                    while (var112 != null) {
                        var queue25: spine.AnimationState.EventQueue;
                        queue25 = animState4.queue;
                        queue25.objects.push(3);
                        queue25.objects.push(var112);
                        var112 = var112.next;
                    }
                    var27.next = null;
                    var27 = var27.mixingFrom;
                    var84 = false;
                } else {
                    var var122: spine.AnimationState.TrackEntry;
                    var122 = var27.next;
                    while (var122 != null) {
                        var queue26: spine.AnimationState.EventQueue;
                        queue26 = animState4.queue;
                        queue26.objects.push(3);
                        queue26.objects.push(var122);
                        var122 = var122.next;
                    }
                    var27.next = null;
                }
            }
            var obtain5: spine.AnimationState.TrackEntry = animState4.trackEntryPool.obtain();
            obtain5.trackIndex = 0;
            obtain5.animation = findAnimation5;
            obtain5.loop = false;
            obtain5.eventThreshold = 0.0;
            obtain5.attachmentThreshold = 0.0;
            obtain5.drawOrderThreshold = 0.0;
            obtain5.animationStart = 0.0;
            obtain5.animationEnd = findAnimation5.getDuration();
            obtain5.animationLast = -1.0;
            obtain5.nextAnimationLast = -1.0;
            obtain5.delay = 0.0;
            obtain5.trackTime = 0.0;
            obtain5.trackLast = -1.0;
            obtain5.nextTrackLast = -1.0;
            obtain5.trackEnd = 999999999.0;
            obtain5.timeScale = 1.0;
            obtain5.alpha = 1.0;
            obtain5.interruptAlpha = 1.0;
            obtain5.mixTime = 0.0;
            var var153: Float;
            if (var27 == null) {
                var153 = 0.0;
            } else {
                var data5: spine.AnimationStateData;
                data5 = animState4.data;
                animation5 = var27.animation;
                if (animation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data5.tempAnimationStateDataKey.a1 = animation5;
                data5.tempAnimationStateDataKey.a2 = findAnimation5;
                var tempAnimationStateDataKey5: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey5 = data5.tempAnimationStateDataKey;
                var defaultMix5: Float;
                defaultMix5 = data5.defaultMix;
                var get5: Array<Dynamic>;
                get5 = data5.animationToMixTime.get(tempAnimationStateDataKey5.getHashCode());
                var var45: Float;
                var45 = defaultMix5;
                if (get5 != null) {
                    var length12: Int;
                    length12 = get5.length;
                    for (var168 in 0...length12) {
                        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                        var46 = get5[var168];
                        if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey5)) {
                            var45 = cast(var46.value, Float);
                            break;
                        }
                    }
                }
                var153 = var45;
            }
            obtain5.mixDuration = var153;
            var var48: spine.AnimationState.TrackEntry;
            if (animState4.tracks.length > 0) {
                var48 = animState4.tracks[0];
            } else {
                var tracks9: Array<Dynamic>;
                tracks9 = animState4.tracks;
                var length13: Int;
                length13 = tracks9.length;
                if (length13 > 1) {
                    tracks9.splice(1, 1 - length13);
                } else {
                    if (length13 < 1) {
                        tracks9[1 - 1] = null;
                    }
                }
                var48 = null;
            }
            animState4.tracks[0] = obtain5;
            if (var48 != null) {
                if (var84) {
                    var queue27: spine.AnimationState.EventQueue;
                    queue27 = animState4.queue;
                    queue27.objects.push(1);
                    queue27.objects.push(var48);
                }
                obtain5.mixingFrom = var48;
                obtain5.mixTime = 0.0;
                if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                    obtain5.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
                }
                timelinesRotation5 = var48.timelinesRotation;
                (cast timelinesRotation5.splice(0, timelinesRotation5.length) : Array<Float>);
            }
            var queue28: spine.AnimationState.EventQueue = animState4.queue;
            queue28.objects.push(0);
            queue28.objects.push(obtain5);
            queue28.AnimationState_this.animationsChanged = true;
            var queue29: spine.AnimationState.EventQueue = animState4.queue;
            if (!queue29.drainDisabled) {
                queue29.drainDisabled = true;
                var objects11: Array<Dynamic>;
                objects11 = queue29.objects;
                var listeners5: Array<Dynamic>;
                listeners5 = queue29.AnimationState_this.listeners;
                var var235: Int;
                var235 = 0;
                while (var235 < objects11.length) {
                    var dyn10: Dynamic;
                    dyn10 = objects11[var235];
                    var var238: Int;
                    var238 = cast(dyn10, Int);
                    var dyn11: Dynamic;
                    dyn11 = objects11[var235 + 1];
                    var242 = dyn11;
                    if (true) {
                        var var254: Int;
                        var var263: Int;
                        var var281: Int;
                        var var292: Int;
                        var dyn12: Dynamic;
                        var var57: spine.Event;
                        var var305: Int;
                        switch (var238) {
                            case 0:
                                if (var242.listener != null) {
                                    var242.listener.start(var242);
                                }
                                var246 = 0;
                                while (var246 < listeners5.length) {
                                    listeners5[var246].start(var242);
                                    var246++;
                                }
                            case 1:
                                if (var242.listener != null) {
                                    var242.listener.interrupt(var242);
                                }
                                var254 = 0;
                                while (var254 < listeners5.length) {
                                    listeners5[var254].interrupt(var242);
                                    var254++;
                                }
                            case 2:
                                if (var242.listener != null) {
                                    var242.listener.end(var242);
                                }
                                var263 = 0;
                                while (var263 < listeners5.length) {
                                    listeners5[var263].end(var242);
                                    var263++;
                                }
                                if (var242.listener != null) {
                                    var242.listener.dispose(var242);
                                }
                                var271 = 0;
                                while (var271 < listeners5.length) {
                                    listeners5[var271].dispose(var242);
                                    var271++;
                                }
                                queue29.AnimationState_this.trackEntryPool.free(var242);
                            case 3:
                                if (var242.listener != null) {
                                    var242.listener.dispose(var242);
                                }
                                var281 = 0;
                                while (var281 < listeners5.length) {
                                    listeners5[var281].dispose(var242);
                                    var281++;
                                }
                                queue29.AnimationState_this.trackEntryPool.free(var242);
                            case 4:
                                if (var242.listener != null) {
                                    var242.listener.complete(var242);
                                }
                                var292 = 0;
                                while (var292 < listeners5.length) {
                                    listeners5[var292].complete(var242);
                                    var292++;
                                }
                            case 5:
                                var299 = var235;
                                var235++;
                                dyn12 = objects11[var299 + 2];
                                var57 = dyn12;
                                if (var242.listener != null) {
                                    var242.listener.event(var242, var57);
                                }
                                var305 = 0;
                                while (var305 < listeners5.length) {
                                    listeners5[var305].event(var242, var57);
                                    var305++;
                                }
                        }
                    }
                    var235 += 2;
                }
                var objects10: Array<Dynamic>;
                objects10 = queue29.objects;
                objects10.splice(0, objects10.length);
                queue29.drainDisabled = false;
            }
        }
        var var321: Int = Std.int((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_pfCenterX() / 24.0);
        var floorY: Int = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_floorY();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).setPosCase(var321, floorY, null, null);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.addForce(1.0);
        var gameController: tool.Controller.ControllerAccess = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.3, 0.2);
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = function() {
        var var22: spine.AnimationState.TrackEntry;
        var tracks6: Array<Dynamic>;
        var length8: Int;
        var queue16: spine.AnimationState.EventQueue;
        var queue17: spine.AnimationState.EventQueue;
        var var116: spine.AnimationState.TrackEntry;
        var queue18: spine.AnimationState.EventQueue;
        var objects7: Array<Dynamic>;
        var var126: spine.AnimationState.TrackEntry;
        var queue19: spine.AnimationState.EventQueue;
        var objects8: Array<Dynamic>;
        var var157: Float;
        var data4: spine.AnimationStateData;
        var animation4: spine.Animation;
        var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix4: Float;
        var get4: Array<Dynamic>;
        var var40: Float;
        var length9: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var var43: spine.AnimationState.TrackEntry;
        var tracks7: Array<Dynamic>;
        var length10: Int;
        var queue20: spine.AnimationState.EventQueue;
        var timelinesRotation4: Array<Float>;
        var objects9: Array<Dynamic>;
        var listeners4: Array<Dynamic>;
        var var239: Int;
        var dyn7: Dynamic;
        var var242: Int;
        var dyn8: Dynamic;
        var var246: spine.AnimationState.TrackEntry;
        var var250: Int;
        var var258: Int;
        var var267: Int;
        var var275: Int;
        var var280: spine.AnimationState;
        var var285: Int;
        var var291: spine.AnimationState;
        var var296: Int;
        var var303: Int;
        var dyn9: Dynamic;
        var var52: spine.Event;
        var var309: Int;
        var objects6: Array<Dynamic>;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var364: Float;
        var aRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var371: Float;
        var aRelativeTo: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var381: Float;
        var e1Radius: Float;
        var var383: Float;
        var aWidPx: Float;
        var var394: Float;
        var aRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var401: Float;
        var aRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var412: Float;
        var e1Radius2: Float;
        var var414: Float;
        var aWidPx2: Float;
        var var72: Bool;
        var var425: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var441: Float;
        var aRelativeTo7: Entity;
        var aRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var454: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var465: Float;
        var e1Hei: Float;
        var var469: Float;
        var e1Hei2: Float;
        var var473: Float;
        var aWidPx3: Float;
        var var74: Bool;
        var var485: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var501: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var514: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var525: Float;
        var e1Hei3: Float;
        var var529: Float;
        var e1Hei4: Float;
        var var533: Float;
        var aWidPx4: Float;
        var var361: Bool;
        var var547: Float;
        var aRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var554: Float;
        var aRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var565: Float;
        var e1Radius3: Float;
        var var567: Float;
        var aWidPx5: Float;
        var var573: Float;
        var aRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var580: Float;
        var aRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var591: Float;
        var e1Radius4: Float;
        var var593: Float;
        var aWidPx6: Float;
        var var598: Bool;
        var var600: Float;
        var aRelativeTo17: Entity;
        var aRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var616: Float;
        var aRelativeTo19: Entity;
        var aRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var629: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var640: Float;
        var e1Hei5: Float;
        var var644: Float;
        var e1Hei6: Float;
        var var648: Float;
        var aHeiPx: Float;
        var var653: Bool;
        var var655: Float;
        var aRelativeTo21: Entity;
        var aRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var671: Float;
        var aRelativeTo23: Entity;
        var aRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var684: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var695: Float;
        var e1Hei7: Float;
        var var699: Float;
        var e1Hei8: Float;
        var var703: Float;
        var aHeiPx2: Float;
        var var713: Float;
        var aRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var718: Float;
        var aRelativeTo26: Entity;
        var var729: Float;
        var aRelativeTo27: Entity;
        var aRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var743: Float;
        var aRelativeTo29: Entity;
        var aRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var757: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var771: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var777: Float;
        var e1Hei9: Float;
        var var781: Float;
        var aWidPx7: Float;
        var var794: Float;
        var e1Radius5: Float;
        var var796: Float;
        var aWidPx8: Float;
        var var798: Float;
        var e1Radius6: Float;
        var var809: Float;
        var aRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var814: Float;
        var aRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var828: Float;
        var aWidPx9: Float;
        var var832: Float;
        var e1Radius7: Float;
        var var839: Float;
        var aRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var844: Float;
        var aRelativeTo34: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var856: Float;
        var aWidPx10: Float;
        var var862: Float;
        var e1Radius8: Float;
        var var867: Bool;
        var var870: Float;
        var aRelativeTo35: Entity;
        var aRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var884: Float;
        var aRelativeTo37: Entity;
        var aRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var898: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var912: Float;
        var e1Hei10: Float;
        var var916: Float;
        var aHeiPx3: Float;
        var var920: Float;
        var e1Radius9: Float;
        var var925: Bool;
        var var928: Float;
        var aRelativeTo39: Entity;
        var aRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var942: Float;
        var aRelativeTo41: Entity;
        var aRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var956: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var970: Float;
        var e1Hei11: Float;
        var var974: Float;
        var aHeiPx4: Float;
        var var978: Float;
        var e1Radius10: Float;
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).stompFxWarningTop = null;
        var sprite4: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite;
        if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
            var animState3: spine.AnimationState = sprite4.anim.state;
            var findAnimation4: spine.Animation = animState3.data.skeletonData.findAnimation("atkLandingPlatformPostimpact");
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformPostimpact");
            }
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var88: Bool = true;
            if (animState3.tracks.length > 0) {
                var22 = animState3.tracks[0];
            } else {
                tracks6 = animState3.tracks;
                length8 = tracks6.length;
                if (length8 > 1) {
                    tracks6.splice(1, 1 - length8);
                } else {
                    if (length8 < 1) {
                        tracks6[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    animState3.tracks[0] = var22.mixingFrom;
                    queue16 = animState3.queue;
                    queue16.objects.push(1);
                    queue16.objects.push(var22);
                    queue17 = animState3.queue;
                    queue17.objects.push(2);
                    queue17.objects.push(var22);
                    queue17.AnimationState_this.animationsChanged = true;
                    var116 = var22.next;
                    while (var116 != null) {
                        queue18 = animState3.queue;
                        queue18.objects.push(3);
                        objects7 = queue18.objects;
                        queue18.objects.push(var116);
                        var116 = var116.next;
                    }
                    var22.next = null;
                    var22 = var22.mixingFrom;
                    var88 = false;
                } else {
                    var126 = var22.next;
                    while (var126 != null) {
                        queue19 = animState3.queue;
                        queue19.objects.push(3);
                        objects8 = queue19.objects;
                        queue19.objects.push(var126);
                        var126 = var126.next;
                    }
                    var22.next = null;
                }
            }
            var obtain4: spine.AnimationState.TrackEntry = animState3.trackEntryPool.obtain();
            obtain4.trackIndex = 0;
            obtain4.animation = findAnimation4;
            obtain4.loop = false;
            obtain4.eventThreshold = 0.0;
            obtain4.attachmentThreshold = 0.0;
            obtain4.drawOrderThreshold = 0.0;
            obtain4.animationStart = 0.0;
            obtain4.animationEnd = findAnimation4.getDuration();
            obtain4.animationLast = -1.0;
            obtain4.nextAnimationLast = -1.0;
            obtain4.delay = 0.0;
            obtain4.trackTime = 0.0;
            obtain4.trackLast = -1.0;
            obtain4.nextTrackLast = -1.0;
            obtain4.trackEnd = 999999999.0;
            obtain4.timeScale = 1.0;
            obtain4.alpha = 1.0;
            obtain4.interruptAlpha = 1.0;
            obtain4.mixTime = 0.0;
            if (var22 == null) {
                var157 = 0.0;
            } else {
                data4 = animState3.data;
                animation4 = var22.animation;
                if (animation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data4.tempAnimationStateDataKey.a1 = animation4;
                data4.tempAnimationStateDataKey.a2 = findAnimation4;
                tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                defaultMix4 = data4.defaultMix;
                get4 = data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                var40 = defaultMix4;
                if (get4 != null) {
                    length9 = get4.length;
                    for (var172 in 0...length9) {
                        var41 = get4[var172];
                        key2 = var41.key;
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                            value2 = var41.value;
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var157 = var40;
            }
            obtain4.mixDuration = var157;
            if (animState3.tracks.length > 0) {
                var43 = animState3.tracks[0];
            } else {
                tracks7 = animState3.tracks;
                length10 = tracks7.length;
                if (length10 > 1) {
                    tracks7.splice(1, 1 - length10);
                } else {
                    if (length10 < 1) {
                        tracks7[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            animState3.tracks[0] = obtain4;
            if (var43 != null) {
                if (var88) {
                    queue20 = animState3.queue;
                    queue20.objects.push(1);
                    queue20.objects.push(var43);
                }
                obtain4.mixingFrom = var43;
                obtain4.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation4 = var43.timelinesRotation;
                (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
            }
            var queue21: spine.AnimationState.EventQueue = animState3.queue;
            queue21.objects.push(0);
            queue21.objects.push(obtain4);
            queue21.AnimationState_this.animationsChanged = true;
            var queue22: spine.AnimationState.EventQueue = animState3.queue;
            if (!queue22.drainDisabled) {
                queue22.drainDisabled = true;
                objects9 = queue22.objects;
                listeners4 = queue22.AnimationState_this.listeners;
                var239 = 0;
                while (var239 < objects9.length) {
                    dyn7 = objects9[var239];
                    var242 = cast(dyn7, Int);
                    dyn8 = objects9[var239 + 1];
                    var246 = dyn8;
                    if (true) {
                        switch (var242) {
                            case 0:
                                if (var246.listener != null) {
                                    var246.listener.start(var246);
                                }
                                var250 = 0;
                                while (var250 < listeners4.length) {
                                    listeners4[var250].start(var246);
                                    var250++;
                                }
                            case 1:
                                if (var246.listener != null) {
                                    var246.listener.interrupt(var246);
                                }
                                var258 = 0;
                                while (var258 < listeners4.length) {
                                    listeners4[var258].interrupt(var246);
                                    var258++;
                                }
                            case 2:
                                if (var246.listener != null) {
                                    var246.listener.end(var246);
                                }
                                var267 = 0;
                                while (var267 < listeners4.length) {
                                    listeners4[var267].end(var246);
                                    var267++;
                                }
                                if (var246.listener != null) {
                                    var246.listener.dispose(var246);
                                }
                                var275 = 0;
                                while (var275 < listeners4.length) {
                                    listeners4[var275].dispose(var246);
                                    var275++;
                                }
                                var280 = queue22.AnimationState_this;
                                queue22.AnimationState_this.trackEntryPool.free(var246);
                            case 3:
                                if (var246.listener != null) {
                                    var246.listener.dispose(var246);
                                }
                                var285 = 0;
                                while (var285 < listeners4.length) {
                                    listeners4[var285].dispose(var246);
                                    var285++;
                                }
                                var291 = queue22.AnimationState_this;
                                queue22.AnimationState_this.trackEntryPool.free(var246);
                            case 4:
                                if (var246.listener != null) {
                                    var246.listener.complete(var246);
                                }
                                var296 = 0;
                                while (var296 < listeners4.length) {
                                    listeners4[var296].complete(var246);
                                    var296++;
                                }
                            case 5:
                                var303 = var239;
                                var239++;
                                dyn9 = objects9[var303 + 2];
                                var52 = dyn9;
                                if (var246.listener != null) {
                                    var246.listener.event(var246, var52);
                                }
                                var309 = 0;
                                while (var309 < listeners4.length) {
                                    listeners4[var309].event(var246, var52);
                                    var309++;
                                }
                        }
                    }
                    var239 += 2;
                }
                objects6 = queue22.objects;
                objects6.splice(0, objects6.length);
                queue22.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sbDookuFx, "fxAtkLandingPlateform/fxAtkLandingPlatformImpact", (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_pfCenterX(), ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_floorY() + 1) * 24, 1, false, 90, null, null);
        var r: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.distance, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setAbsolutePos((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_pfCenterX(), (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).targetStpPf.get_floorY() * 24);
        if ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._team == null) {
            e = null;
        } else {
            var var350: tool.Team = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._team;
            e = var350.opponentsIterator.reset(var350);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 != (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }) && e1.life > 0) {
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var364 = a.x;
                            } else {
                                aRelativeTo2 = a.relativeTo;
                                cx2 = aRelativeTo2.cx;
                                cx3 = aRelativeTo2.cx;
                                xr2 = aRelativeTo2.xr;
                                var371 = (cx3 + aRelativeTo2.xr) * 24.0;
                                aRelativeTo = a.relativeTo;
                                var364 = var371 + a.x * a.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var381 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var383 = var381 - e1.radius;
                            aWidPx = a.widPx;
                            if (var364 >= var383 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var394 = a.x;
                                } else {
                                    aRelativeTo3 = a.relativeTo;
                                    cx4 = aRelativeTo3.cx;
                                    cx5 = aRelativeTo3.cx;
                                    xr3 = aRelativeTo3.xr;
                                    var401 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    aRelativeTo4 = a.relativeTo;
                                    var394 = var401 + a.x * a.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var412 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var414 = var412 + e1.radius;
                                aWidPx2 = a.widPx;
                                var72 = var394 < var414 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var72 = false;
                            }
                            if (var72) {
                                if (a.relativeTo == null) {
                                    var425 = a.y;
                                } else {
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo6 = a.relativeTo;
                                        cy2 = aRelativeTo6.cy;
                                        cy3 = aRelativeTo6.cy;
                                        yr2 = aRelativeTo6.yr;
                                        var441 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        aRelativeTo7 = a.relativeTo;
                                        var425 = var441 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo8 = a.relativeTo;
                                        cy4 = aRelativeTo8.cy;
                                        cy5 = aRelativeTo8.cy;
                                        yr3 = aRelativeTo8.yr;
                                        var454 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        hei2 = aRelativeTo8.hei;
                                        var425 = var454 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var465 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var469 = var465 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var473 = var469 - e1.hei * 0.5;
                                aWidPx3 = a.widPx;
                                var74 = var425 >= var473 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var74 = false;
                            }
                            if (var74) {
                                if (a.relativeTo == null) {
                                    var485 = a.y;
                                } else {
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo10 = a.relativeTo;
                                        cy6 = aRelativeTo10.cy;
                                        cy7 = aRelativeTo10.cy;
                                        yr4 = aRelativeTo10.yr;
                                        var501 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        aRelativeTo11 = a.relativeTo;
                                        var485 = var501 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo12 = a.relativeTo;
                                        cy8 = aRelativeTo12.cy;
                                        cy9 = aRelativeTo12.cy;
                                        yr5 = aRelativeTo12.yr;
                                        var514 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        hei3 = aRelativeTo12.hei;
                                        var485 = var514 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var525 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var529 = var525 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var533 = var529 + e1.hei * 0.5;
                                aWidPx4 = a.widPx;
                                var361 = var485 < var533 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var361 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var547 = a.x;
                            } else {
                                aRelativeTo13 = a.relativeTo;
                                cx6 = aRelativeTo13.cx;
                                cx7 = aRelativeTo13.cx;
                                xr4 = aRelativeTo13.xr;
                                var554 = (cx7 + aRelativeTo13.xr) * 24.0;
                                aRelativeTo14 = a.relativeTo;
                                var547 = var554 + a.x * a.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var565 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var567 = var565 - e1.radius;
                            aWidPx5 = a.widPx;
                            if (var547 >= var567 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var573 = a.x;
                                } else {
                                    aRelativeTo15 = a.relativeTo;
                                    cx8 = aRelativeTo15.cx;
                                    cx9 = aRelativeTo15.cx;
                                    xr5 = aRelativeTo15.xr;
                                    var580 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    aRelativeTo16 = a.relativeTo;
                                    var573 = var580 + a.x * a.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var591 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var593 = var591 + e1.radius;
                                aWidPx6 = a.widPx;
                                var598 = var573 < var593 + a.widPx * 0.5;
                            } else {
                                var598 = false;
                            }
                            if (var598) {
                                if (a.relativeTo == null) {
                                    var600 = a.y;
                                } else {
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo18 = a.relativeTo;
                                        cy10 = aRelativeTo18.cy;
                                        cy11 = aRelativeTo18.cy;
                                        yr6 = aRelativeTo18.yr;
                                        var616 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        aRelativeTo19 = a.relativeTo;
                                        var600 = var616 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo20 = a.relativeTo;
                                        cy12 = aRelativeTo20.cy;
                                        cy13 = aRelativeTo20.cy;
                                        yr7 = aRelativeTo20.yr;
                                        var629 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        hei4 = aRelativeTo20.hei;
                                        var600 = var629 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var640 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var644 = var640 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var648 = var644 - e1.hei * 0.5;
                                aHeiPx = a.heiPx;
                                var653 = var600 >= var648 - a.heiPx * 0.5;
                            } else {
                                var653 = false;
                            }
                            if (var653) {
                                if (a.relativeTo == null) {
                                    var655 = a.y;
                                } else {
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo22 = a.relativeTo;
                                        cy14 = aRelativeTo22.cy;
                                        cy15 = aRelativeTo22.cy;
                                        yr8 = aRelativeTo22.yr;
                                        var671 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        aRelativeTo23 = a.relativeTo;
                                        var655 = var671 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo24 = a.relativeTo;
                                        cy16 = aRelativeTo24.cy;
                                        cy17 = aRelativeTo24.cy;
                                        yr9 = aRelativeTo24.yr;
                                        var684 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        hei5 = aRelativeTo24.hei;
                                        var655 = var684 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var695 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var699 = var695 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var703 = var699 + e1.hei * 0.5;
                                aHeiPx2 = a.heiPx;
                                var361 = var655 < var703 + a.heiPx * 0.5;
                            } else {
                                var361 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var713 = a.x;
                            } else {
                                aRelativeTo25 = a.relativeTo;
                                cx10 = aRelativeTo25.cx;
                                cx11 = aRelativeTo25.cx;
                                xr6 = aRelativeTo25.xr;
                                var718 = cx11 + aRelativeTo25.xr;
                                aRelativeTo26 = a.relativeTo;
                                var713 = var718 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var729 = a.y;
                            } else {
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo28 = a.relativeTo;
                                    cy18 = aRelativeTo28.cy;
                                    cy19 = aRelativeTo28.cy;
                                    yr10 = aRelativeTo28.yr;
                                    var743 = cy19 + aRelativeTo28.yr;
                                    aRelativeTo29 = a.relativeTo;
                                    var729 = var743 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo30 = a.relativeTo;
                                    cy20 = aRelativeTo30.cy;
                                    cy21 = aRelativeTo30.cy;
                                    yr11 = aRelativeTo30.yr;
                                    var757 = cy21 + aRelativeTo30.yr;
                                    hei6 = aRelativeTo30.hei;
                                    var729 = var757 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var771 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var777 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var781 = var777 - e1.hei * 0.5;
                            aWidPx7 = a.widPx;
                            var794 = a.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var796 = var794 + e1.radius;
                            aWidPx8 = a.widPx;
                            var798 = a.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var361 = (var713 - var771) * (var713 - var771) + (var729 - var781) * (var729 - var781) <= var796 * (var798 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var809 = a.x;
                            } else {
                                aRelativeTo31 = a.relativeTo;
                                cx12 = aRelativeTo31.cx;
                                cx13 = aRelativeTo31.cx;
                                xr7 = aRelativeTo31.xr;
                                var814 = cx13 + aRelativeTo31.xr;
                                aRelativeTo32 = a.relativeTo;
                                var809 = var814 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var828 = (e1Cx12 + e1.xr) * 24.0;
                            aWidPx9 = a.widPx;
                            var832 = var809 - a.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var828 >= var832 - e1.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var839 = a.x;
                                } else {
                                    aRelativeTo33 = a.relativeTo;
                                    cx14 = aRelativeTo33.cx;
                                    cx15 = aRelativeTo33.cx;
                                    xr8 = aRelativeTo33.xr;
                                    var844 = cx15 + aRelativeTo33.xr;
                                    aRelativeTo34 = a.relativeTo;
                                    var839 = var844 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var856 = e1Cx14 + e1.xr;
                                aWidPx10 = a.widPx;
                                var862 = var839 + a.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var867 = var856 * 24.0 < var862 + e1.radius * 0.75;
                            } else {
                                var867 = false;
                            }
                            if (var867) {
                                if (a.relativeTo == null) {
                                    var870 = a.y;
                                } else {
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo36 = a.relativeTo;
                                        cy22 = aRelativeTo36.cy;
                                        cy23 = aRelativeTo36.cy;
                                        yr12 = aRelativeTo36.yr;
                                        var884 = cy23 + aRelativeTo36.yr;
                                        aRelativeTo37 = a.relativeTo;
                                        var870 = var884 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo38 = a.relativeTo;
                                        cy24 = aRelativeTo38.cy;
                                        cy25 = aRelativeTo38.cy;
                                        yr13 = aRelativeTo38.yr;
                                        var898 = cy25 + aRelativeTo38.yr;
                                        hei7 = aRelativeTo38.hei;
                                        var870 = var898 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var912 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var916 = var912 - e1.hei * 0.5;
                                aHeiPx3 = a.heiPx;
                                var920 = var870 - a.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var925 = var916 >= var920 - e1.radius * 0.75;
                            } else {
                                var925 = false;
                            }
                            if (var925) {
                                if (a.relativeTo == null) {
                                    var928 = a.y;
                                } else {
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo40 = a.relativeTo;
                                        cy26 = aRelativeTo40.cy;
                                        cy27 = aRelativeTo40.cy;
                                        yr14 = aRelativeTo40.yr;
                                        var942 = cy27 + aRelativeTo40.yr;
                                        aRelativeTo41 = a.relativeTo;
                                        var928 = var942 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo42 = a.relativeTo;
                                        cy28 = aRelativeTo42.cy;
                                        cy29 = aRelativeTo42.cy;
                                        yr15 = aRelativeTo42.yr;
                                        var956 = cy29 + aRelativeTo42.yr;
                                        hei8 = aRelativeTo42.hei;
                                        var928 = var956 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var970 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var974 = var970 - e1.hei * 0.5;
                                aHeiPx4 = a.heiPx;
                                var978 = var928 + a.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var361 = var974 < var978 + e1.radius * 0.75;
                            } else {
                                var361 = false;
                            }
                        }
                    }
                } else {
                    var361 = false;
                }
            } else {
                var361 = false;
            }
            if (var361) {
                tool.atk.AttackUtils.createFromMobAndHit((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).power, null, e1);
            }
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).cameraTrackingDisabled = false;
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = function() {
        var animation5: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var tracks8: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var99: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var130: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var39: Float;
        var length6: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var42: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var212: Int;
        var dyn4: Dynamic;
        var var215: Int;
        var dyn5: Dynamic;
        var var219: spine.AnimationState.TrackEntry;
        var var223: Int;
        var var231: Int;
        var var240: Int;
        var var248: Int;
        var var258: Int;
        var var269: Int;
        var var276: Int;
        var dyn6: Dynamic;
        var timelinesRotation5: spine.Event;
        var var282: Int;
        var objects4: Array<Dynamic>;
        var sprite3: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite;
        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = sprite3.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("atkLandingPlatformEnd");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformEnd");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var61: Bool = true;
            if (animState2.tracks.length > 0) {
                animation5 = animState2.tracks[0];
            } else {
                tracks4 = animState2.tracks;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                animation5 = null;
            }
            if (animation5 != null) {
                if (animation5.nextTrackLast == -1.0) {
                    animState2.tracks[0] = animation5.mixingFrom;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(animation5);
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(animation5);
                    queue10.AnimationState_this.animationsChanged = true;
                    tracks8 = animation5.next;
                    while (tracks8 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(tracks8);
                        tracks8 = tracks8.next;
                    }
                    animation5.next = null;
                    animation5 = animation5.mixingFrom;
                    var61 = false;
                } else {
                    var99 = animation5.next;
                    while (var99 != null) {
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var99);
                        var99 = var99.next;
                    }
                    animation5.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            if (animation5 == null) {
                var130 = 0.0;
            } else {
                data3 = animState2.data;
                animation3 = animation5.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                defaultMix3 = data3.defaultMix;
                get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var39 = defaultMix3;
                if (get3 != null) {
                    length6 = get3.length;
                    for (var145 in 0...length6) {
                        var40 = get3[var145];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var130 = var39;
            }
            obtain3.mixDuration = var130;
            if (animState2.tracks.length > 0) {
                var42 = animState2.tracks[0];
            } else {
                tracks5 = animState2.tracks;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var42 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var42 != null) {
                if (var61) {
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var42);
                }
                obtain3.mixingFrom = var42;
                obtain3.mixTime = 0.0;
                if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                }
                timelinesRotation3 = var42.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                objects5 = queue15.objects;
                listeners3 = queue15.AnimationState_this.listeners;
                var212 = 0;
                while (var212 < objects5.length) {
                    dyn4 = objects5[var212];
                    var215 = cast(dyn4, Int);
                    dyn5 = objects5[var212 + 1];
                    var219 = dyn5;
                    if (true) {
                        switch (var215) {
                            case 0:
                                if (var219.listener != null) {
                                    var219.listener.start(var219);
                                }
                                var223 = 0;
                                while (var223 < listeners3.length) {
                                    listeners3[var223].start(var219);
                                    var223++;
                                }
                            case 1:
                                if (var219.listener != null) {
                                    var219.listener.interrupt(var219);
                                }
                                var231 = 0;
                                while (var231 < listeners3.length) {
                                    listeners3[var231].interrupt(var219);
                                    var231++;
                                }
                            case 2:
                                if (var219.listener != null) {
                                    var219.listener.end(var219);
                                }
                                var240 = 0;
                                while (var240 < listeners3.length) {
                                    listeners3[var240].end(var219);
                                    var240++;
                                }
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var248 = 0;
                                while (var248 < listeners3.length) {
                                    listeners3[var248].dispose(var219);
                                    var248++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var219);
                            case 3:
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var258 = 0;
                                while (var258 < listeners3.length) {
                                    listeners3[var258].dispose(var219);
                                    var258++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var219);
                            case 4:
                                if (var219.listener != null) {
                                    var219.listener.complete(var219);
                                }
                                var269 = 0;
                                while (var269 < listeners3.length) {
                                    listeners3[var269].complete(var219);
                                    var269++;
                                }
                            case 5:
                                var276 = var212;
                                var212++;
                                dyn6 = objects5[var276 + 2];
                                timelinesRotation5 = dyn6;
                                if (var219.listener != null) {
                                    var219.listener.event(var219, timelinesRotation5);
                                }
                                var282 = 0;
                                while (var282 < listeners3.length) {
                                    listeners3[var282].event(var219, timelinesRotation5);
                                    var282++;
                                }
                        }
                    }
                    var212 += 2;
                }
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = function() {
        var animation5: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var length11: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var101: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects8: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var42: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var dyn4: Int;
        var dyn: Dynamic;
        var var217: Int;
        var dyn2: Dynamic;
        var var221: spine.AnimationState.TrackEntry;
        var var225: Int;
        var queue22: Int;
        var var242: Int;
        var var250: Int;
        var var260: Int;
        var var271: Int;
        var var278: Int;
        var dyn3: Dynamic;
        var timelinesRotation5: spine.Event;
        var var284: Int;
        var objects2: Array<Dynamic>;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var63: Bool = true;
            if (animState.tracks.length > 0) {
                animation5 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                animation5 = null;
            }
            if (animation5 != null) {
                if (animation5.nextTrackLast == -1.0) {
                    animState.tracks[0] = animation5.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(animation5);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(animation5);
                    queue3.AnimationState_this.animationsChanged = true;
                    length11 = animation5.next;
                    while (length11 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(length11);
                        length11 = length11.next;
                    }
                    animation5.next = null;
                    animation5 = animation5.mixingFrom;
                    var63 = false;
                } else {
                    var101 = animation5.next;
                    while (var101 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var101);
                        var101 = var101.next;
                    }
                    animation5.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (animation5 == null) {
                objects8 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = animation5.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var39 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var147 in 0...length3) {
                        var40 = get2[var147];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                objects8 = var39;
            }
            obtain2.mixDuration = objects8;
            if (animState.tracks.length > 0) {
                var42 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var42 = null;
            }
            animState.tracks[0] = obtain2;
            if (var42 != null) {
                if (var63) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var42);
                }
                obtain2.mixingFrom = var42;
                obtain2.mixTime = 0.0;
                if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                }
                timelinesRotation2 = var42.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                dyn4 = 0;
                while (dyn4 < objects3.length) {
                    dyn = objects3[dyn4];
                    var217 = cast(dyn, Int);
                    dyn2 = objects3[dyn4 + 1];
                    var221 = dyn2;
                    if (true) {
                        switch (var217) {
                            case 0:
                                if (var221.listener != null) {
                                    var221.listener.start(var221);
                                }
                                var225 = 0;
                                while (var225 < listeners2.length) {
                                    listeners2[var225].start(var221);
                                    var225++;
                                }
                            case 1:
                                if (var221.listener != null) {
                                    var221.listener.interrupt(var221);
                                }
                                queue22 = 0;
                                while (queue22 < listeners2.length) {
                                    listeners2[queue22].interrupt(var221);
                                    queue22++;
                                }
                            case 2:
                                if (var221.listener != null) {
                                    var221.listener.end(var221);
                                }
                                var242 = 0;
                                while (var242 < listeners2.length) {
                                    listeners2[var242].end(var221);
                                    var242++;
                                }
                                if (var221.listener != null) {
                                    var221.listener.dispose(var221);
                                }
                                var250 = 0;
                                while (var250 < listeners2.length) {
                                    listeners2[var250].dispose(var221);
                                    var250++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var221);
                            case 3:
                                if (var221.listener != null) {
                                    var221.listener.dispose(var221);
                                }
                                var260 = 0;
                                while (var260 < listeners2.length) {
                                    listeners2[var260].dispose(var221);
                                    var260++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var221);
                            case 4:
                                if (var221.listener != null) {
                                    var221.listener.complete(var221);
                                }
                                var271 = 0;
                                while (var271 < listeners2.length) {
                                    listeners2[var271].complete(var221);
                                    var271++;
                                }
                            case 5:
                                var278 = dyn4;
                                dyn4++;
                                dyn3 = objects3[var278 + 2];
                                timelinesRotation5 = dyn3;
                                if (var221.listener != null) {
                                    var221.listener.event(var221, timelinesRotation5);
                                }
                                var284 = 0;
                                while (var284 < listeners2.length) {
                                    listeners2[var284].event(var221, timelinesRotation5);
                                    var284++;
                                }
                        }
                    }
                    dyn4 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = null;
        var var299: Float = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).lockAiAfter * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait(var299);
        };
        };
    };
    }

    public static function __anon_29296(arg0: __ClosureCtx_14695): Void {
        if ((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf == null) {
            (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).lockAiAfter);
            return;
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null);
        var var13: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_14695.Ctx(_, _, _, __param): __param; });
        var13[0] = false;
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).basePos = new tool.CPoint((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).cx, (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).cy);
        var sprite6: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite;
        var queue30: spine.AnimationState.EventQueue;
        var var51: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var objects13: Array<Dynamic>;
        var dyn14: Dynamic;
        var var282: Int;
        var var306: Int;
        if (sprite6.dooku.cd == null || !sprite6.dooku.cd.fastCheck.exists(1629487104)) {
            var animState5: spine.AnimationState = sprite6.anim.state;
            var findAnimation6: spine.Animation = animState5.data.skeletonData.findAnimation("atkLandingPlatformLoad");
            if (findAnimation6 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformLoad");
            }
            if (findAnimation6 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var81: Bool = true;
            var var33: spine.AnimationState.TrackEntry;
            if (animState5.tracks.length > 0) {
                var33 = animState5.tracks[0];
            } else {
                var tracks10: Array<Dynamic>;
                tracks10 = animState5.tracks;
                var length14: Int;
                length14 = tracks10.length;
                if (length14 > 1) {
                    tracks10.splice(1, 1 - length14);
                } else {
                    if (length14 < 1) {
                        tracks10[1 - 1] = null;
                    }
                }
                var33 = null;
            }
            if (var33 != null) {
                if (var33.nextTrackLast == -1.0) {
                    animState5.tracks[0] = var33.mixingFrom;
                    queue30 = animState5.queue;
                    queue30.objects.push(1);
                    queue30.objects.push(var33);
                    var queue31: spine.AnimationState.EventQueue;
                    queue31 = animState5.queue;
                    queue31.objects.push(2);
                    queue31.objects.push(var33);
                    queue31.AnimationState_this.animationsChanged = true;
                    var var113: spine.AnimationState.TrackEntry;
                    var113 = var33.next;
                    while (var113 != null) {
                        var queue32: spine.AnimationState.EventQueue;
                        queue32 = animState5.queue;
                        queue32.objects.push(3);
                        queue32.objects.push(var113);
                        var113 = var113.next;
                    }
                    var33.next = null;
                    var33 = var33.mixingFrom;
                    var81 = false;
                } else {
                    var var123: spine.AnimationState.TrackEntry;
                    var123 = var33.next;
                    while (var123 != null) {
                        var queue33: spine.AnimationState.EventQueue;
                        queue33 = animState5.queue;
                        queue33.objects.push(3);
                        queue33.objects.push(var123);
                        var123 = var123.next;
                    }
                    var33.next = null;
                }
            }
            var obtain6: spine.AnimationState.TrackEntry = animState5.trackEntryPool.obtain();
            obtain6.trackIndex = 0;
            obtain6.animation = findAnimation6;
            obtain6.loop = false;
            obtain6.eventThreshold = 0.0;
            obtain6.attachmentThreshold = 0.0;
            obtain6.drawOrderThreshold = 0.0;
            obtain6.animationStart = 0.0;
            obtain6.animationEnd = findAnimation6.getDuration();
            obtain6.animationLast = -1.0;
            obtain6.nextAnimationLast = -1.0;
            obtain6.delay = 0.0;
            obtain6.trackTime = 0.0;
            obtain6.trackLast = -1.0;
            obtain6.nextTrackLast = -1.0;
            obtain6.trackEnd = 999999999.0;
            obtain6.timeScale = 1.0;
            obtain6.alpha = 1.0;
            obtain6.interruptAlpha = 1.0;
            obtain6.mixTime = 0.0;
            var var154: Float;
            if (var33 == null) {
                var154 = 0.0;
            } else {
                var data6: spine.AnimationStateData;
                data6 = animState5.data;
                var animation6: spine.Animation;
                animation6 = var33.animation;
                if (animation6 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation6 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data6.tempAnimationStateDataKey.a1 = animation6;
                data6.tempAnimationStateDataKey.a2 = findAnimation6;
                var tempAnimationStateDataKey6: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey6 = data6.tempAnimationStateDataKey;
                var defaultMix6: Float;
                defaultMix6 = data6.defaultMix;
                var get6: Array<Dynamic>;
                get6 = data6.animationToMixTime.get(tempAnimationStateDataKey6.getHashCode());
                var var50: Float;
                var50 = defaultMix6;
                if (get6 != null) {
                    var length15: Int;
                    length15 = get6.length;
                    for (var169 in 0...length15) {
                        var51 = get6[var169];
                        if ((var51.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey6)) {
                            var50 = cast(var51.value, Float);
                            break;
                        }
                    }
                }
                var154 = var50;
            }
            obtain6.mixDuration = var154;
            var var53: spine.AnimationState.TrackEntry;
            if (animState5.tracks.length > 0) {
                var53 = animState5.tracks[0];
            } else {
                var tracks11: Array<Dynamic>;
                tracks11 = animState5.tracks;
                var length16: Int;
                length16 = tracks11.length;
                if (length16 > 1) {
                    tracks11.splice(1, 1 - length16);
                } else {
                    if (length16 < 1) {
                        tracks11[1 - 1] = null;
                    }
                }
                var53 = null;
            }
            animState5.tracks[0] = obtain6;
            if (var53 != null) {
                if (var81) {
                    var queue34: spine.AnimationState.EventQueue;
                    queue34 = animState5.queue;
                    queue34.objects.push(1);
                    queue34.objects.push(var53);
                }
                obtain6.mixingFrom = var53;
                obtain6.mixTime = 0.0;
                if (var53.mixingFrom != null && var53.mixDuration > 0.0) {
                    obtain6.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var53.mixTime / var53.mixDuration)));
                }
                var timelinesRotation6: Array<Float>;
                timelinesRotation6 = var53.timelinesRotation;
                (cast timelinesRotation6.splice(0, timelinesRotation6.length) : Array<Float>);
            }
            var queue35: spine.AnimationState.EventQueue = animState5.queue;
            queue35.objects.push(0);
            queue35.objects.push(obtain6);
            queue35.AnimationState_this.animationsChanged = true;
            var queue36: spine.AnimationState.EventQueue = animState5.queue;
            if (!queue36.drainDisabled) {
                queue36.drainDisabled = true;
                objects13 = queue36.objects;
                var listeners6: Array<Dynamic>;
                listeners6 = queue36.AnimationState_this.listeners;
                var var236: Int;
                var236 = 0;
                while (var236 < objects13.length) {
                    var dyn13: Dynamic;
                    dyn13 = objects13[var236];
                    var var239: Int;
                    var239 = cast(dyn13, Int);
                    dyn14 = objects13[var236 + 1];
                    var var243: spine.AnimationState.TrackEntry;
                    var243 = dyn14;
                    if (true) {
                        var var247: Int;
                        var var255: Int;
                        var var264: Int;
                        var var272: Int;
                        var var293: Int;
                        var var300: Int;
                        var dyn15: Dynamic;
                        var var62: spine.Event;
                        switch (var239) {
                            case 0:
                                if (var243.listener != null) {
                                    var243.listener.start(var243);
                                }
                                var247 = 0;
                                while (var247 < listeners6.length) {
                                    listeners6[var247].start(var243);
                                    var247++;
                                }
                            case 1:
                                if (var243.listener != null) {
                                    var243.listener.interrupt(var243);
                                }
                                var255 = 0;
                                while (var255 < listeners6.length) {
                                    listeners6[var255].interrupt(var243);
                                    var255++;
                                }
                            case 2:
                                if (var243.listener != null) {
                                    var243.listener.end(var243);
                                }
                                var264 = 0;
                                while (var264 < listeners6.length) {
                                    listeners6[var264].end(var243);
                                    var264++;
                                }
                                if (var243.listener != null) {
                                    var243.listener.dispose(var243);
                                }
                                var272 = 0;
                                while (var272 < listeners6.length) {
                                    listeners6[var272].dispose(var243);
                                    var272++;
                                }
                                queue36.AnimationState_this.trackEntryPool.free(var243);
                            case 3:
                                if (var243.listener != null) {
                                    var243.listener.dispose(var243);
                                }
                                var282 = 0;
                                while (var282 < listeners6.length) {
                                    listeners6[var282].dispose(var243);
                                    var282++;
                                }
                                queue36.AnimationState_this.trackEntryPool.free(var243);
                            case 4:
                                if (var243.listener != null) {
                                    var243.listener.complete(var243);
                                }
                                var293 = 0;
                                while (var293 < listeners6.length) {
                                    listeners6[var293].complete(var243);
                                    var293++;
                                }
                            case 5:
                                var300 = var236;
                                var236++;
                                dyn15 = objects13[var300 + 2];
                                var62 = dyn15;
                                if (var243.listener != null) {
                                    var243.listener.event(var243, var62);
                                }
                                var306 = 0;
                                while (var306 < listeners6.length) {
                                    listeners6[var306].event(var243, var62);
                                    var306++;
                                }
                        }
                    }
                    var236 += 2;
                }
                var objects12: Array<Dynamic>;
                objects12 = queue36.objects;
                objects12.splice(0, objects12.length);
                queue36.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks8: Array<Dynamic>;
        var length11: Int;
        var queue23: spine.AnimationState.EventQueue;
        var queue24: spine.AnimationState.EventQueue;
        var var126: spine.AnimationState.TrackEntry;
        var queue25: spine.AnimationState.EventQueue;
        var objects9: Array<Dynamic>;
        var var136: spine.AnimationState.TrackEntry;
        var queue26: spine.AnimationState.EventQueue;
        var objects10: Array<Dynamic>;
        var var167: Float;
        var data5: spine.AnimationStateData;
        var animation5: spine.Animation;
        var tempAnimationStateDataKey5: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix5: Float;
        var get5: Array<Dynamic>;
        var var39: Float;
        var length12: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var queue30: spine.AnimationState.TrackEntry;
        var tracks9: Array<Dynamic>;
        var length13: Int;
        var queue27: spine.AnimationState.EventQueue;
        var timelinesRotation5: Array<Float>;
        var objects11: Array<Dynamic>;
        var listeners5: Array<Dynamic>;
        var var249: Int;
        var dyn10: Dynamic;
        var var252: Int;
        var dyn11: Dynamic;
        var var256: spine.AnimationState.TrackEntry;
        var var260: Int;
        var var268: Int;
        var var277: Int;
        var var285: Int;
        var var290: spine.AnimationState;
        var var295: Int;
        var var301: spine.AnimationState;
        var var306: Int;
        var var313: Int;
        var dyn12: Dynamic;
        var var51: spine.Event;
        var var319: Int;
        var objects8: Array<Dynamic>;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var394: Float;
        var aRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var401: Float;
        var aRelativeTo: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var411: Float;
        var e1Radius: Float;
        var var413: Float;
        var aWidPx: Float;
        var var424: Float;
        var aRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var431: Float;
        var aRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var442: Float;
        var e1Radius2: Float;
        var var444: Float;
        var aWidPx2: Float;
        var var83: Bool;
        var var455: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var471: Float;
        var aRelativeTo7: Entity;
        var aRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var484: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var495: Float;
        var e1Hei: Float;
        var var499: Float;
        var e1Hei2: Float;
        var var503: Float;
        var aWidPx3: Float;
        var var85: Bool;
        var var515: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var531: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var544: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var555: Float;
        var e1Hei3: Float;
        var var559: Float;
        var e1Hei4: Float;
        var var563: Float;
        var aWidPx4: Float;
        var var391: Bool;
        var var577: Float;
        var aRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var584: Float;
        var aRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var595: Float;
        var e1Radius3: Float;
        var var597: Float;
        var aWidPx5: Float;
        var var603: Float;
        var aRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var610: Float;
        var aRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var621: Float;
        var e1Radius4: Float;
        var var623: Float;
        var aWidPx6: Float;
        var var628: Bool;
        var var630: Float;
        var aRelativeTo17: Entity;
        var aRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var646: Float;
        var aRelativeTo19: Entity;
        var aRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var659: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var670: Float;
        var e1Hei5: Float;
        var var674: Float;
        var e1Hei6: Float;
        var var678: Float;
        var aHeiPx: Float;
        var var683: Bool;
        var var685: Float;
        var aRelativeTo21: Entity;
        var aRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var701: Float;
        var aRelativeTo23: Entity;
        var aRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var714: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var725: Float;
        var e1Hei7: Float;
        var var729: Float;
        var e1Hei8: Float;
        var var733: Float;
        var aHeiPx2: Float;
        var var743: Float;
        var aRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var748: Float;
        var aRelativeTo26: Entity;
        var var759: Float;
        var aRelativeTo27: Entity;
        var aRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var773: Float;
        var aRelativeTo29: Entity;
        var aRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var787: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var801: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var807: Float;
        var e1Hei9: Float;
        var var811: Float;
        var aWidPx7: Float;
        var var824: Float;
        var e1Radius5: Float;
        var var826: Float;
        var aWidPx8: Float;
        var var828: Float;
        var e1Radius6: Float;
        var var839: Float;
        var aRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var844: Float;
        var aRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var858: Float;
        var aWidPx9: Float;
        var var862: Float;
        var e1Radius7: Float;
        var var869: Float;
        var aRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var874: Float;
        var aRelativeTo34: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var886: Float;
        var aWidPx10: Float;
        var var892: Float;
        var e1Radius8: Float;
        var var897: Bool;
        var var900: Float;
        var aRelativeTo35: Entity;
        var aRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var914: Float;
        var aRelativeTo37: Entity;
        var aRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var928: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var942: Float;
        var e1Hei10: Float;
        var var946: Float;
        var aHeiPx3: Float;
        var var950: Float;
        var e1Radius9: Float;
        var var955: Bool;
        var var958: Float;
        var aRelativeTo39: Entity;
        var aRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var972: Float;
        var aRelativeTo41: Entity;
        var aRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var986: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var1000: Float;
        var e1Hei11: Float;
        var var1004: Float;
        var aHeiPx4: Float;
        var var1008: Float;
        var e1Radius10: Float;
        var sprite5: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite;
        if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
            var animState4: spine.AnimationState = sprite5.anim.state;
            var findAnimation5: spine.Animation = animState4.data.skeletonData.findAnimation("atkLandingPlatformImpact");
            if (findAnimation5 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformImpact");
            }
            if (findAnimation5 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var98: Bool = true;
            if (animState4.tracks.length > 0) {
                var21 = animState4.tracks[0];
            } else {
                tracks8 = animState4.tracks;
                length11 = tracks8.length;
                if (length11 > 1) {
                    tracks8.splice(1, 1 - length11);
                } else {
                    if (length11 < 1) {
                        tracks8[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState4.tracks[0] = var21.mixingFrom;
                    queue23 = animState4.queue;
                    queue23.objects.push(1);
                    queue23.objects.push(var21);
                    queue24 = animState4.queue;
                    queue24.objects.push(2);
                    queue24.objects.push(var21);
                    queue24.AnimationState_this.animationsChanged = true;
                    var126 = var21.next;
                    while (var126 != null) {
                        queue25 = animState4.queue;
                        queue25.objects.push(3);
                        objects9 = queue25.objects;
                        queue25.objects.push(var126);
                        var126 = var126.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var98 = false;
                } else {
                    var136 = var21.next;
                    while (var136 != null) {
                        queue26 = animState4.queue;
                        queue26.objects.push(3);
                        objects10 = queue26.objects;
                        queue26.objects.push(var136);
                        var136 = var136.next;
                    }
                    var21.next = null;
                }
            }
            var obtain5: spine.AnimationState.TrackEntry = animState4.trackEntryPool.obtain();
            obtain5.trackIndex = 0;
            obtain5.animation = findAnimation5;
            obtain5.loop = false;
            obtain5.eventThreshold = 0.0;
            obtain5.attachmentThreshold = 0.0;
            obtain5.drawOrderThreshold = 0.0;
            obtain5.animationStart = 0.0;
            obtain5.animationEnd = findAnimation5.getDuration();
            obtain5.animationLast = -1.0;
            obtain5.nextAnimationLast = -1.0;
            obtain5.delay = 0.0;
            obtain5.trackTime = 0.0;
            obtain5.trackLast = -1.0;
            obtain5.nextTrackLast = -1.0;
            obtain5.trackEnd = 999999999.0;
            obtain5.timeScale = 1.0;
            obtain5.alpha = 1.0;
            obtain5.interruptAlpha = 1.0;
            obtain5.mixTime = 0.0;
            if (var21 == null) {
                var167 = 0.0;
            } else {
                data5 = animState4.data;
                animation5 = var21.animation;
                if (animation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data5.tempAnimationStateDataKey.a1 = animation5;
                data5.tempAnimationStateDataKey.a2 = findAnimation5;
                tempAnimationStateDataKey5 = data5.tempAnimationStateDataKey;
                defaultMix5 = data5.defaultMix;
                get5 = data5.animationToMixTime.get(tempAnimationStateDataKey5.getHashCode());
                var39 = defaultMix5;
                if (get5 != null) {
                    length12 = get5.length;
                    for (var182 in 0...length12) {
                        var40 = get5[var182];
                        key2 = var40.key;
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey5)) {
                            value2 = var40.value;
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var167 = var39;
            }
            obtain5.mixDuration = var167;
            if (animState4.tracks.length > 0) {
                queue30 = animState4.tracks[0];
            } else {
                tracks9 = animState4.tracks;
                length13 = tracks9.length;
                if (length13 > 1) {
                    tracks9.splice(1, 1 - length13);
                } else {
                    if (length13 < 1) {
                        tracks9[1 - 1] = null;
                    }
                }
                queue30 = null;
            }
            animState4.tracks[0] = obtain5;
            if (queue30 != null) {
                if (var98) {
                    queue27 = animState4.queue;
                    queue27.objects.push(1);
                    queue27.objects.push(queue30);
                }
                obtain5.mixingFrom = queue30;
                obtain5.mixTime = 0.0;
                if (queue30.mixingFrom != null && queue30.mixDuration > 0.0) {
                    obtain5.interruptAlpha *= Std.int(Math.min(1.0, Std.int(queue30.mixTime / queue30.mixDuration)));
                }
                timelinesRotation5 = queue30.timelinesRotation;
                (cast timelinesRotation5.splice(0, timelinesRotation5.length) : Array<Float>);
            }
            var queue28: spine.AnimationState.EventQueue = animState4.queue;
            queue28.objects.push(0);
            queue28.objects.push(obtain5);
            queue28.AnimationState_this.animationsChanged = true;
            var queue29: spine.AnimationState.EventQueue = animState4.queue;
            if (!queue29.drainDisabled) {
                queue29.drainDisabled = true;
                objects11 = queue29.objects;
                listeners5 = queue29.AnimationState_this.listeners;
                var249 = 0;
                while (var249 < objects11.length) {
                    dyn10 = objects11[var249];
                    var252 = cast(dyn10, Int);
                    dyn11 = objects11[var249 + 1];
                    var256 = dyn11;
                    if (true) {
                        switch (var252) {
                            case 0:
                                if (var256.listener != null) {
                                    var256.listener.start(var256);
                                }
                                var260 = 0;
                                while (var260 < listeners5.length) {
                                    listeners5[var260].start(var256);
                                    var260++;
                                }
                            case 1:
                                if (var256.listener != null) {
                                    var256.listener.interrupt(var256);
                                }
                                var268 = 0;
                                while (var268 < listeners5.length) {
                                    listeners5[var268].interrupt(var256);
                                    var268++;
                                }
                            case 2:
                                if (var256.listener != null) {
                                    var256.listener.end(var256);
                                }
                                var277 = 0;
                                while (var277 < listeners5.length) {
                                    listeners5[var277].end(var256);
                                    var277++;
                                }
                                if (var256.listener != null) {
                                    var256.listener.dispose(var256);
                                }
                                var285 = 0;
                                while (var285 < listeners5.length) {
                                    listeners5[var285].dispose(var256);
                                    var285++;
                                }
                                var290 = queue29.AnimationState_this;
                                queue29.AnimationState_this.trackEntryPool.free(var256);
                            case 3:
                                if (var256.listener != null) {
                                    var256.listener.dispose(var256);
                                }
                                var295 = 0;
                                while (var295 < listeners5.length) {
                                    listeners5[var295].dispose(var256);
                                    var295++;
                                }
                                var301 = queue29.AnimationState_this;
                                queue29.AnimationState_this.trackEntryPool.free(var256);
                            case 4:
                                if (var256.listener != null) {
                                    var256.listener.complete(var256);
                                }
                                var306 = 0;
                                while (var306 < listeners5.length) {
                                    listeners5[var306].complete(var256);
                                    var306++;
                                }
                            case 5:
                                var313 = var249;
                                var249++;
                                dyn12 = objects11[var313 + 2];
                                var51 = dyn12;
                                if (var256.listener != null) {
                                    var256.listener.event(var256, var51);
                                }
                                var319 = 0;
                                while (var319 < listeners5.length) {
                                    listeners5[var319].event(var256, var51);
                                    var319++;
                                }
                        }
                    }
                    var249 += 2;
                }
                objects8 = queue29.objects;
                objects8.splice(0, objects8.length);
                queue29.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf.addForce(2.0);
        var gameController: tool.Controller.ControllerAccess = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; })._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.2, 0.2);
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(_, _, __param, _): __param; }).playReleaseSfx(null, null);
        var r: Float = cast((switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).props.distance, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setAbsolutePos((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf.get_pfCenterX(), (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf.get_floorY() * 24);
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sbDookuFx, "fxAtkLandingPlateform/fxAtkLandingPlatformImpact", (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf.get_pfCenterX(), (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).targetStpPf.get_floorY() * 24, 1, false, 90, null, null);
        if ((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; })._team == null) {
            e = null;
        } else {
            var var380: tool.Team = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; })._team;
            e = var380.opponentsIterator.reset(var380);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 != (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }) && e1.life > 0) {
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var394 = a.x;
                            } else {
                                aRelativeTo2 = a.relativeTo;
                                cx2 = aRelativeTo2.cx;
                                cx3 = aRelativeTo2.cx;
                                xr2 = aRelativeTo2.xr;
                                var401 = (cx3 + aRelativeTo2.xr) * 24.0;
                                aRelativeTo = a.relativeTo;
                                var394 = var401 + a.x * a.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var411 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var413 = var411 - e1.radius;
                            aWidPx = a.widPx;
                            if (var394 >= var413 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var424 = a.x;
                                } else {
                                    aRelativeTo3 = a.relativeTo;
                                    cx4 = aRelativeTo3.cx;
                                    cx5 = aRelativeTo3.cx;
                                    xr3 = aRelativeTo3.xr;
                                    var431 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    aRelativeTo4 = a.relativeTo;
                                    var424 = var431 + a.x * a.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var442 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var444 = var442 + e1.radius;
                                aWidPx2 = a.widPx;
                                var83 = var424 < var444 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var83 = false;
                            }
                            if (var83) {
                                if (a.relativeTo == null) {
                                    var455 = a.y;
                                } else {
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo6 = a.relativeTo;
                                        cy2 = aRelativeTo6.cy;
                                        cy3 = aRelativeTo6.cy;
                                        yr2 = aRelativeTo6.yr;
                                        var471 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        aRelativeTo7 = a.relativeTo;
                                        var455 = var471 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo8 = a.relativeTo;
                                        cy4 = aRelativeTo8.cy;
                                        cy5 = aRelativeTo8.cy;
                                        yr3 = aRelativeTo8.yr;
                                        var484 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        hei2 = aRelativeTo8.hei;
                                        var455 = var484 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var495 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var499 = var495 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var503 = var499 - e1.hei * 0.5;
                                aWidPx3 = a.widPx;
                                var85 = var455 >= var503 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var85 = false;
                            }
                            if (var85) {
                                if (a.relativeTo == null) {
                                    var515 = a.y;
                                } else {
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo10 = a.relativeTo;
                                        cy6 = aRelativeTo10.cy;
                                        cy7 = aRelativeTo10.cy;
                                        yr4 = aRelativeTo10.yr;
                                        var531 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        aRelativeTo11 = a.relativeTo;
                                        var515 = var531 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo12 = a.relativeTo;
                                        cy8 = aRelativeTo12.cy;
                                        cy9 = aRelativeTo12.cy;
                                        yr5 = aRelativeTo12.yr;
                                        var544 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        hei3 = aRelativeTo12.hei;
                                        var515 = var544 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var555 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var559 = var555 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var563 = var559 + e1.hei * 0.5;
                                aWidPx4 = a.widPx;
                                var391 = var515 < var563 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var391 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var577 = a.x;
                            } else {
                                aRelativeTo13 = a.relativeTo;
                                cx6 = aRelativeTo13.cx;
                                cx7 = aRelativeTo13.cx;
                                xr4 = aRelativeTo13.xr;
                                var584 = (cx7 + aRelativeTo13.xr) * 24.0;
                                aRelativeTo14 = a.relativeTo;
                                var577 = var584 + a.x * a.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var595 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var597 = var595 - e1.radius;
                            aWidPx5 = a.widPx;
                            if (var577 >= var597 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var603 = a.x;
                                } else {
                                    aRelativeTo15 = a.relativeTo;
                                    cx8 = aRelativeTo15.cx;
                                    cx9 = aRelativeTo15.cx;
                                    xr5 = aRelativeTo15.xr;
                                    var610 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    aRelativeTo16 = a.relativeTo;
                                    var603 = var610 + a.x * a.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var621 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var623 = var621 + e1.radius;
                                aWidPx6 = a.widPx;
                                var628 = var603 < var623 + a.widPx * 0.5;
                            } else {
                                var628 = false;
                            }
                            if (var628) {
                                if (a.relativeTo == null) {
                                    var630 = a.y;
                                } else {
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo18 = a.relativeTo;
                                        cy10 = aRelativeTo18.cy;
                                        cy11 = aRelativeTo18.cy;
                                        yr6 = aRelativeTo18.yr;
                                        var646 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        aRelativeTo19 = a.relativeTo;
                                        var630 = var646 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo20 = a.relativeTo;
                                        cy12 = aRelativeTo20.cy;
                                        cy13 = aRelativeTo20.cy;
                                        yr7 = aRelativeTo20.yr;
                                        var659 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        hei4 = aRelativeTo20.hei;
                                        var630 = var659 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var670 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var674 = var670 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var678 = var674 - e1.hei * 0.5;
                                aHeiPx = a.heiPx;
                                var683 = var630 >= var678 - a.heiPx * 0.5;
                            } else {
                                var683 = false;
                            }
                            if (var683) {
                                if (a.relativeTo == null) {
                                    var685 = a.y;
                                } else {
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo22 = a.relativeTo;
                                        cy14 = aRelativeTo22.cy;
                                        cy15 = aRelativeTo22.cy;
                                        yr8 = aRelativeTo22.yr;
                                        var701 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        aRelativeTo23 = a.relativeTo;
                                        var685 = var701 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo24 = a.relativeTo;
                                        cy16 = aRelativeTo24.cy;
                                        cy17 = aRelativeTo24.cy;
                                        yr9 = aRelativeTo24.yr;
                                        var714 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        hei5 = aRelativeTo24.hei;
                                        var685 = var714 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var725 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var729 = var725 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var733 = var729 + e1.hei * 0.5;
                                aHeiPx2 = a.heiPx;
                                var391 = var685 < var733 + a.heiPx * 0.5;
                            } else {
                                var391 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var743 = a.x;
                            } else {
                                aRelativeTo25 = a.relativeTo;
                                cx10 = aRelativeTo25.cx;
                                cx11 = aRelativeTo25.cx;
                                xr6 = aRelativeTo25.xr;
                                var748 = cx11 + aRelativeTo25.xr;
                                aRelativeTo26 = a.relativeTo;
                                var743 = var748 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var759 = a.y;
                            } else {
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo28 = a.relativeTo;
                                    cy18 = aRelativeTo28.cy;
                                    cy19 = aRelativeTo28.cy;
                                    yr10 = aRelativeTo28.yr;
                                    var773 = cy19 + aRelativeTo28.yr;
                                    aRelativeTo29 = a.relativeTo;
                                    var759 = var773 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo30 = a.relativeTo;
                                    cy20 = aRelativeTo30.cy;
                                    cy21 = aRelativeTo30.cy;
                                    yr11 = aRelativeTo30.yr;
                                    var787 = cy21 + aRelativeTo30.yr;
                                    hei6 = aRelativeTo30.hei;
                                    var759 = var787 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var801 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var807 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var811 = var807 - e1.hei * 0.5;
                            aWidPx7 = a.widPx;
                            var824 = a.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var826 = var824 + e1.radius;
                            aWidPx8 = a.widPx;
                            var828 = a.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var391 = (var743 - var801) * (var743 - var801) + (var759 - var811) * (var759 - var811) <= var826 * (var828 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var839 = a.x;
                            } else {
                                aRelativeTo31 = a.relativeTo;
                                cx12 = aRelativeTo31.cx;
                                cx13 = aRelativeTo31.cx;
                                xr7 = aRelativeTo31.xr;
                                var844 = cx13 + aRelativeTo31.xr;
                                aRelativeTo32 = a.relativeTo;
                                var839 = var844 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var858 = (e1Cx12 + e1.xr) * 24.0;
                            aWidPx9 = a.widPx;
                            var862 = var839 - a.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var858 >= var862 - e1.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var869 = a.x;
                                } else {
                                    aRelativeTo33 = a.relativeTo;
                                    cx14 = aRelativeTo33.cx;
                                    cx15 = aRelativeTo33.cx;
                                    xr8 = aRelativeTo33.xr;
                                    var874 = cx15 + aRelativeTo33.xr;
                                    aRelativeTo34 = a.relativeTo;
                                    var869 = var874 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var886 = e1Cx14 + e1.xr;
                                aWidPx10 = a.widPx;
                                var892 = var869 + a.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var897 = var886 * 24.0 < var892 + e1.radius * 0.75;
                            } else {
                                var897 = false;
                            }
                            if (var897) {
                                if (a.relativeTo == null) {
                                    var900 = a.y;
                                } else {
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo36 = a.relativeTo;
                                        cy22 = aRelativeTo36.cy;
                                        cy23 = aRelativeTo36.cy;
                                        yr12 = aRelativeTo36.yr;
                                        var914 = cy23 + aRelativeTo36.yr;
                                        aRelativeTo37 = a.relativeTo;
                                        var900 = var914 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo38 = a.relativeTo;
                                        cy24 = aRelativeTo38.cy;
                                        cy25 = aRelativeTo38.cy;
                                        yr13 = aRelativeTo38.yr;
                                        var928 = cy25 + aRelativeTo38.yr;
                                        hei7 = aRelativeTo38.hei;
                                        var900 = var928 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var942 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var946 = var942 - e1.hei * 0.5;
                                aHeiPx3 = a.heiPx;
                                var950 = var900 - a.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var955 = var946 >= var950 - e1.radius * 0.75;
                            } else {
                                var955 = false;
                            }
                            if (var955) {
                                if (a.relativeTo == null) {
                                    var958 = a.y;
                                } else {
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo40 = a.relativeTo;
                                        cy26 = aRelativeTo40.cy;
                                        cy27 = aRelativeTo40.cy;
                                        yr14 = aRelativeTo40.yr;
                                        var972 = cy27 + aRelativeTo40.yr;
                                        aRelativeTo41 = a.relativeTo;
                                        var958 = var972 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo42 = a.relativeTo;
                                        cy28 = aRelativeTo42.cy;
                                        cy29 = aRelativeTo42.cy;
                                        yr15 = aRelativeTo42.yr;
                                        var986 = cy29 + aRelativeTo42.yr;
                                        hei8 = aRelativeTo42.hei;
                                        var958 = var986 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var1000 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var1004 = var1000 - e1.hei * 0.5;
                                aHeiPx4 = a.heiPx;
                                var1008 = var958 + a.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var391 = var1004 < var1008 + e1.radius * 0.75;
                            } else {
                                var391 = false;
                            }
                        }
                    }
                } else {
                    var391 = false;
                }
            } else {
                var391 = false;
            }
            if (var391) {
                tool.atk.AttackUtils.createFromMobAndHit((switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).power, null, e1);
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks6: Array<Dynamic>;
        var length8: Int;
        var queue16: spine.AnimationState.EventQueue;
        var queue17: spine.AnimationState.EventQueue;
        var var89: spine.AnimationState.TrackEntry;
        var queue18: spine.AnimationState.EventQueue;
        var var99: spine.AnimationState.TrackEntry;
        var queue19: spine.AnimationState.EventQueue;
        var var130: Float;
        var data4: spine.AnimationStateData;
        var animation4: spine.Animation;
        var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix4: Float;
        var get4: Array<Dynamic>;
        var var39: Float;
        var length9: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var queue30: spine.AnimationState.TrackEntry;
        var tracks7: Array<Dynamic>;
        var length10: Int;
        var queue20: spine.AnimationState.EventQueue;
        var timelinesRotation4: Array<Float>;
        var objects7: Array<Dynamic>;
        var listeners4: Array<Dynamic>;
        var var212: Int;
        var dyn7: Dynamic;
        var var215: Int;
        var dyn8: Dynamic;
        var var219: spine.AnimationState.TrackEntry;
        var var223: Int;
        var var231: Int;
        var var240: Int;
        var listeners5: Int;
        var var258: Int;
        var var269: Int;
        var var276: Int;
        var dyn9: Dynamic;
        var var51: spine.Event;
        var var282: Int;
        var objects6: Array<Dynamic>;
        var sprite4: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite;
        if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
            var animState3: spine.AnimationState = sprite4.anim.state;
            var findAnimation4: spine.Animation = animState3.data.skeletonData.findAnimation("atkLandingPlatformPostimpact");
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformPostimpact");
            }
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var61: Bool = true;
            if (animState3.tracks.length > 0) {
                var21 = animState3.tracks[0];
            } else {
                tracks6 = animState3.tracks;
                length8 = tracks6.length;
                if (length8 > 1) {
                    tracks6.splice(1, 1 - length8);
                } else {
                    if (length8 < 1) {
                        tracks6[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState3.tracks[0] = var21.mixingFrom;
                    queue16 = animState3.queue;
                    queue16.objects.push(1);
                    queue16.objects.push(var21);
                    queue17 = animState3.queue;
                    queue17.objects.push(2);
                    queue17.objects.push(var21);
                    queue17.AnimationState_this.animationsChanged = true;
                    var89 = var21.next;
                    while (var89 != null) {
                        queue18 = animState3.queue;
                        queue18.objects.push(3);
                        queue18.objects.push(var89);
                        var89 = var89.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var61 = false;
                } else {
                    var99 = var21.next;
                    while (var99 != null) {
                        queue19 = animState3.queue;
                        queue19.objects.push(3);
                        queue19.objects.push(var99);
                        var99 = var99.next;
                    }
                    var21.next = null;
                }
            }
            var obtain4: spine.AnimationState.TrackEntry = animState3.trackEntryPool.obtain();
            obtain4.trackIndex = 0;
            obtain4.animation = findAnimation4;
            obtain4.loop = false;
            obtain4.eventThreshold = 0.0;
            obtain4.attachmentThreshold = 0.0;
            obtain4.drawOrderThreshold = 0.0;
            obtain4.animationStart = 0.0;
            obtain4.animationEnd = findAnimation4.getDuration();
            obtain4.animationLast = -1.0;
            obtain4.nextAnimationLast = -1.0;
            obtain4.delay = 0.0;
            obtain4.trackTime = 0.0;
            obtain4.trackLast = -1.0;
            obtain4.nextTrackLast = -1.0;
            obtain4.trackEnd = 999999999.0;
            obtain4.timeScale = 1.0;
            obtain4.alpha = 1.0;
            obtain4.interruptAlpha = 1.0;
            obtain4.mixTime = 0.0;
            if (var21 == null) {
                var130 = 0.0;
            } else {
                data4 = animState3.data;
                animation4 = var21.animation;
                if (animation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data4.tempAnimationStateDataKey.a1 = animation4;
                data4.tempAnimationStateDataKey.a2 = findAnimation4;
                tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                defaultMix4 = data4.defaultMix;
                get4 = data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                var39 = defaultMix4;
                if (get4 != null) {
                    length9 = get4.length;
                    for (var145 in 0...length9) {
                        var40 = get4[var145];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var130 = var39;
            }
            obtain4.mixDuration = var130;
            if (animState3.tracks.length > 0) {
                queue30 = animState3.tracks[0];
            } else {
                tracks7 = animState3.tracks;
                length10 = tracks7.length;
                if (length10 > 1) {
                    tracks7.splice(1, 1 - length10);
                } else {
                    if (length10 < 1) {
                        tracks7[1 - 1] = null;
                    }
                }
                queue30 = null;
            }
            animState3.tracks[0] = obtain4;
            if (queue30 != null) {
                if (var61) {
                    queue20 = animState3.queue;
                    queue20.objects.push(1);
                    queue20.objects.push(queue30);
                }
                obtain4.mixingFrom = queue30;
                obtain4.mixTime = 0.0;
                if (queue30.mixingFrom != null && queue30.mixDuration > 0.0) {
                    obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(queue30.mixTime / queue30.mixDuration)));
                }
                timelinesRotation4 = queue30.timelinesRotation;
                (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
            }
            var queue21: spine.AnimationState.EventQueue = animState3.queue;
            queue21.objects.push(0);
            queue21.objects.push(obtain4);
            queue21.AnimationState_this.animationsChanged = true;
            var queue22: spine.AnimationState.EventQueue = animState3.queue;
            if (!queue22.drainDisabled) {
                queue22.drainDisabled = true;
                objects7 = queue22.objects;
                listeners4 = queue22.AnimationState_this.listeners;
                var212 = 0;
                while (var212 < objects7.length) {
                    dyn7 = objects7[var212];
                    var215 = cast(dyn7, Int);
                    dyn8 = objects7[var212 + 1];
                    var219 = dyn8;
                    if (true) {
                        switch (var215) {
                            case 0:
                                if (var219.listener != null) {
                                    var219.listener.start(var219);
                                }
                                var223 = 0;
                                while (var223 < listeners4.length) {
                                    listeners4[var223].start(var219);
                                    var223++;
                                }
                            case 1:
                                if (var219.listener != null) {
                                    var219.listener.interrupt(var219);
                                }
                                var231 = 0;
                                while (var231 < listeners4.length) {
                                    listeners4[var231].interrupt(var219);
                                    var231++;
                                }
                            case 2:
                                if (var219.listener != null) {
                                    var219.listener.end(var219);
                                }
                                var240 = 0;
                                while (var240 < listeners4.length) {
                                    listeners4[var240].end(var219);
                                    var240++;
                                }
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                listeners5 = 0;
                                while (listeners5 < listeners4.length) {
                                    listeners4[listeners5].dispose(var219);
                                    listeners5++;
                                }
                                queue22.AnimationState_this.trackEntryPool.free(var219);
                            case 3:
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var258 = 0;
                                while (var258 < listeners4.length) {
                                    listeners4[var258].dispose(var219);
                                    var258++;
                                }
                                queue22.AnimationState_this.trackEntryPool.free(var219);
                            case 4:
                                if (var219.listener != null) {
                                    var219.listener.complete(var219);
                                }
                                var269 = 0;
                                while (var269 < listeners4.length) {
                                    listeners4[var269].complete(var219);
                                    var269++;
                                }
                            case 5:
                                var276 = var212;
                                var212++;
                                dyn9 = objects7[var276 + 2];
                                var51 = dyn9;
                                if (var219.listener != null) {
                                    var219.listener.event(var219, var51);
                                }
                                var282 = 0;
                                while (var282 < listeners4.length) {
                                    listeners4[var282].event(var219, var51);
                                    var282++;
                                }
                        }
                    }
                    var212 += 2;
                }
                objects6 = queue22.objects;
                objects6.splice(0, objects6.length);
                queue22.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var89: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var99: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var130: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var39: Float;
        var length6: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var queue30: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var212: Int;
        var dyn4: Dynamic;
        var var215: Int;
        var dyn5: Dynamic;
        var var219: spine.AnimationState.TrackEntry;
        var var223: Int;
        var var231: Int;
        var var240: Int;
        var listeners5: Int;
        var var258: Int;
        var var269: Int;
        var var276: Int;
        var dyn6: Dynamic;
        var var51: spine.Event;
        var var282: Int;
        var objects4: Array<Dynamic>;
        var sprite3: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite;
        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = sprite3.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("atkLandingPlatformEnd");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkLandingPlatformEnd");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var61: Bool = true;
            if (animState2.tracks.length > 0) {
                var21 = animState2.tracks[0];
            } else {
                tracks4 = animState2.tracks;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var21.mixingFrom;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var21);
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var21);
                    queue10.AnimationState_this.animationsChanged = true;
                    var89 = var21.next;
                    while (var89 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(var89);
                        var89 = var89.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var61 = false;
                } else {
                    var99 = var21.next;
                    while (var99 != null) {
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var99);
                        var99 = var99.next;
                    }
                    var21.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            if (var21 == null) {
                var130 = 0.0;
            } else {
                data3 = animState2.data;
                animation3 = var21.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                defaultMix3 = data3.defaultMix;
                get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var39 = defaultMix3;
                if (get3 != null) {
                    length6 = get3.length;
                    for (var145 in 0...length6) {
                        var40 = get3[var145];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var130 = var39;
            }
            obtain3.mixDuration = var130;
            if (animState2.tracks.length > 0) {
                queue30 = animState2.tracks[0];
            } else {
                tracks5 = animState2.tracks;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                queue30 = null;
            }
            animState2.tracks[0] = obtain3;
            if (queue30 != null) {
                if (var61) {
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(queue30);
                }
                obtain3.mixingFrom = queue30;
                obtain3.mixTime = 0.0;
                if (queue30.mixingFrom != null && queue30.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(queue30.mixTime / queue30.mixDuration)));
                }
                timelinesRotation3 = queue30.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                objects5 = queue15.objects;
                listeners3 = queue15.AnimationState_this.listeners;
                var212 = 0;
                while (var212 < objects5.length) {
                    dyn4 = objects5[var212];
                    var215 = cast(dyn4, Int);
                    dyn5 = objects5[var212 + 1];
                    var219 = dyn5;
                    if (true) {
                        switch (var215) {
                            case 0:
                                if (var219.listener != null) {
                                    var219.listener.start(var219);
                                }
                                var223 = 0;
                                while (var223 < listeners3.length) {
                                    listeners3[var223].start(var219);
                                    var223++;
                                }
                            case 1:
                                if (var219.listener != null) {
                                    var219.listener.interrupt(var219);
                                }
                                var231 = 0;
                                while (var231 < listeners3.length) {
                                    listeners3[var231].interrupt(var219);
                                    var231++;
                                }
                            case 2:
                                if (var219.listener != null) {
                                    var219.listener.end(var219);
                                }
                                var240 = 0;
                                while (var240 < listeners3.length) {
                                    listeners3[var240].end(var219);
                                    var240++;
                                }
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                listeners5 = 0;
                                while (listeners5 < listeners3.length) {
                                    listeners3[listeners5].dispose(var219);
                                    listeners5++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var219);
                            case 3:
                                if (var219.listener != null) {
                                    var219.listener.dispose(var219);
                                }
                                var258 = 0;
                                while (var258 < listeners3.length) {
                                    listeners3[var258].dispose(var219);
                                    var258++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var219);
                            case 4:
                                if (var219.listener != null) {
                                    var219.listener.complete(var219);
                                }
                                var269 = 0;
                                while (var269 < listeners3.length) {
                                    listeners3[var269].complete(var219);
                                    var269++;
                                }
                            case 5:
                                var276 = var212;
                                var212++;
                                dyn6 = objects5[var276 + 2];
                                var51 = dyn6;
                                if (var219.listener != null) {
                                    var219.listener.event(var219, var51);
                                }
                                var282 = 0;
                                while (var282 < listeners3.length) {
                                    listeners3[var282].event(var219, var51);
                                    var282++;
                                }
                        }
                    }
                    var212 += 2;
                }
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).onLastAnimEnd = function() {
        var var21: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var91: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var101: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects9: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var queue30: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var dyn4: Int;
        var dyn: Dynamic;
        var var217: Int;
        var dyn2: Dynamic;
        var queue35: spine.AnimationState.TrackEntry;
        var var225: Int;
        var objects13: Int;
        var dyn14: Int;
        var var250: Int;
        var var260: Int;
        var var271: Int;
        var var278: Int;
        var dyn3: Dynamic;
        var var51: spine.Event;
        var var284: Int;
        var objects2: Array<Dynamic>;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var63: Bool = true;
            if (animState.tracks.length > 0) {
                var21 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var21 = null;
            }
            if (var21 != null) {
                if (var21.nextTrackLast == -1.0) {
                    animState.tracks[0] = var21.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var21);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var21);
                    queue3.AnimationState_this.animationsChanged = true;
                    var91 = var21.next;
                    while (var91 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var91);
                        var91 = var91.next;
                    }
                    var21.next = null;
                    var21 = var21.mixingFrom;
                    var63 = false;
                } else {
                    var101 = var21.next;
                    while (var101 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var101);
                        var101 = var101.next;
                    }
                    var21.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var21 == null) {
                objects9 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var21.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var39 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (obtain5 in 0...length3) {
                        var40 = get2[obtain5];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                objects9 = var39;
            }
            obtain2.mixDuration = objects9;
            if (animState.tracks.length > 0) {
                queue30 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                queue30 = null;
            }
            animState.tracks[0] = obtain2;
            if (queue30 != null) {
                if (var63) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(queue30);
                }
                obtain2.mixingFrom = queue30;
                obtain2.mixTime = 0.0;
                if (queue30.mixingFrom != null && queue30.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(queue30.mixTime / queue30.mixDuration)));
                }
                timelinesRotation2 = queue30.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                dyn4 = 0;
                while (dyn4 < objects3.length) {
                    dyn = objects3[dyn4];
                    var217 = cast(dyn, Int);
                    dyn2 = objects3[dyn4 + 1];
                    queue35 = dyn2;
                    if (true) {
                        switch (var217) {
                            case 0:
                                if (queue35.listener != null) {
                                    queue35.listener.start(queue35);
                                }
                                var225 = 0;
                                while (var225 < listeners2.length) {
                                    listeners2[var225].start(queue35);
                                    var225++;
                                }
                            case 1:
                                if (queue35.listener != null) {
                                    queue35.listener.interrupt(queue35);
                                }
                                objects13 = 0;
                                while (objects13 < listeners2.length) {
                                    listeners2[objects13].interrupt(queue35);
                                    objects13++;
                                }
                            case 2:
                                if (queue35.listener != null) {
                                    queue35.listener.end(queue35);
                                }
                                dyn14 = 0;
                                while (dyn14 < listeners2.length) {
                                    listeners2[dyn14].end(queue35);
                                    dyn14++;
                                }
                                if (queue35.listener != null) {
                                    queue35.listener.dispose(queue35);
                                }
                                var250 = 0;
                                while (var250 < listeners2.length) {
                                    listeners2[var250].dispose(queue35);
                                    var250++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(queue35);
                            case 3:
                                if (queue35.listener != null) {
                                    queue35.listener.dispose(queue35);
                                }
                                var260 = 0;
                                while (var260 < listeners2.length) {
                                    listeners2[var260].dispose(queue35);
                                    var260++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(queue35);
                            case 4:
                                if (queue35.listener != null) {
                                    queue35.listener.complete(queue35);
                                }
                                var271 = 0;
                                while (var271 < listeners2.length) {
                                    listeners2[var271].complete(queue35);
                                    var271++;
                                }
                            case 5:
                                var278 = dyn4;
                                dyn4++;
                                dyn3 = objects3[var278 + 2];
                                var51 = dyn3;
                                if (queue35.listener != null) {
                                    queue35.listener.event(queue35, var51);
                                }
                                var284 = 0;
                                while (var284 < listeners2.length) {
                                    listeners2[var284].event(queue35, var51);
                                    var284++;
                                }
                        }
                    }
                    dyn4 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).onLastAnimEnd = null;
        var var299: Float = (switch (arg0) { case __ClosureCtx_14695.Ctx(_, __param, _, _): __param; }).lockAiAfter * (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14695.Ctx(__param, _, _, _): __param; }).resetAndWait(var299);
        };
        };
        };
    };
    }

    public static function __anon_29302(arg0: __ClosureCtx_14697, inf: Float): Void {
        var propsCount: Int = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.count, Int);
        var diffMult: Float = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffMult();
        var var75: Float = propsCount * diffMult;
        var rockCount: Int = Std.int(var75 * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.wallRocksCountMul);
        var spawnInterval: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration, Float) / rockCount;
        (switch (arg0) { case __ClosureCtx_14697.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        for (i in 0...rockCount) {
            var leftHandX: Float;
            leftHandX = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).getLeftHandX(true);
            var rseed2: Rand;
            rseed2 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed;
            var var87: Float;
            var87 = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var87;
            var x: Float;
            x = leftHandX + -12 + ((Std.int(var87) & 1073741823) : Int) % 25;
            var leftHandY: Float;
            leftHandY = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).getLeftHandY();
            var rseed3: Rand;
            rseed3 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed;
            var seed2: Float;
            seed2 = rseed3.seed;
            var var97: Float;
            var97 = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = var97;
            var y: Float;
            y = leftHandY + -12 + ((Std.int(var97) & 1073741823) : Int) % 25;
            var rseed4: Rand;
            rseed4 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed;
            var var106: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var106 = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; });
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props2 = var106.props;
            var propsSpeed: Float;
            propsSpeed = cast(var106.props.speed, Float);
            var var110: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var110 = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; });
            var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props3 = var110.props;
            var propsDistance: Float;
            propsDistance = cast(var110.props.distance, Float);
            var seed3: Float;
            seed3 = rseed4.seed;
            var var115: Float;
            var115 = (rseed4.seed * 16807.0) % 2147483647.0;
            rseed4.seed = var115;
            var vel: Float;
            vel = (propsSpeed + ((Std.int(var115) & 1073741823) : Int) % 10007 / 10007.0 * (propsDistance - propsSpeed)) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_wallDir();
            var dmg: Dynamic;
            dmg = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).power;
            var delayer2: Delayer;
            delayer2 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).delayer;
            var var44: (Void -> Void);
            var44 = () -> __anon_29303(__ClosureCtx_14704.Ctx((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).createRock, x, y, vel, cast(dmg, Int)));
            var rseed5: Rand;
            rseed5 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed;
            var seed4: Float;
            seed4 = rseed5.seed;
            var var135: Float;
            var135 = (rseed5.seed * 16807.0) % 2147483647.0;
            rseed5.seed = var135;
            delayer2.addS(null, var44, spawnInterval * i * (0.8 + ((Std.int(var135) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc());
            var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
            bossRushModifiers2 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers;
            if (bossRushModifiers2.enabled && i == rockCount - 1) {
                var delayer3: Delayer;
                delayer3 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).delayer;
                var var50: (Void -> Void);
                var50 = () -> __anon_29304(__ClosureCtx_14704.Ctx((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).createRock, x, y, vel, cast(dmg, Int)));
                var propsDuration: Null<Float>;
                propsDuration = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration;
                var rseed6: Rand;
                rseed6 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed;
                var var165: Float;
                var165 = (rseed6.seed * 16807.0) % 2147483647.0;
                rseed6.seed = var165;
                delayer3.addS(null, var50, cast(propsDuration, Float) + spawnInterval * (0.8 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc());
            }
        }
        var e: Event = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; })._level.lAudio.playEvent(hxd.Res.load((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).sfxCharge).toSound(), 0.2, null, null);
        e.holdWhile(() -> (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onWall, true, 0.2, null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).cd;
        var var27: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0;
        var27 = Math.ffloor(var27);
        var27 /= 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1635778560);
        if (get2 == null || !(var27 < get2.frames) || !false) {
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
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(1635778560, var27);
                    cd2.fastCheck.set(1635778560, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var propsDuration2: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.duration, Float);
        var27 = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).lockAiAfter;
        var27 *= (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait(propsDuration2 + var27);
    }

    public static function __anon_29303(f: __ClosureCtx_14704): Void {
        (switch (f) { case __ClosureCtx_14704.Ctx(__param, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_14704.Ctx(_, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14704.Ctx(_, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14704.Ctx(_, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14704.Ctx(_, _, _, _, __param): __param; }));
    }

    public static function __anon_29304(f: __ClosureCtx_14704): Void {
        var var2: ((Float, Float, Float, Int, ?Null<Bool>) -> Void) = (switch (f) { case __ClosureCtx_14704.Ctx(__param, _, _, _, _): __param; });
        var var3: Float = (switch (f) { case __ClosureCtx_14704.Ctx(_, __param, _, _, _): __param; });
        var var4: Float = (switch (f) { case __ClosureCtx_14704.Ctx(_, _, __param, _, _): __param; });
        var var5: Float = (switch (f) { case __ClosureCtx_14704.Ctx(_, _, _, __param, _): __param; });
        var var6: Int = (switch (f) { case __ClosureCtx_14704.Ctx(_, _, _, _, __param): __param; });
        var var7: Bool = true;
        var var8: hl.Ref<Bool> = new hl.Ref(var7);
        var2(var3, var4, var5, var6, var7);
    }

    public static function __anon_29307(arg0: __ClosureCtx_14708, s: Float): Void {
        if (s > 0.65) {
            var lerpR: Float = (s - 0.65) / 0.35;
            var var49: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).basePos.cx * 24;
            var newFootX: Int = Std.int(var49 + ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).wallPos[(switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).pickedWallIdx].cx * 24 - var49) * lerpR);
            var var64: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).basePos.cy * 24;
            var newFootY: Int = Std.int(var64 + ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).wallPos[(switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).pickedWallIdx].cy * 24 - var64) * lerpR);
            (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).setPosPixel(newFootX, newFootY);
        }
        var var18: Bool;
        if (s > 0.86) {
            var var86: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).xr;
            var var97: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).yr - 0.020833333333333332 * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).hei;
            var var109: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).wallPos[(switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).pickedWallIdx].cx + 0.5;
            var var121: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).wallPos[(switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).pickedWallIdx].cy + 0.5;
            var18 = Math.sqrt((var86 - var109) * (var86 - var109) + (var97 - var121) * (var97 - var121)) < 7.2;
        } else {
            var18 = false;
        }
        if (var18 && !(switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cd._hasSetF(1644167168, (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cd.baseFps, false)) {
            (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.fx.dispShockWave((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandX(true) + 24 * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).dir, (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandY() + 24.0, 120.0, null, null);
            (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.fx.stoneExplosion((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandX(true) + 24 * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).dir, (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandY(), 120.0, 14211288, null, null);
            (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.fx.shockwave((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandX(true) + 24 * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).dir, (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).getLeftHandY(), 120.0);
            var gameController: tool.Controller.ControllerAccess = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.game.controller;
            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                gameController.parent.gc.rumble(0.8, 0.15);
            }
            (switch (arg0) { case __ClosureCtx_14708.Ctx(_, __param): __param; }).playChargeSfx(null, null);
        }
    }

    public static function __anon_29311(arg0: __ClosureCtx_14708, s: Float): Void {
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).head.visible = false;
        var sprite4: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite;
        var queue18: spine.AnimationState.EventQueue;
        var queue19: spine.AnimationState.EventQueue;
        var data4: spine.AnimationStateData;
        var var41: Float;
        var var235: Int;
        if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
            var animState3: spine.AnimationState = sprite4.anim.state;
            var findAnimation4: spine.Animation = animState3.data.skeletonData.findAnimation("callMobs");
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "callMobs");
            }
            if (findAnimation4 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var65: Bool = true;
            var var23: spine.AnimationState.TrackEntry;
            if (animState3.tracks.length > 0) {
                var23 = animState3.tracks[0];
            } else {
                var tracks6: Array<Dynamic>;
                tracks6 = animState3.tracks;
                var length8: Int;
                length8 = tracks6.length;
                if (length8 > 1) {
                    tracks6.splice(1, 1 - length8);
                } else {
                    if (length8 < 1) {
                        tracks6[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState3.tracks[0] = var23.mixingFrom;
                    var queue16: spine.AnimationState.EventQueue;
                    queue16 = animState3.queue;
                    queue16.objects.push(1);
                    queue16.objects.push(var23);
                    var queue17: spine.AnimationState.EventQueue;
                    queue17 = animState3.queue;
                    queue17.objects.push(2);
                    queue17.objects.push(var23);
                    queue17.AnimationState_this.animationsChanged = true;
                    var var93: spine.AnimationState.TrackEntry;
                    var93 = var23.next;
                    while (var93 != null) {
                        queue18 = animState3.queue;
                        queue18.objects.push(3);
                        queue18.objects.push(var93);
                        var93 = var93.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var65 = false;
                } else {
                    var var103: spine.AnimationState.TrackEntry;
                    var103 = var23.next;
                    while (var103 != null) {
                        queue19 = animState3.queue;
                        queue19.objects.push(3);
                        queue19.objects.push(var103);
                        var103 = var103.next;
                    }
                    var23.next = null;
                }
            }
            var obtain4: spine.AnimationState.TrackEntry = animState3.trackEntryPool.obtain();
            obtain4.trackIndex = 0;
            obtain4.animation = findAnimation4;
            obtain4.loop = false;
            obtain4.eventThreshold = 0.0;
            obtain4.attachmentThreshold = 0.0;
            obtain4.drawOrderThreshold = 0.0;
            obtain4.animationStart = 0.0;
            obtain4.animationEnd = findAnimation4.getDuration();
            obtain4.animationLast = -1.0;
            obtain4.nextAnimationLast = -1.0;
            obtain4.delay = 0.0;
            obtain4.trackTime = 0.0;
            obtain4.trackLast = -1.0;
            obtain4.nextTrackLast = -1.0;
            obtain4.trackEnd = 999999999.0;
            obtain4.timeScale = 1.0;
            obtain4.alpha = 1.0;
            obtain4.interruptAlpha = 1.0;
            obtain4.mixTime = 0.0;
            var var134: Float;
            if (var23 == null) {
                var134 = 0.0;
            } else {
                data4 = animState3.data;
                var animation4: spine.Animation;
                animation4 = var23.animation;
                if (animation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data4.tempAnimationStateDataKey.a1 = animation4;
                data4.tempAnimationStateDataKey.a2 = findAnimation4;
                var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                var defaultMix4: Float;
                defaultMix4 = data4.defaultMix;
                var get4: Array<Dynamic>;
                get4 = data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                var41 = defaultMix4;
                if (get4 != null) {
                    var length9: Int;
                    length9 = get4.length;
                    for (var149 in 0...length9) {
                        var var42: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                        var42 = get4[var149];
                        if ((var42.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                            var41 = cast(var42.value, Float);
                            break;
                        }
                    }
                }
                var134 = var41;
            }
            obtain4.mixDuration = var134;
            var var44: spine.AnimationState.TrackEntry;
            if (animState3.tracks.length > 0) {
                var44 = animState3.tracks[0];
            } else {
                var tracks7: Array<Dynamic>;
                tracks7 = animState3.tracks;
                var length10: Int;
                length10 = tracks7.length;
                if (length10 > 1) {
                    tracks7.splice(1, 1 - length10);
                } else {
                    if (length10 < 1) {
                        tracks7[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState3.tracks[0] = obtain4;
            if (var44 != null) {
                if (var65) {
                    var queue20: spine.AnimationState.EventQueue;
                    queue20 = animState3.queue;
                    queue20.objects.push(1);
                    queue20.objects.push(var44);
                }
                obtain4.mixingFrom = var44;
                obtain4.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                var timelinesRotation4: Array<Float>;
                timelinesRotation4 = var44.timelinesRotation;
                (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
            }
            var queue21: spine.AnimationState.EventQueue = animState3.queue;
            queue21.objects.push(0);
            queue21.objects.push(obtain4);
            queue21.AnimationState_this.animationsChanged = true;
            var queue22: spine.AnimationState.EventQueue = animState3.queue;
            if (!queue22.drainDisabled) {
                queue22.drainDisabled = true;
                var objects7: Array<Dynamic>;
                objects7 = queue22.objects;
                var listeners4: Array<Dynamic>;
                listeners4 = queue22.AnimationState_this.listeners;
                var var216: Int;
                var216 = 0;
                while (var216 < objects7.length) {
                    var dyn7: Dynamic;
                    dyn7 = objects7[var216];
                    var var219: Int;
                    var219 = cast(dyn7, Int);
                    var dyn8: Dynamic;
                    dyn8 = objects7[var216 + 1];
                    var var223: spine.AnimationState.TrackEntry;
                    var223 = dyn8;
                    if (true) {
                        var var227: Int;
                        var var244: Int;
                        var var252: Int;
                        var var262: Int;
                        var var273: Int;
                        var var280: Int;
                        var dyn9: Dynamic;
                        var var53: spine.Event;
                        var var286: Int;
                        switch (var219) {
                            case 0:
                                if (var223.listener != null) {
                                    var223.listener.start(var223);
                                }
                                var227 = 0;
                                while (var227 < listeners4.length) {
                                    listeners4[var227].start(var223);
                                    var227++;
                                }
                            case 1:
                                if (var223.listener != null) {
                                    var223.listener.interrupt(var223);
                                }
                                var235 = 0;
                                while (var235 < listeners4.length) {
                                    listeners4[var235].interrupt(var223);
                                    var235++;
                                }
                            case 2:
                                if (var223.listener != null) {
                                    var223.listener.end(var223);
                                }
                                var244 = 0;
                                while (var244 < listeners4.length) {
                                    listeners4[var244].end(var223);
                                    var244++;
                                }
                                if (var223.listener != null) {
                                    var223.listener.dispose(var223);
                                }
                                var252 = 0;
                                while (var252 < listeners4.length) {
                                    listeners4[var252].dispose(var223);
                                    var252++;
                                }
                                queue22.AnimationState_this.trackEntryPool.free(var223);
                            case 3:
                                if (var223.listener != null) {
                                    var223.listener.dispose(var223);
                                }
                                var262 = 0;
                                while (var262 < listeners4.length) {
                                    listeners4[var262].dispose(var223);
                                    var262++;
                                }
                                queue22.AnimationState_this.trackEntryPool.free(var223);
                            case 4:
                                if (var223.listener != null) {
                                    var223.listener.complete(var223);
                                }
                                var273 = 0;
                                while (var273 < listeners4.length) {
                                    listeners4[var273].complete(var223);
                                    var273++;
                                }
                            case 5:
                                var280 = var216;
                                var216++;
                                dyn9 = objects7[var280 + 2];
                                var53 = dyn9;
                                if (var223.listener != null) {
                                    var223.listener.event(var223, var53);
                                }
                                var286 = 0;
                                while (var286 < listeners4.length) {
                                    listeners4[var286].event(var223, var53);
                                    var286++;
                                }
                        }
                    }
                    var216 += 2;
                }
                var objects6: Array<Dynamic>;
                objects6 = queue22.objects;
                objects6.splice(0, objects6.length);
                queue22.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var27: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var112: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var122: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var153: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<Dynamic>;
        var var45: Float;
        var length6: Int;
        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var48: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var235: Int;
        var dyn4: Dynamic;
        var var238: Int;
        var dyn5: Dynamic;
        var var242: spine.AnimationState.TrackEntry;
        var var246: Int;
        var var254: Int;
        var var263: Int;
        var var271: Int;
        var var281: Int;
        var var292: Int;
        var var299: Int;
        var dyn6: Dynamic;
        var var57: spine.Event;
        var var305: Int;
        var objects4: Array<Dynamic>;
        var var349: Null<Int>;
        var var356: Null<Int>;
        var var363: Null<Int>;
        var var385: Int;
        var var386: en.mob.boss.DookuBeast;
        var combatRoom2: Room;
        var spawnCx: Int;
        var var393: en.mob.boss.DookuBeast;
        var combatRoom3: Room;
        var spawnCy: Int;
        var draw2: String;
        var harpy: en.Mob;
        var var416: en.mob.boss.DookuBeast;
        var var417: pr.Level;
        var fx2: Fx;
        var var421: en.mob.boss.DookuBeast;
        var var422: pr.Level;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
        var sprite3: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite;
        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = sprite3.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("callMobsEnd");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "callMobsEnd");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var84: Bool = true;
            if (animState2.tracks.length > 0) {
                var27 = animState2.tracks[0];
            } else {
                tracks4 = animState2.tracks;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var27 = null;
            }
            if (var27 != null) {
                if (var27.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var27.mixingFrom;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var27);
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var27);
                    queue10.AnimationState_this.animationsChanged = true;
                    var112 = var27.next;
                    while (var112 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(var112);
                        var112 = var112.next;
                    }
                    var27.next = null;
                    var27 = var27.mixingFrom;
                    var84 = false;
                } else {
                    var122 = var27.next;
                    while (var122 != null) {
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var122);
                        var122 = var122.next;
                    }
                    var27.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            if (var27 == null) {
                var153 = 0.0;
            } else {
                data3 = animState2.data;
                animation3 = var27.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                defaultMix3 = data3.defaultMix;
                get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var45 = defaultMix3;
                if (get3 != null) {
                    length6 = get3.length;
                    for (var168 in 0...length6) {
                        var46 = get3[var168];
                        if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var45 = cast(var46.value, Float);
                            break;
                        }
                    }
                }
                var153 = var45;
            }
            obtain3.mixDuration = var153;
            if (animState2.tracks.length > 0) {
                var48 = animState2.tracks[0];
            } else {
                tracks5 = animState2.tracks;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var48 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var48 != null) {
                if (var84) {
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var48);
                }
                obtain3.mixingFrom = var48;
                obtain3.mixTime = 0.0;
                if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
                }
                timelinesRotation3 = var48.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                objects5 = queue15.objects;
                listeners3 = queue15.AnimationState_this.listeners;
                var235 = 0;
                while (var235 < objects5.length) {
                    dyn4 = objects5[var235];
                    var238 = cast(dyn4, Int);
                    dyn5 = objects5[var235 + 1];
                    var242 = dyn5;
                    if (true) {
                        switch (var238) {
                            case 0:
                                if (var242.listener != null) {
                                    var242.listener.start(var242);
                                }
                                var246 = 0;
                                while (var246 < listeners3.length) {
                                    listeners3[var246].start(var242);
                                    var246++;
                                }
                            case 1:
                                if (var242.listener != null) {
                                    var242.listener.interrupt(var242);
                                }
                                var254 = 0;
                                while (var254 < listeners3.length) {
                                    listeners3[var254].interrupt(var242);
                                    var254++;
                                }
                            case 2:
                                if (var242.listener != null) {
                                    var242.listener.end(var242);
                                }
                                var263 = 0;
                                while (var263 < listeners3.length) {
                                    listeners3[var263].end(var242);
                                    var263++;
                                }
                                if (var242.listener != null) {
                                    var242.listener.dispose(var242);
                                }
                                var271 = 0;
                                while (var271 < listeners3.length) {
                                    listeners3[var271].dispose(var242);
                                    var271++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var242);
                            case 3:
                                if (var242.listener != null) {
                                    var242.listener.dispose(var242);
                                }
                                var281 = 0;
                                while (var281 < listeners3.length) {
                                    listeners3[var281].dispose(var242);
                                    var281++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var242);
                            case 4:
                                if (var242.listener != null) {
                                    var242.listener.complete(var242);
                                }
                                var292 = 0;
                                while (var292 < listeners3.length) {
                                    listeners3[var292].complete(var242);
                                    var292++;
                                }
                            case 5:
                                var299 = var235;
                                var235++;
                                dyn6 = objects5[var299 + 2];
                                var57 = dyn6;
                                if (var242.listener != null) {
                                    var242.listener.event(var242, var57);
                                }
                                var305 = 0;
                                while (var305 < listeners3.length) {
                                    listeners3[var305].event(var242, var57);
                                    var305++;
                                }
                        }
                    }
                    var235 += 2;
                }
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        var var317: Null<Float> = 0.35;
        var var319: Null<Float> = 0.4;
        if (var319 == null) {
            var319 = 0.1;
        }
        if (var317 == null) {
            var317 = 0.35;
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.fx.customMask(6858958, cast(var317, Float), 0.04, cast(var319, Float), cast(var319, Float) * 1.5, null);
        var rlist: RandList = new RandList((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).rseed.random, cast null);
        rlist.add("BoneThrower", 1);
        rlist.add("Merman", 1);
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).bossLevel;
        if (bossLevel2 <= 2) {
            if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                    var349 = 2;
                } else {
                    var349 = 1;
                }
                rlist.add("HauntedArmor", var349);
                if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                    var356 = 2;
                } else {
                    var356 = 1;
                }
                rlist.add("LancerPurple", var356);
                if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                    var363 = 2;
                } else {
                    var363 = 1;
                }
                rlist.add("Werewolf", var363);
            }
        } else {
            if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                var349 = 2;
            } else {
                var349 = 1;
            }
            rlist.add("HauntedArmor", var349);
            if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                var356 = 2;
            } else {
                var356 = 1;
            }
            rlist.add("LancerPurple", var356);
            if ((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_hardMode()) {
                var363 = 2;
            } else {
                var363 = 1;
            }
            rlist.add("Werewolf", var363);
        }
        for (m in (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).combatRoom.markers) {
            if (m.kind == "CustomSpot" && m.customId == "spawnMob") {
                var385 = Std.int(cast((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).mobSpawnInf.props.count, Int) * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).bossRushModifiers.spawnMobMul);
                for (i in 0...var385) {
                    var386 = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; });
                    combatRoom2 = var386.combatRoom;
                    spawnCx = var386.combatRoom.x + m.cx + i - 1;
                    var393 = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; });
                    combatRoom3 = var393.combatRoom;
                    spawnCy = var393.combatRoom.y + m.cy;
                    draw2 = rlist.draw(null);
                    (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).createAlly(spawnCx, spawnCy, draw2, false);
                }
            }
        }
        for (aerialSpawn in (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).aerialSpawnPos) {
            harpy = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).createAlly(aerialSpawn.cx, aerialSpawn.cy, "Harpy", false);
            var416 = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; });
            var417 = var416._level;
            fx2 = var416._level.fx;
            var421 = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; });
            var422 = var421._level;
            fx2.attackAnnounceOutOfScreen(harpy, null, null, var421._level.viewport);
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var22: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var queue18: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var queue19: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var data4: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var40: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var217: Int;
        var dyn: Dynamic;
        var queue14: Int;
        var dyn2: Dynamic;
        var var224: spine.AnimationState.TrackEntry;
        var var228: Int;
        var var236: Int;
        var var245: Int;
        var var253: Int;
        var var263: Int;
        var var274: Int;
        var var281: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var287: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).head.visible = true;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var66: Bool = true;
            if (animState.tracks.length > 0) {
                var22 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    animState.tracks[0] = var22.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var22);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var22);
                    queue3.AnimationState_this.animationsChanged = true;
                    queue18 = var22.next;
                    while (queue18 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(queue18);
                        queue18 = queue18.next;
                    }
                    var22.next = null;
                    var22 = var22.mixingFrom;
                    var66 = false;
                } else {
                    queue19 = var22.next;
                    while (queue19 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(queue19);
                        queue19 = queue19.next;
                    }
                    var22.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var22 == null) {
                data4 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var22.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var40 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var150 in 0...length3) {
                        var41 = get2[var150];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                data4 = var40;
            }
            obtain2.mixDuration = data4;
            if (animState.tracks.length > 0) {
                var43 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            animState.tracks[0] = obtain2;
            if (var43 != null) {
                if (var66) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var43);
                }
                obtain2.mixingFrom = var43;
                obtain2.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation2 = var43.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var217 = 0;
                while (var217 < objects3.length) {
                    dyn = objects3[var217];
                    queue14 = cast(dyn, Int);
                    dyn2 = objects3[var217 + 1];
                    var224 = dyn2;
                    if (true) {
                        switch (queue14) {
                            case 0:
                                if (var224.listener != null) {
                                    var224.listener.start(var224);
                                }
                                var228 = 0;
                                while (var228 < listeners2.length) {
                                    listeners2[var228].start(var224);
                                    var228++;
                                }
                            case 1:
                                if (var224.listener != null) {
                                    var224.listener.interrupt(var224);
                                }
                                var236 = 0;
                                while (var236 < listeners2.length) {
                                    listeners2[var236].interrupt(var224);
                                    var236++;
                                }
                            case 2:
                                if (var224.listener != null) {
                                    var224.listener.end(var224);
                                }
                                var245 = 0;
                                while (var245 < listeners2.length) {
                                    listeners2[var245].end(var224);
                                    var245++;
                                }
                                if (var224.listener != null) {
                                    var224.listener.dispose(var224);
                                }
                                var253 = 0;
                                while (var253 < listeners2.length) {
                                    listeners2[var253].dispose(var224);
                                    var253++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var224);
                            case 3:
                                if (var224.listener != null) {
                                    var224.listener.dispose(var224);
                                }
                                var263 = 0;
                                while (var263 < listeners2.length) {
                                    listeners2[var263].dispose(var224);
                                    var263++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var224);
                            case 4:
                                if (var224.listener != null) {
                                    var224.listener.complete(var224);
                                }
                                var274 = 0;
                                while (var274 < listeners2.length) {
                                    listeners2[var274].complete(var224);
                                    var274++;
                                }
                            case 5:
                                var281 = var217;
                                var217++;
                                dyn3 = objects3[var281 + 2];
                                var52 = dyn3;
                                if (var224.listener != null) {
                                    var224.listener.event(var224, var52);
                                }
                                var287 = 0;
                                while (var287 < listeners2.length) {
                                    listeners2[var287].event(var224, var52);
                                    var287++;
                                }
                        }
                    }
                    var217 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        var var303: Float = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).mobSpawnInf.lockAiAfter * (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).get_diffReduc();
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).resetAndWait(var303);
        };
    };
    }

    public static function __anon_29314(arg0: __ClosureCtx_14708): Void {
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).setAffectS(5, 15.0);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).isOnBg = false;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).isGoingBg = true;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).frict = 1.0;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cancelVelocities();
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cameraTrackingDisabled = true;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).hasEntityTouchChecks = false;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cleanDOT();
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).removeAllAffects(94);
        for (ammo in (cast pr.Level.inlineL41((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                ammo.fallFromEntity(true);
            }
        }
        var sprite3: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite;
        var var48: spine.AnimationState.TrackEntry;
        var timelinesRotation3: Array<Float>;
        var var255: Int;
        var var301: Int;
        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
            var animState2: spine.AnimationState = sprite3.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("goUp");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "goUp");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var98: Bool = true;
            var var31: spine.AnimationState.TrackEntry;
            if (animState2.tracks.length > 0) {
                var31 = animState2.tracks[0];
            } else {
                var tracks4: Array<Dynamic>;
                tracks4 = animState2.tracks;
                var length5: Int;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var31 = null;
            }
            if (var31 != null) {
                if (var31.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var31.mixingFrom;
                    var queue9: spine.AnimationState.EventQueue;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var31);
                    var queue10: spine.AnimationState.EventQueue;
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var31);
                    queue10.AnimationState_this.animationsChanged = true;
                    var var132: spine.AnimationState.TrackEntry;
                    var132 = var31.next;
                    while (var132 != null) {
                        var queue11: spine.AnimationState.EventQueue;
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        queue11.objects.push(var132);
                        var132 = var132.next;
                    }
                    var31.next = null;
                    var31 = var31.mixingFrom;
                    var98 = false;
                } else {
                    var var142: spine.AnimationState.TrackEntry;
                    var142 = var31.next;
                    while (var142 != null) {
                        var queue12: spine.AnimationState.EventQueue;
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        queue12.objects.push(var142);
                        var142 = var142.next;
                    }
                    var31.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            var var173: Float;
            if (var31 == null) {
                var173 = 0.0;
            } else {
                var data3: spine.AnimationStateData;
                data3 = animState2.data;
                var animation3: spine.Animation;
                animation3 = var31.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                var defaultMix3: Float;
                defaultMix3 = data3.defaultMix;
                var get3: Array<Dynamic>;
                get3 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var var45: Float;
                var45 = defaultMix3;
                if (get3 != null) {
                    var length6: Int;
                    length6 = get3.length;
                    for (var188 in 0...length6) {
                        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                        var46 = get3[var188];
                        if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            var45 = cast(var46.value, Float);
                            break;
                        }
                    }
                }
                var173 = var45;
            }
            obtain3.mixDuration = var173;
            if (animState2.tracks.length > 0) {
                var48 = animState2.tracks[0];
            } else {
                var tracks5: Array<Dynamic>;
                tracks5 = animState2.tracks;
                var length7: Int;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var48 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var48 != null) {
                if (var98) {
                    var queue13: spine.AnimationState.EventQueue;
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var48);
                }
                obtain3.mixingFrom = var48;
                obtain3.mixTime = 0.0;
                if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
                }
                timelinesRotation3 = var48.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                var objects5: Array<Dynamic>;
                objects5 = queue15.objects;
                var listeners3: Array<Dynamic>;
                listeners3 = queue15.AnimationState_this.listeners;
                var255 = 0;
                while (var255 < objects5.length) {
                    var dyn4: Dynamic;
                    dyn4 = objects5[var255];
                    var var258: Int;
                    var258 = cast(dyn4, Int);
                    var dyn5: Dynamic;
                    dyn5 = objects5[var255 + 1];
                    var var262: spine.AnimationState.TrackEntry;
                    var262 = dyn5;
                    if (true) {
                        var var266: Int;
                        var var274: Int;
                        var var283: Int;
                        var var291: Int;
                        var var312: Int;
                        var var319: Int;
                        var dyn6: Dynamic;
                        var var57: spine.Event;
                        var var325: Int;
                        switch (var258) {
                            case 0:
                                if (var262.listener != null) {
                                    var262.listener.start(var262);
                                }
                                var266 = 0;
                                while (var266 < listeners3.length) {
                                    listeners3[var266].start(var262);
                                    var266++;
                                }
                            case 1:
                                if (var262.listener != null) {
                                    var262.listener.interrupt(var262);
                                }
                                var274 = 0;
                                while (var274 < listeners3.length) {
                                    listeners3[var274].interrupt(var262);
                                    var274++;
                                }
                            case 2:
                                if (var262.listener != null) {
                                    var262.listener.end(var262);
                                }
                                var283 = 0;
                                while (var283 < listeners3.length) {
                                    listeners3[var283].end(var262);
                                    var283++;
                                }
                                if (var262.listener != null) {
                                    var262.listener.dispose(var262);
                                }
                                var291 = 0;
                                while (var291 < listeners3.length) {
                                    listeners3[var291].dispose(var262);
                                    var291++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var262);
                            case 3:
                                if (var262.listener != null) {
                                    var262.listener.dispose(var262);
                                }
                                var301 = 0;
                                while (var301 < listeners3.length) {
                                    listeners3[var301].dispose(var262);
                                    var301++;
                                }
                                queue15.AnimationState_this.trackEntryPool.free(var262);
                            case 4:
                                if (var262.listener != null) {
                                    var262.listener.complete(var262);
                                }
                                var312 = 0;
                                while (var312 < listeners3.length) {
                                    listeners3[var312].complete(var262);
                                    var312++;
                                }
                            case 5:
                                var319 = var255;
                                var255++;
                                dyn6 = objects5[var319 + 2];
                                var57 = dyn6;
                                if (var262.listener != null) {
                                    var262.listener.event(var262, var57);
                                }
                                var325 = 0;
                                while (var325 < listeners3.length) {
                                    listeners3[var325].event(var262, var57);
                                    var325++;
                                }
                        }
                    }
                    var255 += 2;
                }
                var objects4: Array<Dynamic>;
                objects4 = queue15.objects;
                objects4.splice(0, objects4.length);
                queue15.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(_, __param): __param; }).playChargeSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).delayer.addS("sfxWait", () -> (switch (arg0) { case __ClosureCtx_14708.Ctx(_, __param): __param; }).playReleaseSfx(null, null), 2.0);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var32: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var121: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var131: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var162: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var48: Float;
        var length3: Int;
        var var49: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var timelinesRotation3: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var244: Int;
        var dyn: Dynamic;
        var var247: Int;
        var dyn2: Dynamic;
        var var251: spine.AnimationState.TrackEntry;
        var var255: Int;
        var var263: Int;
        var var272: Int;
        var var280: Int;
        var var290: Int;
        var var301: Int;
        var var308: Int;
        var dyn3: Dynamic;
        var var60: spine.Event;
        var var314: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite.anim.blendMode = h2d.BlendMode.Alpha;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).setDepth(Const.DP_BACKGROUND);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).setPosPixel((switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.viewport.x, (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.viewport.y);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).head.visible = false;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).lvlDisp.dissolveAllFallingObj();
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atkInterphase");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkInterphase");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var91: Bool = true;
            if (animState.tracks.length > 0) {
                var32 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var32 = null;
            }
            if (var32 != null) {
                if (var32.nextTrackLast == -1.0) {
                    animState.tracks[0] = var32.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var32);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var32);
                    queue3.AnimationState_this.animationsChanged = true;
                    var121 = var32.next;
                    while (var121 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var121);
                        var121 = var121.next;
                    }
                    var32.next = null;
                    var32 = var32.mixingFrom;
                    var91 = false;
                } else {
                    var131 = var32.next;
                    while (var131 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var131);
                        var131 = var131.next;
                    }
                    var32.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var32 == null) {
                var162 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var32.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var48 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var177 in 0...length3) {
                        var49 = get2[var177];
                        if ((var49.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var48 = cast(var49.value, Float);
                            break;
                        }
                    }
                }
                var162 = var48;
            }
            obtain2.mixDuration = var162;
            if (animState.tracks.length > 0) {
                timelinesRotation3 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                timelinesRotation3 = null;
            }
            animState.tracks[0] = obtain2;
            if (timelinesRotation3 != null) {
                if (var91) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(timelinesRotation3);
                }
                obtain2.mixingFrom = timelinesRotation3;
                obtain2.mixTime = 0.0;
                if (timelinesRotation3.mixingFrom != null && timelinesRotation3.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(timelinesRotation3.mixTime / timelinesRotation3.mixDuration)));
                }
                timelinesRotation2 = timelinesRotation3.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var244 = 0;
                while (var244 < objects3.length) {
                    dyn = objects3[var244];
                    var247 = cast(dyn, Int);
                    dyn2 = objects3[var244 + 1];
                    var251 = dyn2;
                    if (true) {
                        switch (var247) {
                            case 0:
                                if (var251.listener != null) {
                                    var251.listener.start(var251);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].start(var251);
                                    var255++;
                                }
                            case 1:
                                if (var251.listener != null) {
                                    var251.listener.interrupt(var251);
                                }
                                var263 = 0;
                                while (var263 < listeners2.length) {
                                    listeners2[var263].interrupt(var251);
                                    var263++;
                                }
                            case 2:
                                if (var251.listener != null) {
                                    var251.listener.end(var251);
                                }
                                var272 = 0;
                                while (var272 < listeners2.length) {
                                    listeners2[var272].end(var251);
                                    var272++;
                                }
                                if (var251.listener != null) {
                                    var251.listener.dispose(var251);
                                }
                                var280 = 0;
                                while (var280 < listeners2.length) {
                                    listeners2[var280].dispose(var251);
                                    var280++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var251);
                            case 3:
                                if (var251.listener != null) {
                                    var251.listener.dispose(var251);
                                }
                                var290 = 0;
                                while (var290 < listeners2.length) {
                                    listeners2[var290].dispose(var251);
                                    var290++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var251);
                            case 4:
                                if (var251.listener != null) {
                                    var251.listener.complete(var251);
                                }
                                var301 = 0;
                                while (var301 < listeners2.length) {
                                    listeners2[var301].complete(var251);
                                    var301++;
                                }
                            case 5:
                                var308 = var244;
                                var244++;
                                dyn3 = objects3[var308 + 2];
                                var60 = dyn3;
                                if (var251.listener != null) {
                                    var251.listener.event(var251, var60);
                                }
                                var314 = 0;
                                while (var314 < listeners2.length) {
                                    listeners2[var314].event(var251, var60);
                                    var314++;
                                }
                        }
                    }
                    var244 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_interphase_backgroundCharge.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).cancelVelocities();
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).frict = 0.3;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).disableAllPhysics(true);
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).isOnBg = true;
        (switch (arg0) { case __ClosureCtx_14708.Ctx(__param, _): __param; }).isGoingBg = false;
    };
    }

    public static function __anon_29318(_arg: __ClosureCtx_14701, this_: Float): Void {
        (switch (_arg) { case __ClosureCtx_14701.Ctx(__param, _): __param; }).resetAndWait((switch (_arg) { case __ClosureCtx_14701.Ctx(_, __param): __param; }).lockAiAfter);
        (switch (_arg) { case __ClosureCtx_14701.Ctx(__param, _): __param; }).setAffectS(5, 15.0);
    }

    public static function __anon_29320(arg0: __ClosureCtx_14716, fogShader: Int, index: Int): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        var alertSmoke: HSprite = new HSprite(fxDooku, "dookuBigSmokeFx");
        if (__dcNp != null) {
            __dcNp.addChild(alertSmoke);
        }
        var alertSmokePivot: SpritePivot = alertSmoke.pivot;
        alertSmokePivot.centerFactorX = 0.0;
        alertSmokePivot.centerFactorY = 0.0;
        alertSmokePivot.usingFactor = true;
        alertSmokePivot.isUndefined = false;
        if (__dcNs != null) {
            alertSmoke.smooth = __dcNs;
        }
        alertSmoke.get_anim().play("dookuBigSmokeFx", 99999, null);
        var alertSmokePivot2: SpritePivot = alertSmoke.pivot;
        alertSmokePivot2.centerFactorX = 0.5;
        alertSmokePivot2.centerFactorY = 0.5;
        alertSmokePivot2.usingFactor = true;
        alertSmokePivot2.isUndefined = false;
        var anim: AnimManager = alertSmoke.get_anim();
        var var61: Float = 0.8 + Math.random() * 0.30000000000000004;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var61;
        }
        var var75: Float = (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }).lvlDisp.emitterSpot.x + 4 * fogShader * 24;
        var var81: Float = (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }).lvlDisp.emitterSpot.y + index;
        alertSmoke.posChanged = true;
        alertSmoke.x = var75;
        alertSmoke.posChanged = true;
        alertSmoke.y = var81;
        alertSmoke.posChanged = true;
        alertSmoke.scaleX = 1.0;
        alertSmoke.posChanged = true;
        alertSmoke.scaleY = 1.0;
        alertSmoke.alpha = 0.0;
        (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; })._level.scroller.addChildAt(alertSmoke, Const.DP_FOREGROUND_FX);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return alertSmoke.alpha; }, function(_setV: Dynamic): Void { alertSmoke.alpha = cast(_setV, Float); }, cast 0, 1.0, 9.0 * (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }).get_diffReduc() * 1000.0);
        var var44: (Void -> Tween) = () -> __anon_29323(__ClosureCtx_14712.Ctx((switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }), index, alertSmoke));
        var var46: (Void -> Void);
        var46 = var44;
        _tween.onEnd = var46;
        (cast alertSmoke.addShader((switch (arg0) { case __ClosureCtx_14716.Ctx(_, __param): __param; })) : Foggy);
        (switch (arg0) { case __ClosureCtx_14716.Ctx(__param, _): __param; }).alertSmokes.push(alertSmoke);
    }

    public static function __anon_29323(arg0: __ClosureCtx_14712): Tween {
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14712.Ctx(__param, _, _): __param; }).tw;
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14712.Ctx(_, _, __param): __param; }).y; }, function(offsetY: Dynamic) {
        (switch (arg0) { case __ClosureCtx_14712.Ctx(_, _, __param): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_14712.Ctx(_, _, __param): __param; }).y = cast(offsetY, Float);
    }, (switch (arg0) { case __ClosureCtx_14712.Ctx(__param, _, _): __param; }).lvlDisp.emitterSpot.y, (switch (arg0) { case __ClosureCtx_14712.Ctx(__param, _, _): __param; }).lvlDisp.emitterSpot.y - (10 + (switch (arg0) { case __ClosureCtx_14712.Ctx(_, __param, _): __param; })) * 24, cast 5000);
        return _tween;
    }

    public static function __anon_29335(_arg: __ClosureCtx_14697, this_: Float): Void {
        (switch (_arg) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = (__anon_29336).bind(_arg);
    }

    public static function __anon_29336(arg0: __ClosureCtx_14697): Void {
        Lib.shuffleVector((cast ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).batVolleySpawnOrder) : Array<Dynamic>), (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).rseed.random);
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite.resetGlowToBaseColor();
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).head.visible = true;
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).onLastAnimEnd = null;
        var count: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.count, Int) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.batVolleyCountMul);
        var delayQ: Float = cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.delay, Float) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.batVolleyDelayMul;
        var height: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.range, Int) * (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.batVolleyHeightMul);
        var speed: Null<Float> = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.speed;
        var power: Dynamic = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).power;
        var sineAmp: Null<Float> = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.height;
        var sineFreq: Null<Float> = (switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.width;
        var cy: Int;
        var cx: Int;
        var dirX: Int;
        var dirY: Int;
        var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers;
        if (!bossRushModifiers2.enabled) {
            var batPickedDir2: Int = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).batPickedDir;
            var cx1: Int = (batPickedDir2 == 1 ? (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).aerialSpawnPos[0].cx : (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).aerialSpawnPos[1].cx);
            cy = Std.int((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).aerialSpawnPos[0].cy + cast((switch (arg0) { case __ClosureCtx_14697.Ctx(_, __param, _): __param; }).props.distance, Float));
            (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).spawnBatVolley(cx1, cy, (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).batPickedDir, 0, count, delayQ, (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).batVolleySpawnOrder, height, cast(speed, Float), power, cast(sineAmp, Float), cast(sineFreq, Float), () -> (switch (arg0) { case __ClosureCtx_14697.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null));
        } else {
            var batVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>);
            (cast (ArrayStd.shuffle((cast (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.vertBatVolleys : Array<Dynamic>), null)));
            batVolleys.push(ArrayStd.getRandom((cast (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.lowBatVolleys : Array<Dynamic>), null));
            batVolleys.push(cast (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.vertBatVolleys[0]);
            batVolleys.push(cast (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.vertBatVolleys[1]);
            batVolleys.push(ArrayStd.getRandom((cast (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).bossRushModifiers.highBatVolleys : Array<Dynamic>), null));
            var batVolleysLength: Int = batVolleys.length;
            for (i in 0...batVolleysLength) {
                var batVolley: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; };
                batVolley = batVolleys[i];
                var var183: en.mob.boss.DookuBeast;
                var183 = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; });
                var bossRushModifiers3: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
                bossRushModifiers3 = var183.bossRushModifiers;
                var volleyDelay: Float;
                volleyDelay = var183.bossRushModifiers.batVolleyWaveDelay;
                cx = batVolley.cx;
                cy = batVolley.cy;
                dirX = batVolley.dirX;
                dirY = batVolley.dirY;
                var var47: (Void -> Void);
                var47 = () -> __anon_29340(__ClosureCtx_14718.Ctx(cast ((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).spawnBatVolley), cx, cy, dirX, dirY, count, delayQ, (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).batVolleySpawnOrder, height, cast(speed, Float), power, cast(sineAmp, Float), cast(sineFreq, Float), () -> (switch (arg0) { case __ClosureCtx_14697.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null)));
                (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).delayer.addS(null, var47, volleyDelay * i);
            }
        }
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var205: Bool = true;
            var var64: spine.AnimationState.TrackEntry;
            if (animState.tracks.length > 0) {
                var64 = animState.tracks[0];
            } else {
                var tracks2: Array<Dynamic>;
                tracks2 = animState.tracks;
                var length2: Int;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var64 = null;
            }
            if (var64 != null) {
                if (var64.nextTrackLast == -1.0) {
                    animState.tracks[0] = var64.mixingFrom;
                    var queue2: spine.AnimationState.EventQueue;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var64);
                    var queue3: spine.AnimationState.EventQueue;
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var64);
                    queue3.AnimationState_this.animationsChanged = true;
                    var var242: spine.AnimationState.TrackEntry;
                    var242 = var64.next;
                    while (var242 != null) {
                        var queue4: spine.AnimationState.EventQueue;
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var242);
                        var242 = var242.next;
                    }
                    var64.next = null;
                    var64 = var64.mixingFrom;
                    var205 = false;
                } else {
                    var var252: spine.AnimationState.TrackEntry;
                    var252 = var64.next;
                    while (var252 != null) {
                        var queue5: spine.AnimationState.EventQueue;
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var252);
                        var252 = var252.next;
                    }
                    var64.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = true;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            var var283: Float;
            if (var64 == null) {
                var283 = 0.0;
            } else {
                var data2: spine.AnimationStateData;
                data2 = animState.data;
                var animation2: spine.Animation;
                animation2 = var64.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                var defaultMix2: Float;
                defaultMix2 = data2.defaultMix;
                var get2: Array<Dynamic>;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var var296: Float;
                var296 = defaultMix2;
                if (get2 != null) {
                    var length3: Int;
                    length3 = get2.length;
                    for (var299 in 0...length3) {
                        var var74: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                        var74 = get2[var299];
                        if ((var74.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var296 = cast(var74.value, Float);
                            break;
                        }
                    }
                }
                var283 = var296;
            }
            obtain2.mixDuration = var283;
            var var75: spine.AnimationState.TrackEntry;
            if (animState.tracks.length > 0) {
                var75 = animState.tracks[0];
            } else {
                var tracks3: Array<Dynamic>;
                tracks3 = animState.tracks;
                var length4: Int;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var75 = null;
            }
            animState.tracks[0] = obtain2;
            if (var75 != null) {
                if (var205) {
                    var queue6: spine.AnimationState.EventQueue;
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var75);
                }
                obtain2.mixingFrom = var75;
                obtain2.mixTime = 0.0;
                if (var75.mixingFrom != null && var75.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var75.mixTime / var75.mixDuration)));
                }
                var timelinesRotation2: Array<Float>;
                timelinesRotation2 = var75.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                var objects3: Array<Dynamic>;
                objects3 = queue8.objects;
                var listeners2: Array<Dynamic>;
                listeners2 = queue8.AnimationState_this.listeners;
                var var369: Int;
                var369 = 0;
                while (var369 < objects3.length) {
                    var dyn: Dynamic;
                    dyn = objects3[var369];
                    var var372: Int;
                    var372 = cast(dyn, Int);
                    var dyn2: Dynamic;
                    dyn2 = objects3[var369 + 1];
                    var var376: spine.AnimationState.TrackEntry;
                    var376 = dyn2;
                    if (true) {
                        var var380: Int;
                        var var389: Int;
                        var var398: Int;
                        var var406: Int;
                        var var416: Int;
                        var var427: Int;
                        var var434: Int;
                        var dyn3: Dynamic;
                        var var81: spine.Event;
                        var var440: Int;
                        switch (var372) {
                            case 0:
                                if (var376.listener != null) {
                                    var376.listener.start(var376);
                                }
                                var380 = 0;
                                while (var380 < listeners2.length) {
                                    listeners2[var380].start(var376);
                                    var380++;
                                }
                            case 1:
                                if (var376.listener != null) {
                                    var376.listener.interrupt(var376);
                                }
                                var389 = 0;
                                while (var389 < listeners2.length) {
                                    listeners2[var389].interrupt(var376);
                                    var389++;
                                }
                            case 2:
                                if (var376.listener != null) {
                                    var376.listener.end(var376);
                                }
                                var398 = 0;
                                while (var398 < listeners2.length) {
                                    listeners2[var398].end(var376);
                                    var398++;
                                }
                                if (var376.listener != null) {
                                    var376.listener.dispose(var376);
                                }
                                var406 = 0;
                                while (var406 < listeners2.length) {
                                    listeners2[var406].dispose(var376);
                                    var406++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var376);
                            case 3:
                                if (var376.listener != null) {
                                    var376.listener.dispose(var376);
                                }
                                var416 = 0;
                                while (var416 < listeners2.length) {
                                    listeners2[var416].dispose(var376);
                                    var416++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var376);
                            case 4:
                                if (var376.listener != null) {
                                    var376.listener.complete(var376);
                                }
                                var427 = 0;
                                while (var427 < listeners2.length) {
                                    listeners2[var427].complete(var376);
                                    var427++;
                                }
                            case 5:
                                var434 = var369;
                                var369++;
                                dyn3 = objects3[var434 + 2];
                                var81 = dyn3;
                                if (var376.listener != null) {
                                    var376.listener.event(var376, var81);
                                }
                                var440 = 0;
                                while (var440 < listeners2.length) {
                                    listeners2[var440].event(var376, var81);
                                    var440++;
                                }
                        }
                    }
                    var369 += 2;
                }
                var objects2: Array<Dynamic>;
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14697.Ctx(__param, _, _): __param; }).fireBallInf.lockAiAfter);
    }

    public static function __anon_29340(f: __ClosureCtx_14718): Void {
        (switch (f) { case __ClosureCtx_14718.Ctx(__param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_14718.Ctx(_, __param, _, _, _, _, _, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14718.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }));
    }

    public static function __anon_29343(arg0: __ClosureCtx_14692, atk: Float): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).getPfOnXPos((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.cx);
        if (!(switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.cd.fastCheck.exists(264241152) && (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf != null) {
            var sprite5: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
            var tracks8: Array<Dynamic>;
            var var119: spine.AnimationState.TrackEntry;
            var get7: Array<Dynamic>;
            var var53: spine.AnimationState.TrackEntry;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                var animState4: spine.AnimationState;
                animState4 = sprite5.anim.state;
                var findAnimation5: spine.Animation;
                findAnimation5 = animState4.data.skeletonData.findAnimation("atkGrabCatch");
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabCatch");
                }
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var91: Bool;
                var91 = true;
                var var32: spine.AnimationState.TrackEntry;
                if (animState4.tracks.length > 0) {
                    var32 = animState4.tracks[0];
                } else {
                    tracks8 = animState4.tracks;
                    var length11: Int;
                    length11 = tracks8.length;
                    if (length11 > 1) {
                        tracks8.splice(1, 1 - length11);
                    } else {
                        if (length11 < 1) {
                            tracks8[1 - 1] = null;
                        }
                    }
                    var32 = null;
                }
                if (var32 != null) {
                    if (var32.nextTrackLast == -1.0) {
                        animState4.tracks[0] = var32.mixingFrom;
                        var queue23: spine.AnimationState.EventQueue;
                        queue23 = animState4.queue;
                        queue23.objects.push(1);
                        queue23.objects.push(var32);
                        var queue24: spine.AnimationState.EventQueue;
                        queue24 = animState4.queue;
                        queue24.objects.push(2);
                        queue24.objects.push(var32);
                        queue24.AnimationState_this.animationsChanged = true;
                        var119 = var32.next;
                        while (var119 != null) {
                            var queue25: spine.AnimationState.EventQueue;
                            queue25 = animState4.queue;
                            queue25.objects.push(3);
                            queue25.objects.push(var119);
                            var119 = var119.next;
                        }
                        var32.next = null;
                        var32 = var32.mixingFrom;
                        var91 = false;
                    } else {
                        var var129: spine.AnimationState.TrackEntry;
                        var129 = var32.next;
                        while (var129 != null) {
                            var queue26: spine.AnimationState.EventQueue;
                            queue26 = animState4.queue;
                            queue26.objects.push(3);
                            queue26.objects.push(var129);
                            var129 = var129.next;
                        }
                        var32.next = null;
                    }
                }
                var obtain5: spine.AnimationState.TrackEntry;
                obtain5 = animState4.trackEntryPool.obtain();
                obtain5.trackIndex = 0;
                obtain5.animation = findAnimation5;
                obtain5.loop = false;
                obtain5.eventThreshold = 0.0;
                obtain5.attachmentThreshold = 0.0;
                obtain5.drawOrderThreshold = 0.0;
                obtain5.animationStart = 0.0;
                obtain5.animationEnd = findAnimation5.getDuration();
                obtain5.animationLast = -1.0;
                obtain5.nextAnimationLast = -1.0;
                obtain5.delay = 0.0;
                obtain5.trackTime = 0.0;
                obtain5.trackLast = -1.0;
                obtain5.nextTrackLast = -1.0;
                obtain5.trackEnd = 999999999.0;
                obtain5.timeScale = 1.0;
                obtain5.alpha = 1.0;
                obtain5.interruptAlpha = 1.0;
                obtain5.mixTime = 0.0;
                var var160: Float;
                if (var32 == null) {
                    var160 = 0.0;
                } else {
                    var data5: spine.AnimationStateData;
                    data5 = animState4.data;
                    var animation5: spine.Animation;
                    animation5 = var32.animation;
                    if (animation5 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation5 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data5.tempAnimationStateDataKey.a1 = animation5;
                    data5.tempAnimationStateDataKey.a2 = findAnimation5;
                    var tempAnimationStateDataKey5: spine.AnimationStateData.AnimationStateDataKey;
                    tempAnimationStateDataKey5 = data5.tempAnimationStateDataKey;
                    var defaultMix5: Float;
                    defaultMix5 = data5.defaultMix;
                    get7 = data5.animationToMixTime.get(tempAnimationStateDataKey5.getHashCode());
                    var var50: Float;
                    var50 = defaultMix5;
                    if (get7 != null) {
                        var length12: Int;
                        length12 = get7.length;
                        for (var175 in 0...length12) {
                            var var51: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
                            var51 = get7[var175];
                            if ((var51.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey5)) {
                                var50 = cast(var51.value, Float);
                                break;
                            }
                        }
                    }
                    var160 = var50;
                }
                obtain5.mixDuration = var160;
                if (animState4.tracks.length > 0) {
                    var53 = animState4.tracks[0];
                } else {
                    var tracks9: Array<Dynamic>;
                    tracks9 = animState4.tracks;
                    var length13: Int;
                    length13 = tracks9.length;
                    if (length13 > 1) {
                        tracks9.splice(1, 1 - length13);
                    } else {
                        if (length13 < 1) {
                            tracks9[1 - 1] = null;
                        }
                    }
                    var53 = null;
                }
                animState4.tracks[0] = obtain5;
                if (var53 != null) {
                    if (var91) {
                        var queue27: spine.AnimationState.EventQueue;
                        queue27 = animState4.queue;
                        queue27.objects.push(1);
                        queue27.objects.push(var53);
                    }
                    obtain5.mixingFrom = var53;
                    obtain5.mixTime = 0.0;
                    if (var53.mixingFrom != null && var53.mixDuration > 0.0) {
                        obtain5.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var53.mixTime / var53.mixDuration)));
                    }
                    var timelinesRotation5: Array<Float>;
                    timelinesRotation5 = var53.timelinesRotation;
                    (cast timelinesRotation5.splice(0, timelinesRotation5.length) : Array<Float>);
                }
                var queue28: spine.AnimationState.EventQueue;
                queue28 = animState4.queue;
                queue28.objects.push(0);
                queue28.objects.push(obtain5);
                queue28.AnimationState_this.animationsChanged = true;
                var queue29: spine.AnimationState.EventQueue;
                queue29 = animState4.queue;
                if (!queue29.drainDisabled) {
                    queue29.drainDisabled = true;
                    var objects11: Array<Dynamic>;
                    objects11 = queue29.objects;
                    var listeners5: Array<Dynamic>;
                    listeners5 = queue29.AnimationState_this.listeners;
                    var var242: Int;
                    var242 = 0;
                    while (var242 < objects11.length) {
                        var dyn10: Dynamic;
                        dyn10 = objects11[var242];
                        var var245: Int;
                        var245 = cast(dyn10, Int);
                        var dyn11: Dynamic;
                        dyn11 = objects11[var242 + 1];
                        var var249: spine.AnimationState.TrackEntry;
                        var249 = dyn11;
                        if (true) {
                            var var253: Int;
                            var var261: Int;
                            var var270: Int;
                            var var278: Int;
                            var var288: Int;
                            var var299: Int;
                            var var306: Int;
                            var dyn12: Dynamic;
                            var var62: spine.Event;
                            var var312: Int;
                            switch (var245) {
                                case 0:
                                    if (var249.listener != null) {
                                        var249.listener.start(var249);
                                    }
                                    var253 = 0;
                                    while (var253 < listeners5.length) {
                                        listeners5[var253].start(var249);
                                        var253++;
                                    }
                                case 1:
                                    if (var249.listener != null) {
                                        var249.listener.interrupt(var249);
                                    }
                                    var261 = 0;
                                    while (var261 < listeners5.length) {
                                        listeners5[var261].interrupt(var249);
                                        var261++;
                                    }
                                case 2:
                                    if (var249.listener != null) {
                                        var249.listener.end(var249);
                                    }
                                    var270 = 0;
                                    while (var270 < listeners5.length) {
                                        listeners5[var270].end(var249);
                                        var270++;
                                    }
                                    if (var249.listener != null) {
                                        var249.listener.dispose(var249);
                                    }
                                    var278 = 0;
                                    while (var278 < listeners5.length) {
                                        listeners5[var278].dispose(var249);
                                        var278++;
                                    }
                                    queue29.AnimationState_this.trackEntryPool.free(var249);
                                case 3:
                                    if (var249.listener != null) {
                                        var249.listener.dispose(var249);
                                    }
                                    var288 = 0;
                                    while (var288 < listeners5.length) {
                                        listeners5[var288].dispose(var249);
                                        var288++;
                                    }
                                    queue29.AnimationState_this.trackEntryPool.free(var249);
                                case 4:
                                    if (var249.listener != null) {
                                        var249.listener.complete(var249);
                                    }
                                    var299 = 0;
                                    while (var299 < listeners5.length) {
                                        listeners5[var299].complete(var249);
                                        var299++;
                                    }
                                case 5:
                                    var306 = var242;
                                    var242++;
                                    dyn12 = objects11[var306 + 2];
                                    var62 = dyn12;
                                    if (var249.listener != null) {
                                        var249.listener.event(var249, var62);
                                    }
                                    var312 = 0;
                                    while (var312 < listeners5.length) {
                                        listeners5[var312].event(var249, var62);
                                        var312++;
                                    }
                            }
                        }
                        var242 += 2;
                    }
                    var objects10: Array<Dynamic>;
                    objects10 = queue29.objects;
                    objects10.splice(0, objects10.length);
                    queue29.drainDisabled = false;
                }
            }
            (switch (arg0) { case __ClosureCtx_14692.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
            (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sbDookuFx, "fxAtkGrab/fxAtkGrabCatch", ((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dir, false, 90, null, null);
            (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var119: Float;
        var aRelativeTo: Entity;
        var var144: Float;
        var aRelativeTo2: Entity;
        var var23: Bool;
        var get7: Float;
        var aRelativeTo3: Entity;
        var aRelativeTo4: Entity;
        var var28: Bool;
        var var224: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var var116: Bool;
        var var281: Float;
        var aRelativeTo7: Entity;
        var var304: Float;
        var aRelativeTo8: Entity;
        var var326: Bool;
        var var328: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var var376: Bool;
        var var378: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var var431: Float;
        var aRelativeTo13: Entity;
        var var445: Float;
        var aRelativeTo14: Entity;
        var aRelativeTo15: Entity;
        var var482: Float;
        var var491: Float;
        var var519: Float;
        var aRelativeTo16: Entity;
        var var546: Float;
        var aRelativeTo17: Entity;
        var var571: Bool;
        var var574: Float;
        var aRelativeTo18: Entity;
        var aRelativeTo19: Entity;
        var var624: Bool;
        var var627: Float;
        var aRelativeTo20: Entity;
        var aRelativeTo21: Entity;
        var sprite4: en.mob.boss.DookuBeastSpr;
        var animState3: spine.AnimationState;
        var findAnimation4: spine.Animation;
        var var709: Bool;
        var var45: spine.AnimationState.TrackEntry;
        var tracks6: Array<Dynamic>;
        var length8: Int;
        var queue16: spine.AnimationState.EventQueue;
        var queue17: spine.AnimationState.EventQueue;
        var var734: spine.AnimationState.TrackEntry;
        var queue18: spine.AnimationState.EventQueue;
        var objects7: Array<Dynamic>;
        var var741: spine.AnimationState.TrackEntry;
        var queue19: spine.AnimationState.EventQueue;
        var objects8: Array<Dynamic>;
        var obtain4: spine.AnimationState.TrackEntry;
        var var768: Float;
        var data4: spine.AnimationStateData;
        var animation4: spine.Animation;
        var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix4: Float;
        var get6: Array<Dynamic>;
        var var780: Float;
        var length9: Int;
        var var59: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var var60: spine.AnimationState.TrackEntry;
        var tracks7: Array<Dynamic>;
        var length10: Int;
        var queue20: spine.AnimationState.EventQueue;
        var timelinesRotation4: Array<Float>;
        var queue21: spine.AnimationState.EventQueue;
        var queue22: spine.AnimationState.EventQueue;
        var objects9: Array<Dynamic>;
        var listeners4: Array<Dynamic>;
        var dyn7: Dynamic;
        var var840: Int;
        var dyn8: Dynamic;
        var var844: spine.AnimationState.TrackEntry;
        var var848: Int;
        var var856: Int;
        var var865: Int;
        var var873: Int;
        var var878: spine.AnimationState;
        var var883: Int;
        var var889: spine.AnimationState;
        var var894: Int;
        var var901: Int;
        var dyn9: Dynamic;
        var var68: spine.Event;
        var var907: Int;
        var objects6: Array<Dynamic>;
        var cd3: tool.Cooldown;
        var tryGetAtlas2: SpriteLib;
        var var942: Null<Float>;
        var var75: Null<Float>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var dookuFist3: HSprite;
        var leftHandX: Float;
        var leftHandY: Float;
        var gameController: tool.Controller.ControllerAccess;
        var var999: en.mob.boss.DookuBeastSpr;
        var var1008: spine.AnimationState;
        var var1012: spine.Animation;
        var var1019: Bool;
        var var1026: spine.AnimationState.TrackEntry;
        var var1029: Array<Dynamic>;
        var var1031: Int;
        var var1047: spine.AnimationState.EventQueue;
        var var1054: spine.AnimationState.EventQueue;
        var var1063: spine.AnimationState.TrackEntry;
        var var1064: spine.AnimationState.EventQueue;
        var var1065: Array<Dynamic>;
        var var1067: Dynamic;
        var var1069: Array<Dynamic>;
        var var1075: spine.AnimationState.TrackEntry;
        var var1076: spine.AnimationState.EventQueue;
        var var1077: Array<Dynamic>;
        var var1079: Dynamic;
        var var1081: Array<Dynamic>;
        var var1087: spine.AnimationState.TrackEntry;
        var var1107: Float;
        var var1108: spine.AnimationStateData;
        var var1109: spine.Animation;
        var var1116: spine.AnimationStateData.AnimationStateDataKey;
        var var1117: Float;
        var var1121: Array<Dynamic>;
        var var1122: Float;
        var var1124: Int;
        var var1127: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var1130: Dynamic;
        var var1131: spine.AnimationStateData.AnimationStateDataKey;
        var var1133: Dynamic;
        var var1134: Float;
        var var1141: spine.AnimationState.TrackEntry;
        var var1144: Array<Dynamic>;
        var var1146: Int;
        var var1159: spine.AnimationState.EventQueue;
        var var1181: Array<Float>;
        var var1186: spine.AnimationState.EventQueue;
        var var1195: spine.AnimationState.EventQueue;
        var var1198: Array<Dynamic>;
        var var1200: Array<Dynamic>;
        var var1201: Int;
        var var1203: Dynamic;
        var var1204: Int;
        var var1207: Dynamic;
        var var1208: spine.AnimationState.TrackEntry;
        var var1213: Int;
        var var1216: spine.AnimationStateListener;
        var var1222: Int;
        var var1225: spine.AnimationStateListener;
        var var1231: Int;
        var var1234: spine.AnimationStateListener;
        var var1239: Int;
        var var1241: spine.AnimationStateListener;
        var var1249: Int;
        var var1252: spine.AnimationStateListener;
        var var1260: Int;
        var var1263: spine.AnimationStateListener;
        var var1267: Int;
        var var1270: Dynamic;
        var var1271: spine.Event;
        var var1274: Int;
        var var1277: spine.AnimationStateListener;
        var var1282: Array<Dynamic>;
        var var1244: spine.AnimationState;
        var var1255: spine.AnimationState;
        var r: Float = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.props.width, Float) * 24.0;
        var h: Float = cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, h);
        a.setAbsolutePos((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cx * 24, (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cy * 24);
        var var11: Int = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.life;
        if (var11 > 0) {
            var gameHero6: en.Hero = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
            var11 = gameHero6.life;
            if (var11 > 0 && !gameHero6.destroyed) {
                if (gameHero6.useRectHitbox) {
                    if (a.isCircle) {
                        if (a.relativeTo == null) {
                            var119 = a.x;
                        } else {
                            aRelativeTo = a.relativeTo;
                            var119 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        if (var119 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (a.relativeTo == null) {
                                var144 = a.x;
                            } else {
                                aRelativeTo2 = a.relativeTo;
                                var144 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var23 = var144 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (a.relativeTo == null) {
                                get7 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo3 = a.relativeTo;
                                    get7 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo4 = a.relativeTo;
                                    get7 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                }
                            }
                            var28 = get7 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var28 = false;
                        }
                        if (var28) {
                            if (a.relativeTo == null) {
                                var224 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo5 = a.relativeTo;
                                    var224 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo6 = a.relativeTo;
                                    var224 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                }
                            }
                            var116 = var224 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var116 = false;
                        }
                    } else {
                        if (a.relativeTo == null) {
                            var281 = a.x;
                        } else {
                            aRelativeTo7 = a.relativeTo;
                            var281 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        if (var281 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx * 0.5) {
                            if (a.relativeTo == null) {
                                var304 = a.x;
                            } else {
                                aRelativeTo8 = a.relativeTo;
                                var304 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var326 = var304 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx * 0.5;
                        } else {
                            var326 = false;
                        }
                        if (var326) {
                            if (a.relativeTo == null) {
                                var328 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo9 = a.relativeTo;
                                    var328 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo10 = a.relativeTo;
                                    var328 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                }
                            }
                            var376 = var328 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            if (a.relativeTo == null) {
                                var378 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo11 = a.relativeTo;
                                    var378 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo12 = a.relativeTo;
                                    var378 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            var116 = var378 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            var116 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        if (a.relativeTo == null) {
                            var431 = a.x;
                        } else {
                            aRelativeTo13 = a.relativeTo;
                            var431 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        if (a.relativeTo == null) {
                            var445 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                aRelativeTo14 = a.relativeTo;
                                var445 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                aRelativeTo15 = a.relativeTo;
                                var445 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                            }
                        }
                        var482 = (gameHero6.cx + gameHero6.xr) * 24.0;
                        var491 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5;
                        var116 = (var431 - var482) * (var431 - var482) + (var445 - var491) * (var445 - var491) <= (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius);
                    } else {
                        if (a.relativeTo == null) {
                            var519 = a.x;
                        } else {
                            aRelativeTo16 = a.relativeTo;
                            var519 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        if ((gameHero6.cx + gameHero6.xr) * 24.0 >= var519 - a.widPx * 0.5 - gameHero6.radius * 0.75) {
                            if (a.relativeTo == null) {
                                var546 = a.x;
                            } else {
                                aRelativeTo17 = a.relativeTo;
                                var546 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var571 = (gameHero6.cx + gameHero6.xr) * 24.0 < var546 + a.widPx * 0.5 + gameHero6.radius * 0.75;
                        } else {
                            var571 = false;
                        }
                        if (var571) {
                            if (a.relativeTo == null) {
                                var574 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo18 = a.relativeTo;
                                    var574 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo19 = a.relativeTo;
                                    var574 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                }
                            }
                            var624 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 >= var574 - a.heiPx * 0.5 - gameHero6.radius * 0.75;
                        } else {
                            var624 = false;
                        }
                        if (var624) {
                            if (a.relativeTo == null) {
                                var627 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo20 = a.relativeTo;
                                    var627 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo21 = a.relativeTo;
                                    var627 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                }
                            }
                            var116 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 < var627 + a.heiPx * 0.5 + gameHero6.radius * 0.75;
                        } else {
                            var116 = false;
                        }
                    }
                }
            } else {
                var116 = false;
            }
        } else {
            var116 = false;
        }
        if (var116) {
            if ((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.canBeHitBy((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }))) {
                var11 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.affects[3].length;
                if (var11 <= 0) {
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.collisionMode = CollisionMode.None;
                    sprite4 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        animState3 = sprite4.anim.state;
                        findAnimation4 = animState3.data.skeletonData.findAnimation("atkGrabCaught");
                        if (findAnimation4 == null) {
                            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabCaught");
                        }
                        if (findAnimation4 == null) {
                            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                        }
                        var709 = true;
                        if (animState3.tracks.length > 0) {
                            var45 = animState3.tracks[0];
                        } else {
                            tracks6 = animState3.tracks;
                            length8 = tracks6.length;
                            if (length8 > 1) {
                                tracks6.splice(1, 1 - length8);
                            } else {
                                if (length8 < 1) {
                                    tracks6[1 - 1] = null;
                                }
                            }
                            var45 = null;
                        }
                        if (var45 != null) {
                            if (var45.nextTrackLast == -1.0) {
                                animState3.tracks[0] = var45.mixingFrom;
                                queue16 = animState3.queue;
                                queue16.objects.push(1);
                                queue16.objects.push(var45);
                                queue17 = animState3.queue;
                                queue17.objects.push(2);
                                queue17.objects.push(var45);
                                queue17.AnimationState_this.animationsChanged = true;
                                var734 = var45.next;
                                while (var734 != null) {
                                    queue18 = animState3.queue;
                                    queue18.objects.push(3);
                                    objects7 = queue18.objects;
                                    queue18.objects.push(var734);
                                    var734 = var734.next;
                                }
                                var45.next = null;
                                var45 = var45.mixingFrom;
                                var709 = false;
                            } else {
                                var741 = var45.next;
                                while (var741 != null) {
                                    queue19 = animState3.queue;
                                    queue19.objects.push(3);
                                    objects8 = queue19.objects;
                                    queue19.objects.push(var741);
                                    var741 = var741.next;
                                }
                                var45.next = null;
                            }
                        }
                        obtain4 = animState3.trackEntryPool.obtain();
                        obtain4.trackIndex = 0;
                        obtain4.animation = findAnimation4;
                        obtain4.loop = false;
                        obtain4.eventThreshold = 0.0;
                        obtain4.attachmentThreshold = 0.0;
                        obtain4.drawOrderThreshold = 0.0;
                        obtain4.animationStart = 0.0;
                        obtain4.animationEnd = findAnimation4.getDuration();
                        obtain4.animationLast = -1.0;
                        obtain4.nextAnimationLast = -1.0;
                        obtain4.delay = 0.0;
                        obtain4.trackTime = 0.0;
                        obtain4.trackLast = -1.0;
                        obtain4.nextTrackLast = -1.0;
                        obtain4.trackEnd = 999999999.0;
                        obtain4.timeScale = 1.0;
                        obtain4.alpha = 1.0;
                        obtain4.interruptAlpha = 1.0;
                        obtain4.mixTime = 0.0;
                        if (var45 == null) {
                            var768 = 0.0;
                        } else {
                            data4 = animState3.data;
                            animation4 = var45.animation;
                            if (animation4 == null) {
                                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                            }
                            if (findAnimation4 == null) {
                                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                            }
                            data4.tempAnimationStateDataKey.a1 = animation4;
                            data4.tempAnimationStateDataKey.a2 = findAnimation4;
                            tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                            defaultMix4 = data4.defaultMix;
                            get6 = data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                            var780 = defaultMix4;
                            if (get6 != null) {
                                length9 = get6.length;
                                for (var782 in 0...length9) {
                                    var59 = get6[var782];
                                    key2 = var59.key;
                                    if ((var59.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                                        value2 = var59.value;
                                        var780 = cast(var59.value, Float);
                                        break;
                                    }
                                }
                            }
                            var768 = var780;
                        }
                        obtain4.mixDuration = var768;
                        if (animState3.tracks.length > 0) {
                            var60 = animState3.tracks[0];
                        } else {
                            tracks7 = animState3.tracks;
                            length10 = tracks7.length;
                            if (length10 > 1) {
                                tracks7.splice(1, 1 - length10);
                            } else {
                                if (length10 < 1) {
                                    tracks7[1 - 1] = null;
                                }
                            }
                            var60 = null;
                        }
                        animState3.tracks[0] = obtain4;
                        if (var60 != null) {
                            if (var709) {
                                queue20 = animState3.queue;
                                queue20.objects.push(1);
                                queue20.objects.push(var60);
                            }
                            obtain4.mixingFrom = var60;
                            obtain4.mixTime = 0.0;
                            if (var60.mixingFrom != null && var60.mixDuration > 0.0) {
                                obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var60.mixTime / var60.mixDuration)));
                            }
                            timelinesRotation4 = var60.timelinesRotation;
                            (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
                        }
                        queue21 = animState3.queue;
                        queue21.objects.push(0);
                        queue21.objects.push(obtain4);
                        queue21.AnimationState_this.animationsChanged = true;
                        queue22 = animState3.queue;
                        if (!queue22.drainDisabled) {
                            queue22.drainDisabled = true;
                            objects9 = queue22.objects;
                            listeners4 = queue22.AnimationState_this.listeners;
                            var11 = 0;
                            while (var11 < objects9.length) {
                                dyn7 = objects9[var11];
                                var840 = cast(dyn7, Int);
                                dyn8 = objects9[var11 + 1];
                                var844 = dyn8;
                                if (true) {
                                    switch (var840) {
                                        case 0:
                                            if (var844.listener != null) {
                                                var844.listener.start(var844);
                                            }
                                            var848 = 0;
                                            while (var848 < listeners4.length) {
                                                listeners4[var848].start(var844);
                                                var848++;
                                            }
                                        case 1:
                                            if (var844.listener != null) {
                                                var844.listener.interrupt(var844);
                                            }
                                            var856 = 0;
                                            while (var856 < listeners4.length) {
                                                listeners4[var856].interrupt(var844);
                                                var856++;
                                            }
                                        case 2:
                                            if (var844.listener != null) {
                                                var844.listener.end(var844);
                                            }
                                            var865 = 0;
                                            while (var865 < listeners4.length) {
                                                listeners4[var865].end(var844);
                                                var865++;
                                            }
                                            if (var844.listener != null) {
                                                var844.listener.dispose(var844);
                                            }
                                            var873 = 0;
                                            while (var873 < listeners4.length) {
                                                listeners4[var873].dispose(var844);
                                                var873++;
                                            }
                                            var878 = queue22.AnimationState_this;
                                            queue22.AnimationState_this.trackEntryPool.free(var844);
                                        case 3:
                                            if (var844.listener != null) {
                                                var844.listener.dispose(var844);
                                            }
                                            var883 = 0;
                                            while (var883 < listeners4.length) {
                                                listeners4[var883].dispose(var844);
                                                var883++;
                                            }
                                            var889 = queue22.AnimationState_this;
                                            queue22.AnimationState_this.trackEntryPool.free(var844);
                                        case 4:
                                            if (var844.listener != null) {
                                                var844.listener.complete(var844);
                                            }
                                            var894 = 0;
                                            while (var894 < listeners4.length) {
                                                listeners4[var894].complete(var844);
                                                var894++;
                                            }
                                        case 5:
                                            var901 = var11;
                                            var11++;
                                            dyn9 = objects9[var901 + 2];
                                            var68 = dyn9;
                                            if (var844.listener != null) {
                                                var844.listener.event(var844, var68);
                                            }
                                            var907 = 0;
                                            while (var907 < listeners4.length) {
                                                listeners4[var907].event(var844, var68);
                                                var907++;
                                            }
                                    }
                                }
                                var11 += 2;
                            }
                            objects6 = queue22.objects;
                            objects6.splice(0, objects6.length);
                            queue22.drainDisabled = false;
                        }
                    }
                    cd3 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cd;
                    cd3._setF(1646264320, 10.0 * (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cd.baseFps, false);
                    tryGetAtlas2 = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
                    var942 = 0.5;
                    var75 = 0.5;
                    if (var75 == null) {
                        var75 = 0.0;
                    }
                    if (var942 == null) {
                        var942 = 0.0;
                    }
                    hSprite = new HSprite(tryGetAtlas2, "dookuFist");
                    if (__dcNp != null) {
                        __dcNp.addChild(hSprite);
                    }
                    pivot2 = hSprite.pivot;
                    pivot2.centerFactorX = cast(var942, Float);
                    pivot2.centerFactorY = cast(var75, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    if (__dcNs != null) {
                        hSprite.smooth = __dcNs;
                    }
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dookuFist = hSprite;
                    dookuFist3 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dookuFist;
                    leftHandX = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).getLeftHandX();
                    leftHandY = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).getLeftHandY();
                    dookuFist3.posChanged = true;
                    dookuFist3.x = leftHandX;
                    dookuFist3.posChanged = true;
                    dookuFist3.y = leftHandY;
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.scroller.addChildAt((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dookuFist, Const.DP_ROOM_FRONT_HERO);
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.lockControlsS(10.0);
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
                    gameController = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.controller;
                    if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                        gameController.parent.gc.rumble(0.2, 0.1);
                    }
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var atk: tool.atk.AttackData;
        var gameHero5: en.Hero;
        var gameHero2: en.Hero;
        var gameHero3: en.Hero;
        var gameHero4: en.Hero;
        var dookuFist2: HSprite;
        var sprite3: en.mob.boss.DookuBeastSpr;
        var animState2: spine.AnimationState;
        var findAnimation3: spine.Animation;
        var var247: Bool;
        var var59: spine.AnimationState.TrackEntry;
        var tracks4: Array<Dynamic>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var279: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var289: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var obtain3: spine.AnimationState.TrackEntry;
        var var320: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get4: Array<Dynamic>;
        var var333: Float;
        var length6: Int;
        var var75: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var77: spine.AnimationState.TrackEntry;
        var tracks5: Array<Dynamic>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var queue14: spine.AnimationState.EventQueue;
        var queue15: spine.AnimationState.EventQueue;
        var objects5: Array<Dynamic>;
        var listeners3: Array<Dynamic>;
        var var403: Int;
        var dyn4: Dynamic;
        var var406: Int;
        var dyn5: Dynamic;
        var var410: spine.AnimationState.TrackEntry;
        var var414: Int;
        var var422: Int;
        var var431: Int;
        var var439: Int;
        var var449: Int;
        var var460: Int;
        var var467: Int;
        var dyn6: Dynamic;
        var var86: spine.Event;
        var var473: Int;
        var objects4: Array<Dynamic>;
        var cd2: tool.Cooldown;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.viewport.shakeS(0.2, 0.5, 1.3);
        var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
        if (gameHero.spr != null) {
            var heroLife: Int = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.life;
            if (heroLife > 0) {
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.collisionMode = CollisionMode.Normal;
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.setPosPixel((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf.get_pfCenterX(), (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf.get_rFootY());
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.spr.get_anim().stopWithStateAnims();
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.unlockControls();
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.setAffectS(8, cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.props.duration, Float));
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.setAffectS(63, cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.props.duration, Float));
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.setAffectS(0, cast((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.props.duration, Float));
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero.interruptHeroSkills();
                atk = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.power, null);
                atk.addTag(7);
                atk.addTag(5);
                atk.addTag(9);
                tool.atk.AttackUtils.hit(atk, (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero);
                gameHero5 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
                gameHero2 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.fx.landHeavy((gameHero5.cx + gameHero5.xr) * 24.0, (gameHero2.cy + gameHero2.yr) * 24.0, null, null);
                gameHero3 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
                gameHero4 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.game.hero;
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.fx.shockwave((gameHero3.cx + gameHero3.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0, 72.0);
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hero_stun.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                dookuFist2 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dookuFist;
                if (dookuFist2 != null && dookuFist2.parent != null) {
                    dookuFist2.parent.removeChild(dookuFist2);
                }
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).dookuFist = null;
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf.addForce(2.0);
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sbDookuFx, "fxAtkGrab/fxAtkGrabEnd", (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf.get_pfCenterX(), (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).targetGrabPf.get_rFootY(), 1, false, 90, null, null);
                sprite3 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    animState2 = sprite3.anim.state;
                    findAnimation3 = animState2.data.skeletonData.findAnimation("atkGrabEnd");
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabEnd");
                    }
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                    }
                    var247 = true;
                    if (animState2.tracks.length > 0) {
                        var59 = animState2.tracks[0];
                    } else {
                        tracks4 = animState2.tracks;
                        length5 = tracks4.length;
                        if (length5 > 1) {
                            tracks4.splice(1, 1 - length5);
                        } else {
                            if (length5 < 1) {
                                tracks4[1 - 1] = null;
                            }
                        }
                        var59 = null;
                    }
                    if (var59 != null) {
                        if (var59.nextTrackLast == -1.0) {
                            animState2.tracks[0] = var59.mixingFrom;
                            queue9 = animState2.queue;
                            queue9.objects.push(1);
                            queue9.objects.push(var59);
                            queue10 = animState2.queue;
                            queue10.objects.push(2);
                            queue10.objects.push(var59);
                            queue10.AnimationState_this.animationsChanged = true;
                            var279 = var59.next;
                            while (var279 != null) {
                                queue11 = animState2.queue;
                                queue11.objects.push(3);
                                queue11.objects.push(var279);
                                var279 = var279.next;
                            }
                            var59.next = null;
                            var59 = var59.mixingFrom;
                            var247 = false;
                        } else {
                            var289 = var59.next;
                            while (var289 != null) {
                                queue12 = animState2.queue;
                                queue12.objects.push(3);
                                queue12.objects.push(var289);
                                var289 = var289.next;
                            }
                            var59.next = null;
                        }
                    }
                    obtain3 = animState2.trackEntryPool.obtain();
                    obtain3.trackIndex = 0;
                    obtain3.animation = findAnimation3;
                    obtain3.loop = false;
                    obtain3.eventThreshold = 0.0;
                    obtain3.attachmentThreshold = 0.0;
                    obtain3.drawOrderThreshold = 0.0;
                    obtain3.animationStart = 0.0;
                    obtain3.animationEnd = findAnimation3.getDuration();
                    obtain3.animationLast = -1.0;
                    obtain3.nextAnimationLast = -1.0;
                    obtain3.delay = 0.0;
                    obtain3.trackTime = 0.0;
                    obtain3.trackLast = -1.0;
                    obtain3.nextTrackLast = -1.0;
                    obtain3.trackEnd = 999999999.0;
                    obtain3.timeScale = 1.0;
                    obtain3.alpha = 1.0;
                    obtain3.interruptAlpha = 1.0;
                    obtain3.mixTime = 0.0;
                    if (var59 == null) {
                        var320 = 0.0;
                    } else {
                        data3 = animState2.data;
                        animation3 = var59.animation;
                        if (animation3 == null) {
                            throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                        }
                        if (findAnimation3 == null) {
                            throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                        }
                        data3.tempAnimationStateDataKey.a1 = animation3;
                        data3.tempAnimationStateDataKey.a2 = findAnimation3;
                        tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                        defaultMix3 = data3.defaultMix;
                        get4 = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                        var333 = defaultMix3;
                        if (get4 != null) {
                            length6 = get4.length;
                            for (aRelativeTo9 in 0...length6) {
                                var75 = get4[aRelativeTo9];
                                if ((var75.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                    var333 = cast(var75.value, Float);
                                    break;
                                }
                            }
                        }
                        var320 = var333;
                    }
                    obtain3.mixDuration = var320;
                    if (animState2.tracks.length > 0) {
                        var77 = animState2.tracks[0];
                    } else {
                        tracks5 = animState2.tracks;
                        length7 = tracks5.length;
                        if (length7 > 1) {
                            tracks5.splice(1, 1 - length7);
                        } else {
                            if (length7 < 1) {
                                tracks5[1 - 1] = null;
                            }
                        }
                        var77 = null;
                    }
                    animState2.tracks[0] = obtain3;
                    if (var77 != null) {
                        if (var247) {
                            queue13 = animState2.queue;
                            queue13.objects.push(1);
                            queue13.objects.push(var77);
                        }
                        obtain3.mixingFrom = var77;
                        obtain3.mixTime = 0.0;
                        if (var77.mixingFrom != null && var77.mixDuration > 0.0) {
                            obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var77.mixTime / var77.mixDuration)));
                        }
                        timelinesRotation3 = var77.timelinesRotation;
                        (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
                    }
                    queue14 = animState2.queue;
                    queue14.objects.push(0);
                    queue14.objects.push(obtain3);
                    queue14.AnimationState_this.animationsChanged = true;
                    queue15 = animState2.queue;
                    if (!queue15.drainDisabled) {
                        queue15.drainDisabled = true;
                        objects5 = queue15.objects;
                        listeners3 = queue15.AnimationState_this.listeners;
                        var403 = 0;
                        while (var403 < objects5.length) {
                            dyn4 = objects5[var403];
                            var406 = cast(dyn4, Int);
                            dyn5 = objects5[var403 + 1];
                            var410 = dyn5;
                            if (true) {
                                switch (var406) {
                                    case 0:
                                        if (var410.listener != null) {
                                            var410.listener.start(var410);
                                        }
                                        var414 = 0;
                                        while (var414 < listeners3.length) {
                                            listeners3[var414].start(var410);
                                            var414++;
                                        }
                                    case 1:
                                        if (var410.listener != null) {
                                            var410.listener.interrupt(var410);
                                        }
                                        var422 = 0;
                                        while (var422 < listeners3.length) {
                                            listeners3[var422].interrupt(var410);
                                            var422++;
                                        }
                                    case 2:
                                        if (var410.listener != null) {
                                            var410.listener.end(var410);
                                        }
                                        var431 = 0;
                                        while (var431 < listeners3.length) {
                                            listeners3[var431].end(var410);
                                            var431++;
                                        }
                                        if (var410.listener != null) {
                                            var410.listener.dispose(var410);
                                        }
                                        var439 = 0;
                                        while (var439 < listeners3.length) {
                                            listeners3[var439].dispose(var410);
                                            var439++;
                                        }
                                        queue15.AnimationState_this.trackEntryPool.free(var410);
                                    case 3:
                                        if (var410.listener != null) {
                                            var410.listener.dispose(var410);
                                        }
                                        var449 = 0;
                                        while (var449 < listeners3.length) {
                                            listeners3[var449].dispose(var410);
                                            var449++;
                                        }
                                        queue15.AnimationState_this.trackEntryPool.free(var410);
                                    case 4:
                                        if (var410.listener != null) {
                                            var410.listener.complete(var410);
                                        }
                                        var460 = 0;
                                        while (var460 < listeners3.length) {
                                            listeners3[var460].complete(var410);
                                            var460++;
                                        }
                                    case 5:
                                        var467 = var403;
                                        var403++;
                                        dyn6 = objects5[var467 + 2];
                                        var86 = dyn6;
                                        if (var410.listener != null) {
                                            var410.listener.event(var410, var86);
                                        }
                                        var473 = 0;
                                        while (var473 < listeners3.length) {
                                            listeners3[var473].event(var410, var86);
                                            var473++;
                                        }
                                }
                            }
                            var403 += 2;
                        }
                        objects4 = queue15.objects;
                        objects4.splice(0, objects4.length);
                        queue15.drainDisabled = false;
                    }
                }
                cd2 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).cd;
                cd2._unsetK(1646264320);
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var23: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var tracks8: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var106: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var137: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var41: Float;
        var length3: Int;
        var animation4: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var219: Int;
        var dyn: Dynamic;
        var var222: Int;
        var dyn2: Dynamic;
        var var226: spine.AnimationState.TrackEntry;
        var var230: Int;
        var var238: Int;
        var var247: Int;
        var var255: Int;
        var var265: Int;
        var var276: Int;
        var var283: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var289: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.visible = true;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var68: Bool = true;
            if (animState.tracks.length > 0) {
                var23 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState.tracks[0] = var23.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var23);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var23);
                    queue3.AnimationState_this.animationsChanged = true;
                    tracks8 = var23.next;
                    while (tracks8 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(tracks8);
                        tracks8 = tracks8.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var68 = false;
                } else {
                    var106 = var23.next;
                    while (var106 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var106);
                        var106 = var106.next;
                    }
                    var23.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var23 == null) {
                var137 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var23.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var41 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var152 in 0...length3) {
                        animation4 = get2[var152];
                        if ((animation4.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var41 = cast(animation4.value, Float);
                            break;
                        }
                    }
                }
                var137 = var41;
            }
            obtain2.mixDuration = var137;
            if (animState.tracks.length > 0) {
                var44 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState.tracks[0] = obtain2;
            if (var44 != null) {
                if (var68) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var44);
                }
                obtain2.mixingFrom = var44;
                obtain2.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation2 = var44.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var219 = 0;
                while (var219 < objects3.length) {
                    dyn = objects3[var219];
                    var222 = cast(dyn, Int);
                    dyn2 = objects3[var219 + 1];
                    var226 = dyn2;
                    if (true) {
                        switch (var222) {
                            case 0:
                                if (var226.listener != null) {
                                    var226.listener.start(var226);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].start(var226);
                                    var230++;
                                }
                            case 1:
                                if (var226.listener != null) {
                                    var226.listener.interrupt(var226);
                                }
                                var238 = 0;
                                while (var238 < listeners2.length) {
                                    listeners2[var238].interrupt(var226);
                                    var238++;
                                }
                            case 2:
                                if (var226.listener != null) {
                                    var226.listener.end(var226);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].end(var226);
                                    var247++;
                                }
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].dispose(var226);
                                    var255++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 3:
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var265 = 0;
                                while (var265 < listeners2.length) {
                                    listeners2[var265].dispose(var226);
                                    var265++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 4:
                                if (var226.listener != null) {
                                    var226.listener.complete(var226);
                                }
                                var276 = 0;
                                while (var276 < listeners2.length) {
                                    listeners2[var276].complete(var226);
                                    var276++;
                                }
                            case 5:
                                var283 = var219;
                                var219++;
                                dyn3 = objects3[var283 + 2];
                                var53 = dyn3;
                                if (var226.listener != null) {
                                    var226.listener.event(var226, var53);
                                }
                                var289 = 0;
                                while (var289 < listeners2.length) {
                                    listeners2[var289].event(var226, var53);
                                    var289++;
                                }
                        }
                    }
                    var219 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.lockAiAfter);
        };
                return;
            }
        }
        tool.log.LogUtils.logWarning("Hero Spr null or hero dead in dooku beast grab last anim end", cast { fileName: "src/en/mob/boss/DookuBeast.hx", lineNumber: 1757, className: "en.mob.boss.DookuBeast", methodName: "initSkills" });
        };
                } else {
                    var999 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
                    if (var999.dooku.cd == null || !var999.dooku.cd.fastCheck.exists(1629487104)) {
                        var1008 = var999.anim.state;
                        var1012 = var1008.data.skeletonData.findAnimation("atkGrabMissed");
                        if (var1012 == null) {
                            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabMissed");
                        }
                        if (var1012 == null) {
                            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                        }
                        var1019 = true;
                        if (var1008.tracks.length > 0) {
                            var1026 = var1008.tracks[0];
                        } else {
                            var1029 = var1008.tracks;
                            var1031 = var1029.length;
                            if (var1031 > 1) {
                                var1029.splice(1, 1 - var1031);
                            } else {
                                if (var1031 < 1) {
                                    var1029[1 - 1] = null;
                                }
                            }
                            var1026 = null;
                        }
                        if (var1026 != null) {
                            if (var1026.nextTrackLast == -1.0) {
                                var1008.tracks[0] = var1026.mixingFrom;
                                var1047 = var1008.queue;
                                var1047.objects.push(1);
                                var1047.objects.push(var1026);
                                var1054 = var1008.queue;
                                var1054.objects.push(2);
                                var1054.objects.push(var1026);
                                var1054.AnimationState_this.animationsChanged = true;
                                var1063 = var1026.next;
                                while (var1063 != null) {
                                    var1064 = var1008.queue;
                                    var1065 = var1064.objects;
                                    var1067 = 3;
                                    var1065.push(var1067);
                                    var1069 = var1064.objects;
                                    var1069.push(var1063);
                                    var1063 = var1063.next;
                                }
                                var1026.next = null;
                                var1026 = var1026.mixingFrom;
                                var1019 = false;
                            } else {
                                var1075 = var1026.next;
                                while (var1075 != null) {
                                    var1076 = var1008.queue;
                                    var1077 = var1076.objects;
                                    var1079 = 3;
                                    var1077.push(var1079);
                                    var1081 = var1076.objects;
                                    var1081.push(var1075);
                                    var1075 = var1075.next;
                                }
                                var1026.next = null;
                            }
                        }
                        var1087 = var1008.trackEntryPool.obtain();
                        var1087.trackIndex = 0;
                        var1087.animation = var1012;
                        var1087.loop = false;
                        var1087.eventThreshold = 0.0;
                        var1087.attachmentThreshold = 0.0;
                        var1087.drawOrderThreshold = 0.0;
                        var1087.animationStart = 0.0;
                        var1087.animationEnd = var1012.getDuration();
                        var1087.animationLast = -1.0;
                        var1087.nextAnimationLast = -1.0;
                        var1087.delay = 0.0;
                        var1087.trackTime = 0.0;
                        var1087.trackLast = -1.0;
                        var1087.nextTrackLast = -1.0;
                        var1087.trackEnd = 999999999.0;
                        var1087.timeScale = 1.0;
                        var1087.alpha = 1.0;
                        var1087.interruptAlpha = 1.0;
                        var1087.mixTime = 0.0;
                        if (var1026 == null) {
                            var1107 = 0.0;
                        } else {
                            var1108 = var1008.data;
                            var1109 = var1026.animation;
                            if (var1109 == null) {
                                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                            }
                            if (var1012 == null) {
                                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                            }
                            var1108.tempAnimationStateDataKey.a1 = var1109;
                            var1108.tempAnimationStateDataKey.a2 = var1012;
                            var1116 = var1108.tempAnimationStateDataKey;
                            var1117 = var1108.defaultMix;
                            var1121 = var1108.animationToMixTime.get(var1116.getHashCode());
                            var1122 = var1117;
                            if (var1121 != null) {
                                var1124 = var1121.length;
                                for (var1125 in 0...var1124) {
                                    var1127 = var1121[var1125];
                                    var1130 = var1127.key;
                                    var1131 = var1130;
                                    if (var1131.equals(var1116)) {
                                        var1133 = var1127.value;
                                        var1134 = cast(var1133, Float);
                                        var1122 = var1134;
                                        break;
                                    }
                                }
                            }
                            var1107 = var1122;
                        }
                        var1087.mixDuration = var1107;
                        if (var1008.tracks.length > 0) {
                            var1141 = var1008.tracks[0];
                        } else {
                            var1144 = var1008.tracks;
                            var1146 = var1144.length;
                            if (var1146 > 1) {
                                var1144.splice(1, 1 - var1146);
                            } else {
                                if (var1146 < 1) {
                                    var1144[1 - 1] = null;
                                }
                            }
                            var1141 = null;
                        }
                        var1008.tracks[0] = var1087;
                        if (var1141 != null) {
                            if (var1019) {
                                var1159 = var1008.queue;
                                var1159.objects.push(1);
                                var1159.objects.push(var1141);
                            }
                            var1087.mixingFrom = var1141;
                            var1087.mixTime = 0.0;
                            if (var1141.mixingFrom != null && var1141.mixDuration > 0.0) {
                                var1087.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var1141.mixTime / var1141.mixDuration)));
                            }
                            var1181 = var1141.timelinesRotation;
                            (cast var1181.splice(0, var1181.length) : Array<Float>);
                        }
                        var1186 = var1008.queue;
                        var1186.objects.push(0);
                        var1186.objects.push(var1087);
                        var1186.AnimationState_this.animationsChanged = true;
                        var1195 = var1008.queue;
                        if (!var1195.drainDisabled) {
                            var1195.drainDisabled = true;
                            var1198 = var1195.objects;
                            var1200 = var1195.AnimationState_this.listeners;
                            var1201 = 0;
                            while (var1201 < var1198.length) {
                                var1203 = var1198[var1201];
                                var1204 = cast(var1203, Int);
                                var1207 = var1198[var1201 + 1];
                                var1208 = var1207;
                                if (true) {
                                    switch (var1204) {
                                        case 0:
                                            if (var1208.listener != null) {
                                                var1208.listener.start(var1208);
                                            }
                                            var1213 = 0;
                                            while (var1213 < var1200.length) {
                                                var1216 = var1200[var1213];
                                                var1216.start(var1208);
                                                var1213++;
                                            }
                                        case 1:
                                            if (var1208.listener != null) {
                                                var1208.listener.interrupt(var1208);
                                            }
                                            var1222 = 0;
                                            while (var1222 < var1200.length) {
                                                var1225 = var1200[var1222];
                                                var1225.interrupt(var1208);
                                                var1222++;
                                            }
                                        case 2:
                                            if (var1208.listener != null) {
                                                var1208.listener.end(var1208);
                                            }
                                            var1231 = 0;
                                            while (var1231 < var1200.length) {
                                                var1234 = var1200[var1231];
                                                var1234.end(var1208);
                                                var1231++;
                                            }
                                            if (var1208.listener != null) {
                                                var1208.listener.dispose(var1208);
                                            }
                                            var1239 = 0;
                                            while (var1239 < var1200.length) {
                                                var1241 = var1200[var1239];
                                                var1241.dispose(var1208);
                                                var1239++;
                                            }
                                            var1195.AnimationState_this.trackEntryPool.free(var1208);
                                        case 3:
                                            if (var1208.listener != null) {
                                                var1208.listener.dispose(var1208);
                                            }
                                            var1249 = 0;
                                            while (var1249 < var1200.length) {
                                                var1252 = var1200[var1249];
                                                var1252.dispose(var1208);
                                                var1249++;
                                            }
                                            var1195.AnimationState_this.trackEntryPool.free(var1208);
                                        case 4:
                                            if (var1208.listener != null) {
                                                var1208.listener.complete(var1208);
                                            }
                                            var1260 = 0;
                                            while (var1260 < var1200.length) {
                                                var1263 = var1200[var1260];
                                                var1263.complete(var1208);
                                                var1260++;
                                            }
                                        case 5:
                                            var1267 = var1201;
                                            var1201++;
                                            var1270 = var1198[var1267 + 2];
                                            var1271 = var1270;
                                            if (var1208.listener != null) {
                                                var1208.listener.event(var1208, var1271);
                                            }
                                            var1274 = 0;
                                            while (var1274 < var1200.length) {
                                                var1277 = var1200[var1274];
                                                var1277.event(var1208, var1271);
                                                var1274++;
                                            }
                                    }
                                }
                                var1201 += 2;
                            }
                            var1282 = var1195.objects;
                            var1282.splice(0, var1282.length);
                            var1195.drainDisabled = false;
                        }
                    }
                    (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var23: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var tracks8: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var106: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var137: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var41: Float;
        var length3: Int;
        var animation4: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var219: Int;
        var dyn: Dynamic;
        var var222: Int;
        var dyn2: Dynamic;
        var var226: spine.AnimationState.TrackEntry;
        var var230: Int;
        var var238: Int;
        var var247: Int;
        var var255: Int;
        var var265: Int;
        var var276: Int;
        var var283: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var289: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.visible = true;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var68: Bool = true;
            if (animState.tracks.length > 0) {
                var23 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState.tracks[0] = var23.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var23);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var23);
                    queue3.AnimationState_this.animationsChanged = true;
                    tracks8 = var23.next;
                    while (tracks8 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(tracks8);
                        tracks8 = tracks8.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var68 = false;
                } else {
                    var106 = var23.next;
                    while (var106 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var106);
                        var106 = var106.next;
                    }
                    var23.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var23 == null) {
                var137 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var23.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var41 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var152 in 0...length3) {
                        animation4 = get2[var152];
                        if ((animation4.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var41 = cast(animation4.value, Float);
                            break;
                        }
                    }
                }
                var137 = var41;
            }
            obtain2.mixDuration = var137;
            if (animState.tracks.length > 0) {
                var44 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState.tracks[0] = obtain2;
            if (var44 != null) {
                if (var68) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var44);
                }
                obtain2.mixingFrom = var44;
                obtain2.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation2 = var44.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var219 = 0;
                while (var219 < objects3.length) {
                    dyn = objects3[var219];
                    var222 = cast(dyn, Int);
                    dyn2 = objects3[var219 + 1];
                    var226 = dyn2;
                    if (true) {
                        switch (var222) {
                            case 0:
                                if (var226.listener != null) {
                                    var226.listener.start(var226);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].start(var226);
                                    var230++;
                                }
                            case 1:
                                if (var226.listener != null) {
                                    var226.listener.interrupt(var226);
                                }
                                var238 = 0;
                                while (var238 < listeners2.length) {
                                    listeners2[var238].interrupt(var226);
                                    var238++;
                                }
                            case 2:
                                if (var226.listener != null) {
                                    var226.listener.end(var226);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].end(var226);
                                    var247++;
                                }
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].dispose(var226);
                                    var255++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 3:
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var265 = 0;
                                while (var265 < listeners2.length) {
                                    listeners2[var265].dispose(var226);
                                    var265++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 4:
                                if (var226.listener != null) {
                                    var226.listener.complete(var226);
                                }
                                var276 = 0;
                                while (var276 < listeners2.length) {
                                    listeners2[var276].complete(var226);
                                    var276++;
                                }
                            case 5:
                                var283 = var219;
                                var219++;
                                dyn3 = objects3[var283 + 2];
                                var53 = dyn3;
                                if (var226.listener != null) {
                                    var226.listener.event(var226, var53);
                                }
                                var289 = 0;
                                while (var289 < listeners2.length) {
                                    listeners2[var289].event(var226, var53);
                                    var289++;
                                }
                        }
                    }
                    var219 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.lockAiAfter);
        };
                }
            } else {
                var999 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
                if (var999.dooku.cd == null || !var999.dooku.cd.fastCheck.exists(1629487104)) {
                    var1008 = var999.anim.state;
                    var1012 = var1008.data.skeletonData.findAnimation("atkGrabMissed");
                    if (var1012 == null) {
                        throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabMissed");
                    }
                    if (var1012 == null) {
                        throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                    }
                    var1019 = true;
                    if (var1008.tracks.length > 0) {
                        var1026 = var1008.tracks[0];
                    } else {
                        var1029 = var1008.tracks;
                        var1031 = var1029.length;
                        if (var1031 > 1) {
                            var1029.splice(1, 1 - var1031);
                        } else {
                            if (var1031 < 1) {
                                var1029[1 - 1] = null;
                            }
                        }
                        var1026 = null;
                    }
                    if (var1026 != null) {
                        if (var1026.nextTrackLast == -1.0) {
                            var1008.tracks[0] = var1026.mixingFrom;
                            var1047 = var1008.queue;
                            var1047.objects.push(1);
                            var1047.objects.push(var1026);
                            var1054 = var1008.queue;
                            var1054.objects.push(2);
                            var1054.objects.push(var1026);
                            var1054.AnimationState_this.animationsChanged = true;
                            var1063 = var1026.next;
                            while (var1063 != null) {
                                var1064 = var1008.queue;
                                var1065 = var1064.objects;
                                var1067 = 3;
                                var1065.push(var1067);
                                var1069 = var1064.objects;
                                var1069.push(var1063);
                                var1063 = var1063.next;
                            }
                            var1026.next = null;
                            var1026 = var1026.mixingFrom;
                            var1019 = false;
                        } else {
                            var1075 = var1026.next;
                            while (var1075 != null) {
                                var1076 = var1008.queue;
                                var1077 = var1076.objects;
                                var1079 = 3;
                                var1077.push(var1079);
                                var1081 = var1076.objects;
                                var1081.push(var1075);
                                var1075 = var1075.next;
                            }
                            var1026.next = null;
                        }
                    }
                    var1087 = var1008.trackEntryPool.obtain();
                    var1087.trackIndex = 0;
                    var1087.animation = var1012;
                    var1087.loop = false;
                    var1087.eventThreshold = 0.0;
                    var1087.attachmentThreshold = 0.0;
                    var1087.drawOrderThreshold = 0.0;
                    var1087.animationStart = 0.0;
                    var1087.animationEnd = var1012.getDuration();
                    var1087.animationLast = -1.0;
                    var1087.nextAnimationLast = -1.0;
                    var1087.delay = 0.0;
                    var1087.trackTime = 0.0;
                    var1087.trackLast = -1.0;
                    var1087.nextTrackLast = -1.0;
                    var1087.trackEnd = 999999999.0;
                    var1087.timeScale = 1.0;
                    var1087.alpha = 1.0;
                    var1087.interruptAlpha = 1.0;
                    var1087.mixTime = 0.0;
                    if (var1026 == null) {
                        var1107 = 0.0;
                    } else {
                        var1108 = var1008.data;
                        var1109 = var1026.animation;
                        if (var1109 == null) {
                            throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                        }
                        if (var1012 == null) {
                            throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                        }
                        var1108.tempAnimationStateDataKey.a1 = var1109;
                        var1108.tempAnimationStateDataKey.a2 = var1012;
                        var1116 = var1108.tempAnimationStateDataKey;
                        var1117 = var1108.defaultMix;
                        var1121 = var1108.animationToMixTime.get(var1116.getHashCode());
                        var1122 = var1117;
                        if (var1121 != null) {
                            var1124 = var1121.length;
                            for (var1125 in 0...var1124) {
                                var1127 = var1121[var1125];
                                var1130 = var1127.key;
                                var1131 = var1130;
                                if (var1131.equals(var1116)) {
                                    var1133 = var1127.value;
                                    var1134 = cast(var1133, Float);
                                    var1122 = var1134;
                                    break;
                                }
                            }
                        }
                        var1107 = var1122;
                    }
                    var1087.mixDuration = var1107;
                    if (var1008.tracks.length > 0) {
                        var1141 = var1008.tracks[0];
                    } else {
                        var1144 = var1008.tracks;
                        var1146 = var1144.length;
                        if (var1146 > 1) {
                            var1144.splice(1, 1 - var1146);
                        } else {
                            if (var1146 < 1) {
                                var1144[1 - 1] = null;
                            }
                        }
                        var1141 = null;
                    }
                    var1008.tracks[0] = var1087;
                    if (var1141 != null) {
                        if (var1019) {
                            var1159 = var1008.queue;
                            var1159.objects.push(1);
                            var1159.objects.push(var1141);
                        }
                        var1087.mixingFrom = var1141;
                        var1087.mixTime = 0.0;
                        if (var1141.mixingFrom != null && var1141.mixDuration > 0.0) {
                            var1087.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var1141.mixTime / var1141.mixDuration)));
                        }
                        var1181 = var1141.timelinesRotation;
                        (cast var1181.splice(0, var1181.length) : Array<Float>);
                    }
                    var1186 = var1008.queue;
                    var1186.objects.push(0);
                    var1186.objects.push(var1087);
                    var1186.AnimationState_this.animationsChanged = true;
                    var1195 = var1008.queue;
                    if (!var1195.drainDisabled) {
                        var1195.drainDisabled = true;
                        var1198 = var1195.objects;
                        var1200 = var1195.AnimationState_this.listeners;
                        var1201 = 0;
                        while (var1201 < var1198.length) {
                            var1203 = var1198[var1201];
                            var1204 = cast(var1203, Int);
                            var1207 = var1198[var1201 + 1];
                            var1208 = var1207;
                            if (true) {
                                switch (var1204) {
                                    case 0:
                                        if (var1208.listener != null) {
                                            var1208.listener.start(var1208);
                                        }
                                        var1213 = 0;
                                        while (var1213 < var1200.length) {
                                            var1216 = var1200[var1213];
                                            var1216.start(var1208);
                                            var1213++;
                                        }
                                    case 1:
                                        if (var1208.listener != null) {
                                            var1208.listener.interrupt(var1208);
                                        }
                                        var1222 = 0;
                                        while (var1222 < var1200.length) {
                                            var1225 = var1200[var1222];
                                            var1225.interrupt(var1208);
                                            var1222++;
                                        }
                                    case 2:
                                        if (var1208.listener != null) {
                                            var1208.listener.end(var1208);
                                        }
                                        var1231 = 0;
                                        while (var1231 < var1200.length) {
                                            var1234 = var1200[var1231];
                                            var1234.end(var1208);
                                            var1231++;
                                        }
                                        if (var1208.listener != null) {
                                            var1208.listener.dispose(var1208);
                                        }
                                        var1239 = 0;
                                        while (var1239 < var1200.length) {
                                            var1241 = var1200[var1239];
                                            var1241.dispose(var1208);
                                            var1239++;
                                        }
                                        var1195.AnimationState_this.trackEntryPool.free(var1208);
                                    case 3:
                                        if (var1208.listener != null) {
                                            var1208.listener.dispose(var1208);
                                        }
                                        var1249 = 0;
                                        while (var1249 < var1200.length) {
                                            var1252 = var1200[var1249];
                                            var1252.dispose(var1208);
                                            var1249++;
                                        }
                                        var1195.AnimationState_this.trackEntryPool.free(var1208);
                                    case 4:
                                        if (var1208.listener != null) {
                                            var1208.listener.complete(var1208);
                                        }
                                        var1260 = 0;
                                        while (var1260 < var1200.length) {
                                            var1263 = var1200[var1260];
                                            var1263.complete(var1208);
                                            var1260++;
                                        }
                                    case 5:
                                        var1267 = var1201;
                                        var1201++;
                                        var1270 = var1198[var1267 + 2];
                                        var1271 = var1270;
                                        if (var1208.listener != null) {
                                            var1208.listener.event(var1208, var1271);
                                        }
                                        var1274 = 0;
                                        while (var1274 < var1200.length) {
                                            var1277 = var1200[var1274];
                                            var1277.event(var1208, var1271);
                                            var1274++;
                                        }
                                }
                            }
                            var1201 += 2;
                        }
                        var1282 = var1195.objects;
                        var1282.splice(0, var1282.length);
                        var1195.drainDisabled = false;
                    }
                }
                (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var23: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var tracks8: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var106: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var137: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var41: Float;
        var length3: Int;
        var animation4: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var219: Int;
        var dyn: Dynamic;
        var var222: Int;
        var dyn2: Dynamic;
        var var226: spine.AnimationState.TrackEntry;
        var var230: Int;
        var var238: Int;
        var var247: Int;
        var var255: Int;
        var var265: Int;
        var var276: Int;
        var var283: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var289: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.visible = true;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var68: Bool = true;
            if (animState.tracks.length > 0) {
                var23 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState.tracks[0] = var23.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var23);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var23);
                    queue3.AnimationState_this.animationsChanged = true;
                    tracks8 = var23.next;
                    while (tracks8 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(tracks8);
                        tracks8 = tracks8.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var68 = false;
                } else {
                    var106 = var23.next;
                    while (var106 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var106);
                        var106 = var106.next;
                    }
                    var23.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var23 == null) {
                var137 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var23.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var41 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var152 in 0...length3) {
                        animation4 = get2[var152];
                        if ((animation4.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var41 = cast(animation4.value, Float);
                            break;
                        }
                    }
                }
                var137 = var41;
            }
            obtain2.mixDuration = var137;
            if (animState.tracks.length > 0) {
                var44 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState.tracks[0] = obtain2;
            if (var44 != null) {
                if (var68) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var44);
                }
                obtain2.mixingFrom = var44;
                obtain2.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation2 = var44.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var219 = 0;
                while (var219 < objects3.length) {
                    dyn = objects3[var219];
                    var222 = cast(dyn, Int);
                    dyn2 = objects3[var219 + 1];
                    var226 = dyn2;
                    if (true) {
                        switch (var222) {
                            case 0:
                                if (var226.listener != null) {
                                    var226.listener.start(var226);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].start(var226);
                                    var230++;
                                }
                            case 1:
                                if (var226.listener != null) {
                                    var226.listener.interrupt(var226);
                                }
                                var238 = 0;
                                while (var238 < listeners2.length) {
                                    listeners2[var238].interrupt(var226);
                                    var238++;
                                }
                            case 2:
                                if (var226.listener != null) {
                                    var226.listener.end(var226);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].end(var226);
                                    var247++;
                                }
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].dispose(var226);
                                    var255++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 3:
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var265 = 0;
                                while (var265 < listeners2.length) {
                                    listeners2[var265].dispose(var226);
                                    var265++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 4:
                                if (var226.listener != null) {
                                    var226.listener.complete(var226);
                                }
                                var276 = 0;
                                while (var276 < listeners2.length) {
                                    listeners2[var276].complete(var226);
                                    var276++;
                                }
                            case 5:
                                var283 = var219;
                                var219++;
                                dyn3 = objects3[var283 + 2];
                                var53 = dyn3;
                                if (var226.listener != null) {
                                    var226.listener.event(var226, var53);
                                }
                                var289 = 0;
                                while (var289 < listeners2.length) {
                                    listeners2[var289].event(var226, var53);
                                    var289++;
                                }
                        }
                    }
                    var219 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.lockAiAfter);
        };
            }
        } else {
            var999 = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
            if (var999.dooku.cd == null || !var999.dooku.cd.fastCheck.exists(1629487104)) {
                var1008 = var999.anim.state;
                var1012 = var1008.data.skeletonData.findAnimation("atkGrabMissed");
                if (var1012 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atkGrabMissed");
                }
                if (var1012 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var1019 = true;
                if (var1008.tracks.length > 0) {
                    var1026 = var1008.tracks[0];
                } else {
                    var1029 = var1008.tracks;
                    var1031 = var1029.length;
                    if (var1031 > 1) {
                        var1029.splice(1, 1 - var1031);
                    } else {
                        if (var1031 < 1) {
                            var1029[1 - 1] = null;
                        }
                    }
                    var1026 = null;
                }
                if (var1026 != null) {
                    if (var1026.nextTrackLast == -1.0) {
                        var1008.tracks[0] = var1026.mixingFrom;
                        var1047 = var1008.queue;
                        var1047.objects.push(1);
                        var1047.objects.push(var1026);
                        var1054 = var1008.queue;
                        var1054.objects.push(2);
                        var1054.objects.push(var1026);
                        var1054.AnimationState_this.animationsChanged = true;
                        var1063 = var1026.next;
                        while (var1063 != null) {
                            var1064 = var1008.queue;
                            var1065 = var1064.objects;
                            var1067 = 3;
                            var1065.push(var1067);
                            var1069 = var1064.objects;
                            var1069.push(var1063);
                            var1063 = var1063.next;
                        }
                        var1026.next = null;
                        var1026 = var1026.mixingFrom;
                        var1019 = false;
                    } else {
                        var1075 = var1026.next;
                        while (var1075 != null) {
                            var1076 = var1008.queue;
                            var1077 = var1076.objects;
                            var1079 = 3;
                            var1077.push(var1079);
                            var1081 = var1076.objects;
                            var1081.push(var1075);
                            var1075 = var1075.next;
                        }
                        var1026.next = null;
                    }
                }
                var1087 = var1008.trackEntryPool.obtain();
                var1087.trackIndex = 0;
                var1087.animation = var1012;
                var1087.loop = false;
                var1087.eventThreshold = 0.0;
                var1087.attachmentThreshold = 0.0;
                var1087.drawOrderThreshold = 0.0;
                var1087.animationStart = 0.0;
                var1087.animationEnd = var1012.getDuration();
                var1087.animationLast = -1.0;
                var1087.nextAnimationLast = -1.0;
                var1087.delay = 0.0;
                var1087.trackTime = 0.0;
                var1087.trackLast = -1.0;
                var1087.nextTrackLast = -1.0;
                var1087.trackEnd = 999999999.0;
                var1087.timeScale = 1.0;
                var1087.alpha = 1.0;
                var1087.interruptAlpha = 1.0;
                var1087.mixTime = 0.0;
                if (var1026 == null) {
                    var1107 = 0.0;
                } else {
                    var1108 = var1008.data;
                    var1109 = var1026.animation;
                    if (var1109 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (var1012 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    var1108.tempAnimationStateDataKey.a1 = var1109;
                    var1108.tempAnimationStateDataKey.a2 = var1012;
                    var1116 = var1108.tempAnimationStateDataKey;
                    var1117 = var1108.defaultMix;
                    var1121 = var1108.animationToMixTime.get(var1116.getHashCode());
                    var1122 = var1117;
                    if (var1121 != null) {
                        var1124 = var1121.length;
                        for (var1125 in 0...var1124) {
                            var1127 = var1121[var1125];
                            var1130 = var1127.key;
                            var1131 = var1130;
                            if (var1131.equals(var1116)) {
                                var1133 = var1127.value;
                                var1134 = cast(var1133, Float);
                                var1122 = var1134;
                                break;
                            }
                        }
                    }
                    var1107 = var1122;
                }
                var1087.mixDuration = var1107;
                if (var1008.tracks.length > 0) {
                    var1141 = var1008.tracks[0];
                } else {
                    var1144 = var1008.tracks;
                    var1146 = var1144.length;
                    if (var1146 > 1) {
                        var1144.splice(1, 1 - var1146);
                    } else {
                        if (var1146 < 1) {
                            var1144[1 - 1] = null;
                        }
                    }
                    var1141 = null;
                }
                var1008.tracks[0] = var1087;
                if (var1141 != null) {
                    if (var1019) {
                        var1159 = var1008.queue;
                        var1159.objects.push(1);
                        var1159.objects.push(var1141);
                    }
                    var1087.mixingFrom = var1141;
                    var1087.mixTime = 0.0;
                    if (var1141.mixingFrom != null && var1141.mixDuration > 0.0) {
                        var1087.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var1141.mixTime / var1141.mixDuration)));
                    }
                    var1181 = var1141.timelinesRotation;
                    (cast var1181.splice(0, var1181.length) : Array<Float>);
                }
                var1186 = var1008.queue;
                var1186.objects.push(0);
                var1186.objects.push(var1087);
                var1186.AnimationState_this.animationsChanged = true;
                var1195 = var1008.queue;
                if (!var1195.drainDisabled) {
                    var1195.drainDisabled = true;
                    var1198 = var1195.objects;
                    var1200 = var1195.AnimationState_this.listeners;
                    var1201 = 0;
                    while (var1201 < var1198.length) {
                        var1203 = var1198[var1201];
                        var1204 = cast(var1203, Int);
                        var1207 = var1198[var1201 + 1];
                        var1208 = var1207;
                        if (true) {
                            switch (var1204) {
                                case 0:
                                    if (var1208.listener != null) {
                                        var1208.listener.start(var1208);
                                    }
                                    var1213 = 0;
                                    while (var1213 < var1200.length) {
                                        var1216 = var1200[var1213];
                                        var1216.start(var1208);
                                        var1213++;
                                    }
                                case 1:
                                    if (var1208.listener != null) {
                                        var1208.listener.interrupt(var1208);
                                    }
                                    var1222 = 0;
                                    while (var1222 < var1200.length) {
                                        var1225 = var1200[var1222];
                                        var1225.interrupt(var1208);
                                        var1222++;
                                    }
                                case 2:
                                    if (var1208.listener != null) {
                                        var1208.listener.end(var1208);
                                    }
                                    var1231 = 0;
                                    while (var1231 < var1200.length) {
                                        var1234 = var1200[var1231];
                                        var1234.end(var1208);
                                        var1231++;
                                    }
                                    if (var1208.listener != null) {
                                        var1208.listener.dispose(var1208);
                                    }
                                    var1239 = 0;
                                    while (var1239 < var1200.length) {
                                        var1241 = var1200[var1239];
                                        var1241.dispose(var1208);
                                        var1239++;
                                    }
                                    var1244 = var1195.AnimationState_this;
                                    var1195.AnimationState_this.trackEntryPool.free(var1208);
                                case 3:
                                    if (var1208.listener != null) {
                                        var1208.listener.dispose(var1208);
                                    }
                                    var1249 = 0;
                                    while (var1249 < var1200.length) {
                                        var1252 = var1200[var1249];
                                        var1252.dispose(var1208);
                                        var1249++;
                                    }
                                    var1255 = var1195.AnimationState_this;
                                    var1195.AnimationState_this.trackEntryPool.free(var1208);
                                case 4:
                                    if (var1208.listener != null) {
                                        var1208.listener.complete(var1208);
                                    }
                                    var1260 = 0;
                                    while (var1260 < var1200.length) {
                                        var1263 = var1200[var1260];
                                        var1263.complete(var1208);
                                        var1260++;
                                    }
                                case 5:
                                    var1267 = var1201;
                                    var1201++;
                                    var1270 = var1198[var1267 + 2];
                                    var1271 = var1270;
                                    if (var1208.listener != null) {
                                        var1208.listener.event(var1208, var1271);
                                    }
                                    var1274 = 0;
                                    while (var1274 < var1200.length) {
                                        var1277 = var1200[var1274];
                                        var1277.event(var1208, var1271);
                                        var1274++;
                                    }
                            }
                        }
                        var1201 += 2;
                    }
                    var1282 = var1195.objects;
                    var1282.splice(0, var1282.length);
                    var1195.drainDisabled = false;
                }
            }
            (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = function() {
        var var23: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var tracks8: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var106: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var137: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var41: Float;
        var length3: Int;
        var animation4: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var219: Int;
        var dyn: Dynamic;
        var var222: Int;
        var dyn2: Dynamic;
        var var226: spine.AnimationState.TrackEntry;
        var var230: Int;
        var var238: Int;
        var var247: Int;
        var var255: Int;
        var var265: Int;
        var var276: Int;
        var var283: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var289: Int;
        var objects2: Array<Dynamic>;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).onLastAnimEnd = null;
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).head.visible = true;
        var sprite2: en.mob.boss.DookuBeastSpr = (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = sprite2.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var68: Bool = true;
            if (animState.tracks.length > 0) {
                var23 = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var23 = null;
            }
            if (var23 != null) {
                if (var23.nextTrackLast == -1.0) {
                    animState.tracks[0] = var23.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var23);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var23);
                    queue3.AnimationState_this.animationsChanged = true;
                    tracks8 = var23.next;
                    while (tracks8 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(tracks8);
                        tracks8 = tracks8.next;
                    }
                    var23.next = null;
                    var23 = var23.mixingFrom;
                    var68 = false;
                } else {
                    var106 = var23.next;
                    while (var106 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var106);
                        var106 = var106.next;
                    }
                    var23.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var23 == null) {
                var137 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var23.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var41 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var152 in 0...length3) {
                        animation4 = get2[var152];
                        if ((animation4.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var41 = cast(animation4.value, Float);
                            break;
                        }
                    }
                }
                var137 = var41;
            }
            obtain2.mixDuration = var137;
            if (animState.tracks.length > 0) {
                var44 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var44 = null;
            }
            animState.tracks[0] = obtain2;
            if (var44 != null) {
                if (var68) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var44);
                }
                obtain2.mixingFrom = var44;
                obtain2.mixTime = 0.0;
                if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                }
                timelinesRotation2 = var44.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var219 = 0;
                while (var219 < objects3.length) {
                    dyn = objects3[var219];
                    var222 = cast(dyn, Int);
                    dyn2 = objects3[var219 + 1];
                    var226 = dyn2;
                    if (true) {
                        switch (var222) {
                            case 0:
                                if (var226.listener != null) {
                                    var226.listener.start(var226);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].start(var226);
                                    var230++;
                                }
                            case 1:
                                if (var226.listener != null) {
                                    var226.listener.interrupt(var226);
                                }
                                var238 = 0;
                                while (var238 < listeners2.length) {
                                    listeners2[var238].interrupt(var226);
                                    var238++;
                                }
                            case 2:
                                if (var226.listener != null) {
                                    var226.listener.end(var226);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].end(var226);
                                    var247++;
                                }
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].dispose(var226);
                                    var255++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 3:
                                if (var226.listener != null) {
                                    var226.listener.dispose(var226);
                                }
                                var265 = 0;
                                while (var265 < listeners2.length) {
                                    listeners2[var265].dispose(var226);
                                    var265++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var226);
                            case 4:
                                if (var226.listener != null) {
                                    var226.listener.complete(var226);
                                }
                                var276 = 0;
                                while (var276 < listeners2.length) {
                                    listeners2[var276].complete(var226);
                                    var276++;
                                }
                            case 5:
                                var283 = var219;
                                var219++;
                                dyn3 = objects3[var283 + 2];
                                var53 = dyn3;
                                if (var226.listener != null) {
                                    var226.listener.event(var226, var53);
                                }
                                var289 = 0;
                                while (var289 < listeners2.length) {
                                    listeners2[var289].event(var226, var53);
                                    var289++;
                                }
                        }
                    }
                    var219 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14692.Ctx(__param, _): __param; }).grabInf.lockAiAfter);
        };
        }
    };
            return;
        }
        (switch (arg0) { case __ClosureCtx_14692.Ctx(_, __param): __param; }).interrupt();
    }
}
