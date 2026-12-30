// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.MerchantType;
import libs.Delayer;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_14056 {
    Ctx(arg0: en.mob.ShopMimic, arg1: Array<Dynamic>);
}

enum __ClosureCtx_14062 {
    Ctx(arg0: en.mob.ShopMimic, arg1: Array<Int>);
}

class ShopMimic extends en.Mob {
    public static var __eclids: Array<Int> = [8914, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.ShopMimic);

    public var merchantType: MerchantType;
    public var hasShot: Bool;
    public var bonusAtkType: en.mob.BonusAttackType;
    public var itemToEat: en.inter.ItemDrop;
    public var rseed: Rand;
    public var MAX_BOUNCES_BEFORE_ATTACK: Int;
    public var melee: tool.skill.OldMobSkill;
    public var meleeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var meleeArea: tool.Area;
    public var midRange: tool.skill.OldMobSkill;
    public var midRangeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var midRangeArea: tool.Area;
    public var ranged: tool.skill.OldMobSkill;
    public var rangedInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var rangedArea: tool.Area;
    public var hook: OldSkill;
    public var hookInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var hookObj: tool.HookChainTimeKeeper;
    public var fxHook: HSprite;
    public var bAtkMelee: tool.skill.OldMobSkill;
    public var bAtkMeleeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var bAtkMeleeArea: tool.Area;
    public var bAtkRanged: tool.skill.OldMobSkill;
    public var bAtkRangedInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var bAtkShield: OldSkill;
    public var bAtkShieldInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var bAtkPower: tool.skill.OldMobSkill;
    public var bAtkPowerInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var bAtkPowerArea: tool.Area;
    public var bAtkPowerAffects: Array<Int>;
    public var bAtkFood: tool.skill.OldMobSkill;
    public var bAtkFoodInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var jumpAway: OldSkill;
    public var jumpAwayInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var walkBounceInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var landCount: Int;
    public var meleeDeck: Array<OldSkill>;
    public var meleeDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var meleeDeckDh: tool.DecisionHelper<Dynamic>;
    public var midRangeDeck: Array<OldSkill>;
    public var midRangeDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var midRangeDeckDh: tool.DecisionHelper<Dynamic>;
    public var rangedDeck: Array<OldSkill>;
    public var rangedDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var rangedDeckDh: tool.DecisionHelper<Dynamic>;
    public var afterHookDeck: Array<OldSkill>;
    public var afterHookDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterHookDeckDh: tool.DecisionHelper<Dynamic>;
    public var afterParryDeck: Array<OldSkill>;
    public var afterParryDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterParryDeckDh: tool.DecisionHelper<Dynamic>;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, merchantType: MerchantType, bonusAttack: en.mob.BonusAttackType, itemToEat: en.inter.ItemDrop) {
        this.MAX_BOUNCES_BEFORE_ATTACK = 4;
        this.hasShot = false;
        super(lvl, x, y, "ShopMimic", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 33.599999999999994;
        this.merchantType = merchantType;
        this.aTarget = this._level.game.hero;
        this.bonusAtkType = bonusAttack;
        this.isAlwaysUpdated = true;
        this.itemToEat = itemToEat;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, merchantType: MerchantType, bonusAttack: en.mob.BonusAttackType, itemToEat: en.inter.ItemDrop): en.mob.ShopMimic {
        var e: en.mob.ShopMimic = new en.mob.ShopMimic(lvl, x, y, dmgTier, lifeTier, merchantType, bonusAttack, itemToEat);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.initAffectResists();
        if (this.itemToEat != null) {
            super.lookAt(this.aTarget);
            super.lockAiS(0.1);
            this.delayer.addF(null, function(): Void { this.midRange.prepare(null); }, 1.0);
            this.delayer.addF(null, this.destroyItem, 3.0);
        }
        this.rseed = new Rand(this._level.map.seed);
    }

    public function initAffectResists(): Void {
        if (this.itemToEat != null) {
            this.setAllAffectResist(1.0);
            this.bumpResistance = 999.0;
            return;
        }
        this.setAllAffectResist(0.0);
        this.bumpResistance = 0.0;
        super.setAffectResist(15, 0.5);
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(8, 0.75);
        super.setAffectResist(89, 0.6);
        super.setAffectResist(90, 0.6);
        super.setAffectResist(88, 0.6);
        super.setAffectResist(63, 99999.0);
    }

    public function setAllAffectResist(v: Float): Void {
        var var2: Int = 0;
        var maxAffects: Int = Entity.maxAffects;
        while (var2 < maxAffects) {
            var i: Int = var2;
            var2++;
            this.affectResists[i] = v;
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MobWalkBounce(this);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxShopMimic: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxShopMimic);
        if (fxShopMimic != null) {
            if (fxShopMimic.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxShopMimic.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/ShopMimic.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ShopMimic0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var skin: String;
        var var54: Int = Type.enumIndex(this.merchantType);
        skin = switch (var54) {
            case 2: "heall";
            case 3: "placeholder";
            default: "default";
        }
        super.setColorMap("ShopMimic", skin, null);
        this.delayer.addF(null, this.initStateAnims, 1.0);
        this.fxHook = null;
    }

    public function initStateAnims(): Void {
    this.spr.get_anim().registerStateAnim("jump", 23, 2.25 * cast(this.walkBounceInf.props.speed, Float), function(): Bool {
        var var4: Float;
        if (this.get_mvBounce() != null && this.get_mvBounce().curJump != null) {
            var mvBounce: tool.mv.MobWalkBounce = this.get_mvBounce();
            if (mvBounce.curJump != null) {
                var4 = mvBounce.curJump.ratio;
            } else {
                var4 = -1.0;
            }
        } else {
            return false;
        }
        return var4 < 0.8;
    }, false, null);
    this.spr.get_anim().registerStateAnim("fall", 22, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (var26.hasColl(arg0Cx, var28)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
    this.spr.get_anim().registerStateAnimWithDuration("loadJump", 21, cast(this.walkBounceInf.props.delay, Float), function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (var26.hasColl(arg0Cx, var28)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        if (var18) {
            return this.cd.fastCheck.exists(1736441856);
        }
        return false;
    }, false, null);
    this.spr.get_anim().registerStateAnim("stun", 20, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 19, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (var26.hasColl(arg0Cx, var28)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
}

    public override function initSkills(): Void {
        var owner = this;    super.initSkills();
        this.meleeInf = super.getOldSkillInfos("cc");
        this.melee = super.createOldMobSkill(this.meleeInf);
        if (this.meleeArea == null) {
            this.meleeArea = new tool.Area(this.meleeInf.radius * 24.0, null);
            this.meleeArea.setRelativePos(this, this.meleeArea.widPx * 0.5, 0.0);
        }
        this.melee.dynOnChargeStart = function() {
            var var19: LibGroup;
            var play2: AnimManager = this.spr.get_anim().play(this.meleeInf.chargeAnim, null, null);
            var meleeInfCharge: Float = this.meleeInf.charge;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib = play2.spr.lib;
                var group2: String = play2.stack[0].group;
                if (group2 == null) {
                    var19 = sprLib.currentGroup;
                } else {
                    var19 = sprLib.groups.get(group2);
                }
                var speed=var19.anim.length * (1.0 / meleeInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
            }
            this.melee.playChargeSfx(null, null);
        };
        this.melee.dynOnAttackAnim = function() {
            var var34: LibGroup;
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.meleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.melee.getCastSpeed());
            var play2: AnimManager = this.spr.get_anim().play(this.meleeInf.execAnim, null, null);
            var meleeInfLockAiAfter: Float = this.meleeInf.lockAiAfter;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib = play2.spr.lib;
                var group2: String = play2.stack[0].group;
                if (group2 == null) {
                    var34 = sprLib.currentGroup;
                } else {
                    var34 = sprLib.groups.get(group2);
                }
                var speed=var34.anim.length * (1.0 / meleeInfLockAiAfter / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
            }
            this.melee.playReleaseSfx(null, null);
        };
        var var505: tool.DecisionHelper.DecisionElement<Dynamic>;
        this.melee.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var var34: Bool;
            if (this._team == null) {
                o = null;
            } else {
                var var30: tool.Team = this._team;
                o = var30.opponentsIterator.reset(var30);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0MeleeArea: tool.Area = this.meleeArea;
                if(o1.life<=0 || o1.destroyed){var34=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0MeleeArea.isCircle) {
                            var var78: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                var78 = arg0MeleeArea.x;
                            } else {
                                var relativeTo2: Entity = arg0MeleeArea.relativeTo;
                                var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var var36: Bool;
                            if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var106 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0MeleeArea.relativeTo;
                                    var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            var var38: Bool;
                            if (var36) {
                                var var137: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var137 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0MeleeArea.relativeTo;
                                        var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0MeleeArea.relativeTo;
                                        var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                var var197: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var197 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0MeleeArea.relativeTo;
                                        var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0MeleeArea.relativeTo;
                                        var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var34 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                        } else {
                            var var259: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                var259 = arg0MeleeArea.x;
                            } else {
                                var relativeTo8: Entity = arg0MeleeArea.relativeTo;
                                var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var var310: Bool;
                            if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx * 0.5) {
                                var var285: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var285 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0MeleeArea.relativeTo;
                                    var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx * 0.5;
                            } else {
                                var310 = false;
                            }
                            var var365: Bool;
                            if (var310) {
                                var var312: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var312 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0MeleeArea.relativeTo;
                                        var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0MeleeArea.relativeTo;
                                        var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.heiPx * 0.5;
                            } else {
                                var365 = false;
                            }
                            if (var365) {
                                var var367: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var367 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0MeleeArea.relativeTo;
                                        var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0MeleeArea.relativeTo;
                                        var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var34 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.heiPx * 0.5;
                            } else {
                                var34 = false;
                            }
                        }
                    } else {
                        if (arg0MeleeArea.isCircle) {
                            var var425: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                var425 = arg0MeleeArea.x;
                            } else {
                                var relativeTo14: Entity = arg0MeleeArea.relativeTo;
                                var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var var441: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                var441 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0MeleeArea.relativeTo;
                                    var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0MeleeArea.relativeTo;
                                    var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var var483: Float = (o1.cx + o1.xr) * 24.0;
                            var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var34 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var521: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                var521 = arg0MeleeArea.x;
                            } else {
                                var relativeTo17: Entity = arg0MeleeArea.relativeTo;
                                var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var var579: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var521 - arg0MeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                                var var551: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var551 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0MeleeArea.relativeTo;
                                    var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                var579 = (o1.cx + o1.xr) * 24.0 < var551 + arg0MeleeArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var579 = false;
                            }
                            var var637: Bool;
                            if (var579) {
                                var var582: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var582 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0MeleeArea.relativeTo;
                                        var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0MeleeArea.relativeTo;
                                        var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - arg0MeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var637 = false;
                            }
                            if (var637) {
                                var var640: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    var640 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0MeleeArea.relativeTo;
                                        var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0MeleeArea.relativeTo;
                                        var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                var34 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + arg0MeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var34 = false;
                            }
                        }
                    }
                }
                if (var34) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, this.meleeInf.power, null, o1);
                }
            }
        };
        this.midRangeInf = super.getOldSkillInfos("midRange");
        this.midRange = super.createOldMobSkill(this.midRangeInf);
        if (this.itemToEat != null) {
            this.midRange.ignoreInterrupt = true;
        }
        if (this.midRangeArea == null) {
            this.midRangeArea = new tool.Area(this.midRangeInf.radius * 24.0, 36.0);
            this.midRangeArea.setRelativePos(this, this.midRangeArea.widPx * 0.5, 12.0);
        }
        this.midRange.dynOnChargeStart = function() {
            var var19: LibGroup;
            var play2: AnimManager = this.spr.get_anim().play(this.midRangeInf.chargeAnim, null, null);
            var midRangeInfCharge: Float = this.midRangeInf.charge;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib = play2.spr.lib;
                var group2: String = play2.stack[0].group;
                if (group2 == null) {
                    var19 = sprLib.currentGroup;
                } else {
                    var19 = sprLib.groups.get(group2);
                }
                var speed=var19.anim.length * (1.0 / midRangeInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
            }
            this.midRange.playChargeSfx(null, null);
        };
        this.midRange.dynOnAttackAnim = function() {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.midRangeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.midRange.getCastSpeed());
            this.spr.get_anim().play(this.midRangeInf.execAnim, null, null);
            this.midRange.playReleaseSfx(null, null);
        };
        this.midRange.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var objectMap4: Float;
            var objectMap: Bool;
            if (this.itemToEat != null) {
                this.eatItem(this.midRangeInf.lockAiAfter / 2.0);
            }
            if (this._team == null) {
                o = null;
            } else {
                var var36: tool.Team = this._team;
                o = var36.opponentsIterator.reset(var36);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0MidRangeArea: tool.Area = this.midRangeArea;
                if(o1.life<=0 || o1.destroyed){objectMap=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0MidRangeArea.isCircle) {
                            var var78: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                var78 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo2: Entity = arg0MidRangeArea.relativeTo;
                                var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var var36: Bool;
                            if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var106 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0MidRangeArea.relativeTo;
                                    var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            var var38: Bool;
                            if (var36) {
                                var var137: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var137 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0MidRangeArea.relativeTo;
                                        var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0MidRangeArea.relativeTo;
                                        var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                var var197: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var197 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0MidRangeArea.relativeTo;
                                        var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0MidRangeArea.relativeTo;
                                        var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                objectMap = false;
                            }
                        } else {
                            var var259: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                var259 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo8: Entity = arg0MidRangeArea.relativeTo;
                                var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var var310: Bool;
                            if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx * 0.5) {
                                var var285: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var285 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0MidRangeArea.relativeTo;
                                    var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx * 0.5;
                            } else {
                                var310 = false;
                            }
                            var var365: Bool;
                            if (var310) {
                                var var312: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var312 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0MidRangeArea.relativeTo;
                                        var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0MidRangeArea.relativeTo;
                                        var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.heiPx * 0.5;
                            } else {
                                var365 = false;
                            }
                            if (var365) {
                                var var367: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var367 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0MidRangeArea.relativeTo;
                                        var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0MidRangeArea.relativeTo;
                                        var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.heiPx * 0.5;
                            } else {
                                objectMap = false;
                            }
                        }
                    } else {
                        if (arg0MidRangeArea.isCircle) {
                            var var425: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                var425 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo14: Entity = arg0MidRangeArea.relativeTo;
                                var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var var441: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                var441 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0MidRangeArea.relativeTo;
                                    var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0MidRangeArea.relativeTo;
                                    var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            var var483: Float = (o1.cx + o1.xr) * 24.0;
                            var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            objectMap = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var521: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                var521 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo17: Entity = arg0MidRangeArea.relativeTo;
                                var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var var579: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var521 - arg0MidRangeArea.widPx * 0.5 - o1.radius * 0.75) {
                                var var551: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var551 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0MidRangeArea.relativeTo;
                                    var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                var579 = (o1.cx + o1.xr) * 24.0 < var551 + arg0MidRangeArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var579 = false;
                            }
                            var var637: Bool;
                            if (var579) {
                                var var582: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var582 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0MidRangeArea.relativeTo;
                                        var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0MidRangeArea.relativeTo;
                                        var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - arg0MidRangeArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var637 = false;
                            }
                            if (var637) {
                                var var640: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    var640 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0MidRangeArea.relativeTo;
                                        var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0MidRangeArea.relativeTo;
                                        var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + arg0MidRangeArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                objectMap = false;
                            }
                        }
                    }
                }
                if (objectMap && tool.atk.AttackUtils.createFromMobAndHit(this, this.midRangeInf.power, null, o1).isSuccess()) {
                    o1.bump(0.0, -cast(this.midRangeInf.props.bump, Float), null);
                    o1.setAffectS(8, cast(this.midRangeInf.props.stunTime, Float));
                }
            }
        };
        this.rangedInf = super.getOldSkillInfos("ranged");
        this.ranged = super.createOldMobSkill(this.rangedInf);
        if (this.rangedArea == null) {
            this.rangedArea = new tool.Area(this.rangedInf.radius * 24.0, 36.0);
            this.rangedArea.setRelativePos(this, this.rangedArea.widPx * 0.5, 12.0);
        }
        this.ranged.dynOnChargeStart = function() {
            this.spr.get_anim().play(this.rangedInf.chargeAnim, null, null).play("loadChainsH", 99999, true);
            this.ranged.playChargeSfx(null, null);
        };
        this.ranged.dynOnAttackAnim = function() {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.rangedInf.fxId, (this.cx + this.xr) * 24.0 + 120 * this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.ranged.getCastSpeed());
            this.spr.get_anim().play(this.rangedInf.execAnim, null, null);
            this.ranged.playReleaseSfx(null, null);
        };
        this.ranged.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var var34: Bool;
            this.lockAiS(this.rangedInf.lockAiAfter);
            if (this._team == null) {
                o = null;
            } else {
                var var30: tool.Team = this._team;
                o = var30.opponentsIterator.reset(var30);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0RangedArea: tool.Area = this.rangedArea;
                if(o1.life<=0 || o1.destroyed){var34=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0RangedArea.isCircle) {
                            var var78: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                var78 = arg0RangedArea.x;
                            } else {
                                var relativeTo2: Entity = arg0RangedArea.relativeTo;
                                var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var var36: Bool;
                            if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var106 = arg0RangedArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0RangedArea.relativeTo;
                                    var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            var var38: Bool;
                            if (var36) {
                                var var137: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var137 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0RangedArea.relativeTo;
                                        var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0RangedArea.relativeTo;
                                        var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                var var197: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var197 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0RangedArea.relativeTo;
                                        var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0RangedArea.relativeTo;
                                        var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var34 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                        } else {
                            var var259: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                var259 = arg0RangedArea.x;
                            } else {
                                var relativeTo8: Entity = arg0RangedArea.relativeTo;
                                var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var var310: Bool;
                            if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx * 0.5) {
                                var var285: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var285 = arg0RangedArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0RangedArea.relativeTo;
                                    var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx * 0.5;
                            } else {
                                var310 = false;
                            }
                            var var365: Bool;
                            if (var310) {
                                var var312: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var312 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0RangedArea.relativeTo;
                                        var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0RangedArea.relativeTo;
                                        var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.heiPx * 0.5;
                            } else {
                                var365 = false;
                            }
                            if (var365) {
                                var var367: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var367 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0RangedArea.relativeTo;
                                        var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0RangedArea.relativeTo;
                                        var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var34 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.heiPx * 0.5;
                            } else {
                                var34 = false;
                            }
                        }
                    } else {
                        if (arg0RangedArea.isCircle) {
                            var var425: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                var425 = arg0RangedArea.x;
                            } else {
                                var relativeTo14: Entity = arg0RangedArea.relativeTo;
                                var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var var441: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                var441 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0RangedArea.relativeTo;
                                    var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0RangedArea.relativeTo;
                                    var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var var483: Float = (o1.cx + o1.xr) * 24.0;
                            var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var34 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var521: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                var521 = arg0RangedArea.x;
                            } else {
                                var relativeTo17: Entity = arg0RangedArea.relativeTo;
                                var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var var579: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var521 - arg0RangedArea.widPx * 0.5 - o1.radius * 0.75) {
                                var var551: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var551 = arg0RangedArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0RangedArea.relativeTo;
                                    var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                var579 = (o1.cx + o1.xr) * 24.0 < var551 + arg0RangedArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var579 = false;
                            }
                            var var637: Bool;
                            if (var579) {
                                var var582: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var582 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0RangedArea.relativeTo;
                                        var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0RangedArea.relativeTo;
                                        var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - arg0RangedArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var637 = false;
                            }
                            if (var637) {
                                var var640: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    var640 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0RangedArea.relativeTo;
                                        var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0RangedArea.relativeTo;
                                        var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                var34 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + arg0RangedArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var34 = false;
                            }
                        }
                    }
                }
                if (var34) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, this.rangedInf.power, null, o1);
                }
            }
        };
        var announced=false;
        this.hookInf = super.getOldSkillInfos("hook");
        var targetGetterFunction: (Void -> Array<Entity>) = function(): Array<Entity> {
            var ret: Array<Entity> = ([] : Array<Entity>);
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                ret.push(h);
            }
            return ret;
        };
        this.hookObj = new tool.HookChainTimeKeeper(this, "shopMimicChain", "hook", cast(this.hookInf.props.distance, Float) * 24.0, targetGetterFunction, null);
        this.hook = super.createOldSkill("hook", null);
        this.hook.setTimers(this.hookInf.charge, this.hookInf.coolDown, null);
        this.hook.hitFrame = this.hookInf.hitFrame;
        this.hook.useSoundsFromMob(this.hookInf);
        this.hook.dynOnChargeStart = () -> {
            this.spr.get_anim().play(this.hookInf.chargeAnim, null, null).play("loadChainsH", 99999, true);
            this.hook.playChargeSfx(null, null);
            this.lookAt(this.nemesisTarget);
            this.fxHook = this._level.fx.playTimeKeeperAttack(this, "fxThrowLoadKingsBlade", 99999, 16773535, 16530435);
            announced=false;
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            return;
        };
        this.hook.dynOnCharging = function(rtLiftedArg0: Float): Void {
            var var6: Bool = announced;
            var var11: Bool;
            if (!var6) {
                var hook2: OldSkill = this.hook;
                var11 = (((hook2.chargeF > 0.0 ? hook2.framesToSec(hook2.chargeF) : 0.0)) : Float) <= 0.32;
            } else {
                var11 = false;
            }
            if (var11) {
                this._level.fx.attackAnnounce(this);
                announced=true;
            }
        };
        this.hook.dynOnAttackAnim = function() {
            var var20: LibGroup;
            var arg0FxHook: HSprite = this.fxHook;
            if (arg0FxHook != null && arg0FxHook.parent != null) {
                arg0FxHook.parent.removeChild(arg0FxHook);
            }
            this.fxHook = null;
            var play2: AnimManager = this.spr.get_anim().play(this.hookInf.execAnim, null, null);
            var hookInfCharge: Float = this.hookInf.charge;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib = play2.spr.lib;
                var group2: String = play2.stack[0].group;
                if (group2 == null) {
                    var20 = sprLib.currentGroup;
                } else {
                    var20 = sprLib.groups.get(group2);
                }
                var speed=var20.anim.length * (1.0 / hookInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
            }
        };
        this.hook.dynOnInterrupt = function(r: Float) {
            if (this.fxHook != null) {
                var arg0FxHook: HSprite = this.fxHook;
                if (arg0FxHook != null && arg0FxHook.parent != null) {
                    arg0FxHook.parent.removeChild(arg0FxHook);
                }
                this.fxHook = null;
            }
        };
        this.hook.dynOnExecute = function(_arg: Float) {
            var var61: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.hookInf.power, this.brutalityTier);
            var arg0NemesisTarget: Entity = this.nemesisTarget;
            var ang: Float = (arg0NemesisTarget == null ? 0.0 : Math.atan2((arg0NemesisTarget.cy + arg0NemesisTarget.yr) * 24.0 - arg0NemesisTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0NemesisTarget.cx + arg0NemesisTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            if (!this.isFacing(this.nemesisTarget)) {
                ang = (this.dir == 1 ? 0.0 : 3.14);
            } else {
                if (ang > 0.0) {
                    var arg0NemesisTarget2: Entity = this.nemesisTarget;
                    if (arg0NemesisTarget2 == null) {
                        var61 = this.dir;
                    } else {
                        var61 = ((arg0NemesisTarget2.cx + arg0NemesisTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    ang = (var61 == 1 ? 0.0 : 3.14);
                } else {
                    if (this.dir == 1 && ang < -0.785) {
                        ang = -0.785;
                    } else {
                        if (this.dir == -1 && ang > -2.355) {
                            ang = -2.355;
                        }
                    }
                }
            }
            this.hookObj.launch(a, ang);
            this.lockAiS(2.0);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_berserk_hookshot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        };
        this.hookObj.onRetractComplete = function(hooked: Bool) {
            this.unlockAi();
            this.lockAiS(this.hookInf.lockAiAfter);
            this.spr.get_anim().stopWithStateAnims();
            if (hooked) {
                this.lookAt(this.aTarget);
                (this.afterHookDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                this.hookObj.hooked.setPosCase(Std.int(this.cx + cast(this.hookInf.props.width, Float) * this.dir), this.cy, null, null);
                this.hookObj.hooked.setAffectS(15, cast(this.hookInf.props.duration, Float));
                this._level.fx.roots(this.hookObj.hooked, 1.5, 8186742, true);
            }
        };
        this.hookObj.onHook = function(e: Entity) {
            e.cancelVelocities();
            e.setAffectS(8, cast(this.hookInf.props.stunTime, Float));
            e.lookAt(this);
        };
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(jumpData);
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.teleJump.listAlikes = function(): Array<Entity> {
            var var1: Array<Entity> = ([] : Array<Entity>);
            for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8914) : Array<en.mob.ShopMimic>)) {
                var1.push(var8);
            }
            return var1;
        };
        this.teleJump.chooseDestination = () -> this.getJumpingSpot();
        this.jumpAwayInf = super.getOldSkillInfos("jumpAway");
        this.jumpAway = super.createOldMobSkill(this.jumpAwayInf);
        this.jumpAway.dynOnChargeStart = function() {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(1738539008, 99999.0 * this.cd.baseFps, false);
            this.teleJump.prepare(null);
            this.delayer.addS(null, () -> this.jumpAway.playReleaseSfx(null, null), this.teleJumpInf.charge);
        };
        this.teleJump.onJumpEndCallback = function() {
            if (this.cd.fastCheck.exists(1738539008)) {
                this.lockAiS(this.jumpAwayInf.lockAiAfter * 2.0);
                this.delayer.addS(null, function():Void { (this.rangedDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null); }, this.jumpAwayInf.lockAiAfter);
                var arg0Cd: tool.Cooldown = this.cd;
                arg0Cd._unsetK(1738539008);
            }
        };
        this.walkBounceInf = super.getOldSkillInfos("walkBounce");
        if (this.bonusAtkType == en.mob.BonusAttackType.Melee || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkMeleeInf = super.getOldSkillInfos("bAtkMelee");
            this.bAtkMelee = super.createOldMobSkill(this.bAtkMeleeInf);
            if (this.bAtkMeleeArea == null) {
                this.bAtkMeleeArea = new tool.Area(this.bAtkMeleeInf.radius * 24.0, null);
            }
            this.bAtkMelee.dynOnChargeStart = function() {
                var var19: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkMeleeInf.chargeAnim, null, null);
                var bAtkMeleeInfCharge: Float = this.bAtkMeleeInf.charge;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var19 = sprLib.currentGroup;
                    } else {
                        var19 = sprLib.groups.get(group2);
                    }
                    var speed=var19.anim.length * (1.0 / bAtkMeleeInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkMelee.playChargeSfx(null, null);
            };
            this.bAtkMelee.dynOnAttackAnim = function() {
                var var34: LibGroup;
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkMeleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.bAtkMelee.getCastSpeed());
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkMeleeInf.execAnim, null, null);
                var bAtkMeleeInfLockAiAfter: Float = this.bAtkMeleeInf.lockAiAfter;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var34 = sprLib.currentGroup;
                    } else {
                        var34 = sprLib.groups.get(group2);
                    }
                    var speed=var34.anim.length * (1.0 / bAtkMeleeInfLockAiAfter / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkMelee.playReleaseSfx(null, null);
            };
            this.bAtkMelee.dynOnExecute = function(r: Float) {
                var o: tool.Team.TeamIterator;
                this.bAtkMeleeArea.setRelativePos(this, 72.0, -24.0);
                if (this._team == null) {
                    o = null;
                } else {
                    var var30: tool.Team = this._team;
                    o = var30.opponentsIterator.reset(var30);
                }
                while (o.hasNext()) {
                    var o1 = o.next();
                    var arg0BAtkMeleeArea: tool.Area = this.bAtkMeleeArea;
                    var var35: Bool;
                    if(o1.life<=0 || o1.destroyed){var35=false;}else{
                        if (o1.useRectHitbox) {
                            if (arg0BAtkMeleeArea.isCircle) {
                                var var78: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    var78 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo2: Entity = arg0BAtkMeleeArea.relativeTo;
                                    var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var var36: Bool;
                                if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var106: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var106 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo3: Entity = arg0BAtkMeleeArea.relativeTo;
                                        var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                var var38: Bool;
                                if (var36) {
                                    var var137: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var137 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo5: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    var var197: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var197 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo7: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var35 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var35 = false;
                                }
                            } else {
                                var var259: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    var259 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo8: Entity = arg0BAtkMeleeArea.relativeTo;
                                    var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var var310: Bool;
                                if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx * 0.5) {
                                    var var285: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var285 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo9: Entity = arg0BAtkMeleeArea.relativeTo;
                                        var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx * 0.5;
                                } else {
                                    var310 = false;
                                }
                                var var365: Bool;
                                if (var310) {
                                    var var312: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var312 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo11: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.heiPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                if (var365) {
                                    var var367: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var367 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo13: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var35 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.heiPx * 0.5;
                                } else {
                                    var35 = false;
                                }
                            }
                        } else {
                            if (arg0BAtkMeleeArea.isCircle) {
                                var var425: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    var425 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo14: Entity = arg0BAtkMeleeArea.relativeTo;
                                    var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var var441: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    var441 = arg0BAtkMeleeArea.y;
                                } else {
                                    if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = arg0BAtkMeleeArea.relativeTo;
                                        var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                    } else {
                                        var relativeTo16: Entity = arg0BAtkMeleeArea.relativeTo;
                                        var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkMeleeArea.y;
                                    }
                                }
                                var var483: Float = (o1.cx + o1.xr) * 24.0;
                                var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                var35 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var521: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    var521 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo17: Entity = arg0BAtkMeleeArea.relativeTo;
                                    var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var var579: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= var521 - arg0BAtkMeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var var551: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var551 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo18: Entity = arg0BAtkMeleeArea.relativeTo;
                                        var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    var579 = (o1.cx + o1.xr) * 24.0 < var551 + arg0BAtkMeleeArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var579 = false;
                                }
                                var var637: Bool;
                                if (var579) {
                                    var var582: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var582 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo20: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - arg0BAtkMeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    var637 = false;
                                }
                                if (var637) {
                                    var var640: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        var640 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo22: Entity = arg0BAtkMeleeArea.relativeTo;
                                            var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    var35 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + arg0BAtkMeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var35 = false;
                                }
                            }
                        }
                    }
                    if (var35) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, this.bAtkMeleeInf.power, null, o1);
                    }
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Ranged || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkRangedInf = super.getOldSkillInfos("bAtkRanged");
            this.bAtkRanged = super.createOldMobSkill(this.bAtkRangedInf);
            var shootDir=0;
            this.bAtkRanged.dynOnChargeStart = () -> {
                var var20: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkRangedInf.chargeAnim, null, null);
                var bAtkRangedInfCharge: Float = this.bAtkRangedInf.charge;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var20 = sprLib.currentGroup;
                    } else {
                        var20 = sprLib.groups.get(group2);
                    }
                    var speed=var20.anim.length * (1.0 / bAtkRangedInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkRanged.playChargeSfx(null, null);
                shootDir=this.dir;
                return;
            };
            this.bAtkRanged.dynOnAttackAnim = function(): Void { this.bAtkRanged.playReleaseSfx(null, null); };
            this.bAtkRanged.dynOnExecute = function(ratio:Float):Void {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.bAtkRangedInf.power, null);
                var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
                var var35: Int = (shootDir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var35) {
                    this.onDirChange(var35);
                }
                this.dir = var35;
                var shootProjectile: ((Int) -> Void) = (step) -> {
                    var var92: LibGroup;
                    var pivot2: SpritePivot;
                    var var121: LibGroup;
                    var var125: LibGroup;
                    var var128: FrameData;
                    var var67: Int = (shootDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var67) {
                        this.onDirChange(var67);
                    }
                    this.dir = var67;
                    var trueAng: Float = ang - cast(this.bAtkRangedInf.props.ang, Float) * 0.017453292519943295 * step * this.dir;
                    var var84: Null<Float> = this.bAtkRangedInf.props.speed;
                    if (var84 == null) {
                        var84 = 1.0;
                    }
                    var b: en.Bullet = new en.Bullet(this, a, trueAng, var84, "smallArrow");
                    b.init();
                    var sprGroup: String = (this.merchantType == MerchantType.Heals ? "shopMimicProjectilesHeal" : "shopMimicProjectiles");
                    var bSpr: HSprite = b.spr;
                    var src:SpriteLib=null;var random=Std.random;        var lib2: SpriteLib = bSpr.lib;var frame=0;
                    if (sprGroup == null || frame < 0 || !lib2.groups.exists(sprGroup) || frame >= (lib2.groups.get(sprGroup) : LibGroup).frames.length) {
                        throw "Unknown group " + sprGroup;
                    }
                    if (sprGroup == null) {
                        var92 = lib2.currentGroup;
                    } else {
                        var92 = lib2.groups.get(sprGroup);
                    }
                    var var97: Int = (random == null ? Std.random : random)(var92.frames.length);
                    bSpr.set(src, sprGroup, var97);
                    var newX: Float = (b.cx + b.xr) * 24.0 + Math.cos(trueAng) * cast(this.bAtkRangedInf.props.distance, Float);
                    var newY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + Math.sin(trueAng) * cast(this.bAtkRangedInf.props.distance, Float);
                    b.setPosPixel(newX, newY);
                    b.maxDist = cast(this.bAtkRangedInf.props.range, Int) * 24.0;
                    b.tail = en.BulletTail.Line(16711680, 1.0, null);
                    b.sprScaleX = b.sprScaleY = 1.0;
                    this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                    this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
                    return;
                };
                var shootWave: (Void -> Void) = () -> {
                    var delayer2: Delayer;
                    var var13: (Void -> Void);
                    var var16: Float;
                    var var23: en.mob.ShopMimic;
                    var bAtkRangedInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var bAtkRangedInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    var triggerDelay3: Null<Float>;
                    if (this.aTarget != null) {
                        this.lookAt(this.aTarget);
                    }
                    var k=0;var count=this.bAtkRangedInf.props.count;while(k<cast(count,Int)){var i=k++;this.delayer.addS(null,()->shootProjectile(i),i*cast(this.bAtkRangedInf.props.triggerDelay,Float));
                    }
                    return;
                };
                var propsCount2: Float = cast(this.bAtkRangedInf.props.count, Int);
                var propsTriggerDelay: Float = cast(this.bAtkRangedInf.props.triggerDelay, Float);
                var delayBetweenWaves: Float = propsCount2 * propsTriggerDelay + cast(this.bAtkRangedInf.props.triggerDelay2, Float);
                var n=0;        var propsPower2: Int = Std.int(cast(this.bAtkRangedInf.props.power2, Float));
                while(n<propsPower2){var i=n++;
                    this.delayer.addS(null, () -> {
                        var var19: LibGroup;
                        var play2: AnimManager = this.spr.get_anim().play(this.bAtkRangedInf.execAnim, null, null);
                        if (!play2.destroyed && play2.stack.length > 0) {
                            var sprLib: SpriteLib = play2.spr.lib;
                            var group2: String = play2.stack[0].group;
                            if (group2 == null) {
                                var19 = sprLib.currentGroup;
                            } else {
                                var19 = sprLib.groups.get(group2);
                            }
                            var animLength: Int = var19.anim.length;
                            var var37: Float = 1.0 / delayBetweenWaves / 30.0;
                            play2.stack[play2.stack.length - 1].speed = animLength * var37;
                        }
                        shootWave();
                        return;
                    }, i * delayBetweenWaves);
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Shield || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkShieldInf = super.getOldSkillInfos("bAtkShield");
            this.bAtkShield = super.createOldSkill("bAtkShield", null);
            this.bAtkShield.useMobSkillInfos(this.bAtkShieldInf, 1.0);
            this.bAtkShield.dynOnChargeStart = function() {
                var var71: Float;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(this.bAtkShieldInf.chargeAnimSpd, Float);
                }
                play2.play("shield", 99999, true);
                this.bAtkShield.playChargeSfx(null, null);
                Boot.ME.slowMo(0.25, 0.75, false, true);
                this._level.fx.shieldParryStart(this, 4480637, null);
                var arg0ATarget: Entity = this.aTarget;
                var var52: Int;
                if (arg0ATarget == null) {
                    var52 = this.dir;
                } else {
                    var52 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var64: Int = (var52 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var64) {
                    this.onDirChange(var64);
                }
                this.dir = var64;
                var arg0BAtkShield: OldSkill = this.bAtkShield;
                if (arg0BAtkShield.chargeF > 0.0) {
                    var71 = arg0BAtkShield.framesToSec(arg0BAtkShield.chargeF);
                } else {
                    var71 = 0.0;
                }
                this.setAffectS(100, var71, this.__uid, null);
            };
            this.bAtkShield.dynOnCharging = function(_arg: Float) {
                var cdInst: tool.Cooldown.CdInst;
                var cdInst: tool.Cooldown.CdInst;
                if (!this.cd._hasSetF(1740636160, 0.03 * this.cd.baseFps, false)) {
                    this._level.fx.frontShield(this, cast(this.bAtkShieldInf.props.width, Float) * 24.0, 11184895);
                }
            };
            this.bAtkShield.dynOnExecute = function(_arg: Float) {
                var var20: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.execAnim, null, null);
                var bAtkShieldInfLockAiAfter: Float = this.bAtkShieldInf.lockAiAfter;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var20 = sprLib.currentGroup;
                    } else {
                        var20 = sprLib.groups.get(group2);
                    }
                    var speed=var20.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.removeAllAffects(100);
                this.lockAiS(this.bAtkShieldInf.lockAiAfter);
            };
            this.bAtkShield.dynOnInterrupt = function(_arg: Float) {
                var var20: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.execAnim, null, null);
                var bAtkShieldInfLockAiAfter: Float = this.bAtkShieldInf.lockAiAfter;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var20 = sprLib.currentGroup;
                    } else {
                        var20 = sprLib.groups.get(group2);
                    }
                    var speed=var20.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.removeAllAffects(100);
                this.bAtkShield.playHitSfx(null, null);
            };
        }
        var var422: tool.DecisionHelper.DecisionElement<Dynamic>;
        if (this.bonusAtkType == en.mob.BonusAttackType.Power || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkPowerInf = super.getOldSkillInfos("bAtkPower");
            this.bAtkPower = super.createOldMobSkill(this.bAtkPowerInf);
            if (this.bAtkPowerArea == null) {
                this.bAtkPowerArea = new tool.Area(this.bAtkPowerInf.radius * 24.0, null);
            }
            this.bAtkPowerAffects = [88, 89, 90, 94];
            this.bAtkPower.dynOnChargeStart = function() {
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, "fxShopmimicLoadPowerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir).setAnimDuration(this.bAtkPowerInf.charge / this.bAtkPower.getCastSpeed());
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkPowerInf.chargeAnim, null, null);
                var bAtkPowerInfCharge: Float = this.bAtkPowerInf.charge;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    var var32: LibGroup;
                    if (group2 == null) {
                        var32 = sprLib.currentGroup;
                    } else {
                        var32 = sprLib.groups.get(group2);
                    }
                    var speed=var32.anim.length * (1.0 / bAtkPowerInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkPower.playChargeSfx(null, null);
            };
            this.bAtkPower.dynOnAttackAnim = function() {
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkPowerInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.bAtkPower.getCastSpeed());
                this.spr.get_anim().play(this.bAtkPowerInf.execAnim, null, null);
                this.bAtkPower.playReleaseSfx(null, null);
            };
            this.bAtkPower.dynOnExecute = function(r: Float) {
                var o: tool.Team.TeamIterator;
                this.bAtkPowerArea.setAbsolutePos((this.cx + this.xr) * 24.0 - 6 * this.dir, (this.cy + this.yr) * 24.0 - 28.0);
                if (this._team == null) {
                    o = null;
                } else {
                    var var51: tool.Team = this._team;
                    o = var51.opponentsIterator.reset(var51);
                }
                while (o.hasNext()) {
                    var o1 = o.next();
                    var arg0BAtkPowerArea: tool.Area = this.bAtkPowerArea;
                    var var58: Bool;
                    if(o1.life<=0 || o1.destroyed){var58=false;}else{
                        if (o1.useRectHitbox) {
                            if (arg0BAtkPowerArea.isCircle) {
                                var var78: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    var78 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo2: Entity = arg0BAtkPowerArea.relativeTo;
                                    var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var var36: Bool;
                                if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var106: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var106 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo3: Entity = arg0BAtkPowerArea.relativeTo;
                                        var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                var var38: Bool;
                                if (var36) {
                                    var var137: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var137 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = arg0BAtkPowerArea.relativeTo;
                                            var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo5: Entity = arg0BAtkPowerArea.relativeTo;
                                            var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    var var197: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var197 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = arg0BAtkPowerArea.relativeTo;
                                            var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo7: Entity = arg0BAtkPowerArea.relativeTo;
                                            var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var58 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var var259: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    var259 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo8: Entity = arg0BAtkPowerArea.relativeTo;
                                    var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var var310: Bool;
                                if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx * 0.5) {
                                    var var285: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var285 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo9: Entity = arg0BAtkPowerArea.relativeTo;
                                        var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx * 0.5;
                                } else {
                                    var310 = false;
                                }
                                var var365: Bool;
                                if (var310) {
                                    var var312: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var312 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = arg0BAtkPowerArea.relativeTo;
                                            var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo11: Entity = arg0BAtkPowerArea.relativeTo;
                                            var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.heiPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                if (var365) {
                                    var var367: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var367 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = arg0BAtkPowerArea.relativeTo;
                                            var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo13: Entity = arg0BAtkPowerArea.relativeTo;
                                            var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var58 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.heiPx * 0.5;
                                } else {
                                    var58 = false;
                                }
                            }
                        } else {
                            if (arg0BAtkPowerArea.isCircle) {
                                var var425: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    var425 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo14: Entity = arg0BAtkPowerArea.relativeTo;
                                    var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var var441: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    var441 = arg0BAtkPowerArea.y;
                                } else {
                                    if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = arg0BAtkPowerArea.relativeTo;
                                        var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                    } else {
                                        var relativeTo16: Entity = arg0BAtkPowerArea.relativeTo;
                                        var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkPowerArea.y;
                                    }
                                }
                                var var483: Float = (o1.cx + o1.xr) * 24.0;
                                var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                var58 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var521: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    var521 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo17: Entity = arg0BAtkPowerArea.relativeTo;
                                    var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var var579: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= var521 - arg0BAtkPowerArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var var551: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var551 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo18: Entity = arg0BAtkPowerArea.relativeTo;
                                        var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    var579 = (o1.cx + o1.xr) * 24.0 < var551 + arg0BAtkPowerArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var579 = false;
                                }
                                var var637: Bool;
                                if (var579) {
                                    var var582: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var582 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = arg0BAtkPowerArea.relativeTo;
                                            var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo20: Entity = arg0BAtkPowerArea.relativeTo;
                                            var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - arg0BAtkPowerArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    var637 = false;
                                }
                                if (var637) {
                                    var var640: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        var640 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = arg0BAtkPowerArea.relativeTo;
                                            var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo22: Entity = arg0BAtkPowerArea.relativeTo;
                                            var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    var58 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + arg0BAtkPowerArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var58 = false;
                                }
                            }
                        }
                    }
                    if (var58 && tool.atk.AttackUtils.createFromMobAndHit(this, this.bAtkPowerInf.power, null, o1).isSuccess()) {
                        var affect: Null<Int> = this.rseed.arrayPick((cast this.bAtkPowerAffects : Array<Dynamic>));
                        o1.bump(0.0, -cast(this.bAtkPowerInf.props.bump, Float), null);
                        o1.setAffectS(8, cast(this.bAtkPowerInf.props.stunTime, Float));
                        o1.setAffectS(cast(affect, Int), cast(this.bAtkPowerInf.props.duration, Float), this.bAtkPowerInf.props.power2, null);
                    }
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Food || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkFoodInf = super.getOldSkillInfos("bAtkFood");
            this.bAtkFood = super.createOldMobSkill(this.bAtkFoodInf);
            this.bAtkFood.dynOnChargeStart = function() {
                var var19: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkFoodInf.chargeAnim, null, null);
                var bAtkFoodInfCharge: Float = this.bAtkFoodInf.charge;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var19 = sprLib.currentGroup;
                    } else {
                        var19 = sprLib.groups.get(group2);
                    }
                    var speed=var19.anim.length * (1.0 / bAtkFoodInfCharge / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkFood.playChargeSfx(null, null);
            };
            this.bAtkFood.dynOnAttackAnim = function() {
                var var19: LibGroup;
                var play2: AnimManager = this.spr.get_anim().play(this.bAtkFoodInf.execAnim, null, null);
                var bAtkFoodInfLockAiAfter: Float = this.bAtkFoodInf.lockAiAfter;
                if (!play2.destroyed && play2.stack.length > 0) {
                    var sprLib: SpriteLib = play2.spr.lib;
                    var group2: String = play2.stack[0].group;
                    if (group2 == null) {
                        var19 = sprLib.currentGroup;
                    } else {
                        var19 = sprLib.groups.get(group2);
                    }
                    var speed=var19.anim.length * (1.0 / bAtkFoodInfLockAiAfter / 30.0); play2.stack[play2.stack.length - 1].speed = speed;
                }
                this.bAtkFood.playReleaseSfx(null, null);
            };
            this.bAtkFood.dynOnExecute = function(r: Float) {
                var pct: Float = cast(this.bAtkFoodInf.props.life, Float);
                this.heal(Std.int(this.maxLife * pct));
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 20, 16777215, 1.0);
            };
            this.bAtkFood.dynOnInterrupt = function(r): Void { this.setAffectS(8, cast(this.bAtkFoodInf.props.stunTime, Float)); };
        }
        var objectMap: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap.set(this.melee, 50);
        objectMap.set(this.midRange, 35);
        objectMap.set(this.jumpAway, 15);
        this.meleeDeckWeights = objectMap;
        var objectMap2: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap2.set(this.midRange, 50);
        objectMap2.set(this.ranged, 25);
        objectMap2.set(this.hook, 25);
        this.midRangeDeckWeights = objectMap2;
        var objectMap3: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap3.set(this.ranged, 55);
        objectMap3.set(this.hook, 35);
        objectMap3.set(this.teleJump, 15);
        this.rangedDeckWeights = objectMap3;
        var objectMap4: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap4.set(this.melee, 75);
        objectMap4.set(this.ranged, 25);
        this.afterHookDeckWeights = objectMap4;
        var setBonusAtkDecks: ((en.mob.BonusAttackType) -> Void) = function(type: en.mob.BonusAttackType) {
            switch (type) {
                case Melee:
                    this.meleeDeckWeights.set(this.bAtkMelee, 25);
                    this.midRangeDeckWeights.set(this.bAtkMelee, 50);
                    this.afterHookDeckWeights.set(this.bAtkMelee, 150);
                case Ranged:
                    this.midRangeDeckWeights.set(this.bAtkRanged, 50);
                    this.rangedDeckWeights.set(this.bAtkRanged, 50);
                    this.afterHookDeckWeights.set(this.bAtkRanged, 100);
                case Shield:
                    this.afterParryDeckWeights = this.midRangeDeckWeights.copy();
                    this.meleeDeckWeights.set(this.bAtkShield, 50);
                    this.midRangeDeckWeights.set(this.bAtkShield, 50);
                case Power:
                    this.meleeDeckWeights.set(this.bAtkPower, 40);
                    this.midRangeDeckWeights.set(this.bAtkPower, 40);
                    this.afterHookDeckWeights.set(this.bAtkPower, 60);
                case Food:
                    this.midRangeDeckWeights.set(this.bAtkFood, 40);
                    this.rangedDeckWeights.set(this.bAtkFood, 60);
                default:
            }
        };
        if (this.bonusAtkType == en.mob.BonusAttackType.All) {
            setBonusAtkDecks(en.mob.BonusAttackType.Melee);
            setBonusAtkDecks(en.mob.BonusAttackType.Ranged);
            setBonusAtkDecks(en.mob.BonusAttackType.Shield);
            setBonusAtkDecks(en.mob.BonusAttackType.Power);
            setBonusAtkDecks(en.mob.BonusAttackType.Food);
        } else {
            setBonusAtkDecks(this.bonusAtkType);
        }
        this.meleeDeck = ([] : Array<OldSkill>);
        var key: { function hasNext(): Bool; function next(): OldSkill; } = this.meleeDeckWeights.keys();
        var key1: OldSkill;
        while (key.hasNext()) {
            key1 = key.next();
            this.meleeDeck.push(key1);
        }
        this.meleeDeckDh = new tool.DecisionHelper((cast this.meleeDeck : Array<Dynamic>));
        var meleeDeckDh2: tool.DecisionHelper<OldSkill> = cast this.meleeDeckDh;
        for (var335 in 0...(meleeDeckDh2.elementsCount)) {
            if (!meleeDeckDh2.all[var335].out) {
                var var342: tool.DecisionHelper.DecisionElement<OldSkill> = meleeDeckDh2.all[var335];
                var342.score += cast(owner.meleeDeckWeights.get((meleeDeckDh2.all[var335].item:OldSkill)), Int);
            }
        }
        this.midRangeDeck = ([] : Array<OldSkill>);
        key = this.midRangeDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.midRangeDeck.push(key1);
        }
        this.midRangeDeckDh = new tool.DecisionHelper((cast this.midRangeDeck : Array<Dynamic>));
        var midRangeDeckDh2: tool.DecisionHelper<OldSkill> = cast this.midRangeDeckDh;
        for (var372 in 0...(midRangeDeckDh2.elementsCount)) {
            if (!midRangeDeckDh2.all[var372].out) {
                var var381: tool.DecisionHelper.DecisionElement<OldSkill> = midRangeDeckDh2.all[var372];
                var381.score += cast(owner.midRangeDeckWeights.get((midRangeDeckDh2.all[var372].item:OldSkill)), Int);
            }
        }
        this.rangedDeck = ([] : Array<OldSkill>);
        key = this.rangedDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.rangedDeck.push(key1);
        }
        this.rangedDeckDh = new tool.DecisionHelper((cast this.rangedDeck : Array<Dynamic>));
        var rangedDeckDh2: tool.DecisionHelper<OldSkill> = cast this.rangedDeckDh;
        for (var413 in 0...(rangedDeckDh2.elementsCount)) {
            if (!rangedDeckDh2.all[var413].out) {
                var422 = rangedDeckDh2.all[var413];
                var422.score += cast(owner.rangedDeckWeights.get((rangedDeckDh2.all[var413].item:OldSkill)), Int);
            }
        }
        this.afterHookDeck = ([] : Array<OldSkill>);
        key = this.afterHookDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.afterHookDeck.push(key1);
        }
        this.afterHookDeckDh = new tool.DecisionHelper((cast this.afterHookDeck : Array<Dynamic>));
        var afterHookDeckDh2: tool.DecisionHelper<OldSkill> = cast this.afterHookDeckDh;
        for (var454 in 0...(afterHookDeckDh2.elementsCount)) {
            if (!afterHookDeckDh2.all[var454].out) {
                var var463: tool.DecisionHelper.DecisionElement<OldSkill> = afterHookDeckDh2.all[var454];
                var463.score += cast(owner.afterHookDeckWeights.get((afterHookDeckDh2.all[var454].item:OldSkill)), Int);
            }
        }
        if (this.afterParryDeckWeights != null) {
            this.afterParryDeck = ([] : Array<OldSkill>);
            key = this.afterParryDeckWeights.keys();
            while (key.hasNext()) {
                key1 = key.next();
                this.afterParryDeck.push(key1);
            }
            this.afterParryDeckDh = new tool.DecisionHelper((cast this.afterParryDeck : Array<Dynamic>));
            var afterParryDeckDh2: tool.DecisionHelper<OldSkill> = cast this.afterParryDeckDh;
            for (var496 in 0...(afterParryDeckDh2.elementsCount)) {
                if (!afterParryDeckDh2.all[var496].out) {
                    var505 = afterParryDeckDh2.all[var496];
                    var505.score += cast(owner.afterParryDeckWeights.get((afterParryDeckDh2.all[var496].item:OldSkill)), Int);
                }
            }
        }
    }

    public function eatItem(t: Float): Void {
        if (this.itemToEat == null) {
            return;
        }
        this.midRange.ignoreInterrupt = false;
        this.itemToEat.disableAllPhysics(true);
        var itemToEat2: en.inter.ItemDrop = this.itemToEat;
        var _tween: Tween = this.tw.create_(function(): Dynamic {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        return (arg0ItemToEat.cx + arg0ItemToEat.xr) * 24.0;
    }, function(_setV: Dynamic) {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        var x: Float = cast(_setV, Float);
        arg0ItemToEat.setPosPixel(x, (arg0ItemToEat.cy + arg0ItemToEat.yr) * 24.0);
    }, (itemToEat2.cx + itemToEat2.xr) * 24.0, (this.cx + this.xr) * 24.0, TType.TElasticStart, t * 1000.0);
        _tween.end(this.destroyItem);
    }

    public function destroyItem(): Void {
        if (this.itemToEat == null) {
            return;
        }
        this.itemToEat.kill();
        this.itemToEat = null;
        this.initAffectResists();
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(492830720)) {
            return;
        }
        super.behaviourAi();
        if ((this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; })))) {
            var var30: Bool;
            if (this.aTarget != null && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && !this.cd.fastCheck.exists(73400320) && this.teleJump.isReady()) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var30 = aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null && ((aTarget2._level == null ? null : aTarget2._level.map).hasColl(aTarget2.cx, aTarget2.cy + 1) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0 || !aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map); var slopeX: Int = aTarget2.cx; var slopeY: Int = aTarget2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var30 = false;
            }
            var var39: Bool;
            if (!(var30 && this.aTarget.get_pf() != super.get_pf())) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var176: Float;
                if (aTarget3 == null) {
                    var176 = 99999.0;
                } else {
                    var var177: Float;
                    if (aTarget3 == null) {
                        var177 = 99999.0;
                    } else {
                        var var184: Float;
                        var184 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var197: Float;
                        var197 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var177 = var184 * var184 + var197 * var197;
                    }
                    var176 = Math.sqrt(var177);
                }
                var39 = var176 > cast(this.walkBounceInf.props.distance, Float) * 3.0;
            } else {
                var39 = true;
            }
            if (var39) {
                this.teleJump.prepare(null);
            }
            if (this.aTarget != null) {
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var var210: Float;
                if (aTarget4 == null) {
                    var210 = 99999.0;
                } else {
                    var var212: Float;
                    if (aTarget4 == null) {
                        var212 = 99999.0;
                    } else {
                        var var222: Float;
                        var222 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var var237: Float;
                        var237 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var212 = var222 * var222 + var237 * var237;
                    }
                    var210 = Math.sqrt(var212);
                }
                if (this.meleeInf.radius * 2.5 < var210) {
                    if (this.MAX_BOUNCES_BEFORE_ATTACK < this.landCount) {
                        this.landCount = Std.random(3);
                        super.lookAt(this.aTarget);
                        (this.rangedDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                    }
                } else {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var var254: Float;
                    if (aTarget5 == null) {
                        var254 = 99999.0;
                    } else {
                        var var256: Float;
                        if (aTarget5 == null) {
                            var256 = 99999.0;
                        } else {
                            var var266: Float;
                            var266 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                            var var280: Float;
                            var280 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                            var256 = var266 * var266 + var280 * var280;
                        }
                        var254 = Math.sqrt(var256);
                    }
                    if (this.meleeInf.radius * 1.5 < var254) {
                        if (this.MAX_BOUNCES_BEFORE_ATTACK - 1 < this.landCount) {
                            this.landCount = Std.random(3);
                            super.lookAt(this.aTarget);
                            (this.midRangeDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                        }
                    } else {
                        super.lookAt(this.aTarget);
                        (this.meleeDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, 0.1 * this.cd.baseFps, false);
        this.landCount++;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.clearNemesisTarget();
        }
        if (this.aTarget == null && pr.Game.ME.hero.canBeDetected()) {
            super.setNemesisTarget(pr.Game.ME.hero);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(73400320)) {
            this.teleJump.updateJump();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1738539008)) {
            super.lookAt(this.aTarget);
        }
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var var40: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var40 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var40 = false;
        }
        var var8: Array<{ var x: Int; var y: Int; }>;
        var points: Array<tool.CPoint>;
        if (var40 && this.aTarget.get_pf() != null) {
            var8 = ([] : Array<{ var x: Int; var y: Int; }>);
            points = this.aTarget.get_pf().getPoints();
        } else {
            return null;
        }
        for (var13 in points) {
            var8.push({ x: var13.cx, y: var13.cy });
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast var8 : Array<Dynamic>));
        if (this.cd.fastCheck.exists(1738539008)) {
            for (var55 in 0...(dh.elementsCount)) {
                if (!dh.all[var55].out) {
                    var var69: Float;
                    var69 = Math.abs((this : ShopMimic).aTarget.cx - (cast dh.all[var55].item : { var x: Int; var y: Int; }).x);
                    if (!(cast((this : ShopMimic).jumpAwayInf.props.distance, Float) >= var69)) {
                        dh.all[var55].out = true;
                    }
                }
            }
            for (var78 in 0...(dh.elementsCount)) {
                if (!dh.all[var78].out) {
                    var item2: { var x: Int; var y: Int; };
                    item2 = dh.all[var78].item;
                    var ctlPadviewport2 = 100;
                    var viewport2: Viewport;
                    viewport2 = (this : ShopMimic)._level.viewport;
                    var var98: Float;
                    var98 = item2.x * 24 - viewport2.x;
                    var var32: Bool;
                    if ((var98 < 0.0 ? -var98 : var98) <= ((viewport2.wid >> 1) + ctlPadviewport2 : Float)) {
                        var var110: Float;
                        var110 = item2.y * 24 - viewport2.y;
                        var32 = (var110 < 0.0 ? -var110 : var110) <= ((viewport2.hei >> 1) + ctlPadviewport2 : Float);
                    } else {
                        var32 = false;
                    }
                    var var119: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var119 = dh.all[var78];
                    var119.score += (var32 ? 2.0 : 0.0);
                }
            }
            for (var127 in 0...(dh.elementsCount)) {
                if (!dh.all[var127].out) {
                    var item3: { var x: Int; var y: Int; };
                    item3 = dh.all[var127].item;
                    var aTarget3: Entity;
                    aTarget3 = (this : ShopMimic).aTarget;
                    var var145: Float;
                    var145 = aTarget3.cx + aTarget3.xr;
                    var var153: Float;
                    var153 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var var157: Float;
                    var157 = item3.x + 0.5;
                    var var160: Float;
                    var160 = item3.y + 0.5;
                    var var163: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var163 = dh.all[var127];
                    var163.score += Math.sqrt((var145 - var157) * (var145 - var157) + (var153 - var160) * (var153 - var160));
                }
            }
            for (var175 in 0...(dh.elementsCount)) {
                if (!dh.all[var175].out) {
                    var ctlIgnored:{var x:Int;var y:Int;} = dh.all[var175].item;
                    var var191: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var191 = dh.all[var175];
                    var191.score += Math.random() * 5.0;
                }
            }
        } else {
            for (var201 in 0...(dh.elementsCount)) {
                if (!dh.all[var201].out) {
                    var var220: Float;
                    var220 = Math.abs((this : ShopMimic).aTarget.cx - (cast dh.all[var201].item : { var x: Int; var y: Int; }).x);
                    if (!(cast((this : ShopMimic).teleJumpInf.props.range, Int) * (1.0 + Math.abs((this : ShopMimic).aTarget.dx) * 2.0) >= var220)) {
                        dh.all[var201].out = true;
                    }
                }
            }
            for (var241 in 0...(dh.elementsCount)) {
                if (!dh.all[var241].out) {
                    var item4: { var x: Int; var y: Int; };
                    item4 = dh.all[var241].item;
                    var ctlPadviewport3 = 100;
                    var viewport3: Viewport;
                    viewport3 = (this : ShopMimic)._level.viewport;
                    var var263: Float;
                    var263 = item4.x * 24 - viewport3.x;
                    var var284: Bool;
                    if ((var263 < 0.0 ? -var263 : var263) <= ((viewport3.wid >> 1) + ctlPadviewport3 : Float)) {
                        var var276: Float;
                        var276 = item4.y * 24 - viewport3.y;
                        var284 = (var276 < 0.0 ? -var276 : var276) <= ((viewport3.hei >> 1) + ctlPadviewport3 : Float);
                    } else {
                        var284 = false;
                    }
                    var var287: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var287 = dh.all[var241];
                    var287.score += (var284 ? 2.0 : 0.0);
                }
            }
            for (var295 in 0...(dh.elementsCount)) {
                if (!dh.all[var295].out) {
                    var var313: Float;
                    var313 = (cast dh.all[var295].item : { var x: Int; var y: Int; }).x - (this : ShopMimic).aTarget.cx;
                    var var316: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var316 = dh.all[var295];
                    var316.score += ((var313 > 0.0 ? 1 : (var313 < 0.0 ? -1 : 0)) == (this : ShopMimic).aTarget.dir ? 10.0 : 0.0);
                }
            }
            for (var329 in 0...(dh.elementsCount)) {
                if (!dh.all[var329].out) {
                    var item5: { var x: Int; var y: Int; };
                    item5 = dh.all[var329].item;
                    var aTarget4: Entity;
                    aTarget4 = (this : ShopMimic).aTarget;
                    var var347: Float;
                    var347 = aTarget4.cx + aTarget4.xr;
                    var var355: Float;
                    var355 = aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei;
                    var var359: Float;
                    var359 = item5.x + 0.5;
                    var var363: Float;
                    var363 = item5.y + 0.5;
                    var var366: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var366 = dh.all[var329];
                    var366.score += Math.sqrt((var347 - var359) * (var347 - var359) + (var355 - var363) * (var355 - var363));
                }
            }
            for (var381 in 0...(dh.elementsCount)) {
                if (!dh.all[var381].out) {
                    var ctlIgnored:{var x:Int;var y:Int;} = dh.all[var381].item;
                    var var397: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var397 = dh.all[var381];
                    var397.score += Math.random() * 5.0;
                }
            }
        }
        return cast dh.getBest();
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var var41: Bool;
        var shared18: Int = 18;
        if (a.hitResult == HitResult.Block && super.isChargingSkill("bAtkShield") && !a.hasTag(7) && (a.hasTag(shared18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource2: Entity = a.source;
            var41 = aSource2.life > 0 && !aSource2.destroyed;
        } else {
            var41 = false;
        }
        if (var41) {
            this.bAtkShield.interrupt();
            (this.afterParryDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
            a.source.setAffectS(8, cast(this.bAtkShieldInf.props.stunTime, Float));
            var aSource3: Entity = a.source;
            a.source.bump(cast(this.bAtkShieldInf.props.bump, Float) * ((aSource3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1))), -cast(this.bAtkShieldInf.props.bump, Float), null);
        }
        var var85: Bool;
        if (super.isChargingSkill("bAtkFood") && (a.hasTag(shared18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource4: Entity = a.source;
            var85 = aSource4.life > 0 && !aSource4.destroyed;
        } else {
            var85 = false;
        }
        if (var85) {
            this.bAtkFood.interrupt();
        }
    }

    public override function shootXHook(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 20;
    }

    public override function shootYHook(): Float {
        return (this.cy + this.yr) * 24.0 - 25.0;
    }

    public override function onDie(): Void {
        super.onDie();
        var var3: Null<Float> = 0.8;
        var var4: Null<Float> = 0.6;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var3 == null) {
            var3 = 0.35;
        }
        this._level.fx.customMask(151588, cast(var3, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
        Boot.ME.slowMo(0.8, 0.3, true, true);
        var jingle: hxd.snd.Channel = Audio.ME.playJingle((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_elite_win.wav", hxd.res.Sound); }) : hxd.res.Sound));
        Audio.ME.stopOverrideMusic(jingle.duration);
        this._level.fx.heavyMobDeath(this, 6785688);
        this.dropBlueprint();
        Achievements.setAchievement(EAchievement.FIGHT_BEAT_MIMIC);
    }

    public function dropBlueprint(): Void {
        var checkedSelf = this;
        var var22: User;
        var hasUnlockedItem2: Bool;
        var var47: User;
        var var25: ((Dynamic, Dynamic) -> Int);
        var minDifficulty2: Int;
        var drop1: en.loot.Blueprint;
        var var35: Float;
        var rseed: Rand = new Rand(this._level.map.seed);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var all: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }> = ([] : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
        for (var19 in this._infos.blueprints) {
            if (checkedSelf._level == null) {
                var22 = null;
            } else {
                var22 = checkedSelf._level.game.user;
            }
            hasUnlockedItem2 = var22.itemMeta.hasUnlockedItem(var19.item);
            if (!hasUnlockedItem2) {
                if (checkedSelf._level == null) {
                    var47 = null;
                } else {
                    var47 = checkedSelf._level.game.user;
                }
                if (!var47.itemMeta.hasRevealedItem(var19.item)) {
                    all.push(var19);
                }
            }
        }
        if (all.length != 0) {
            if (((a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance)) == null) {
                var25 = null;
            } else {
                var25 = (a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance);
            }
            all.sort(var25);
            var drop: en.Loot = null;
            var var57: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var57;
            if (((Std.int(var57) & 1073741823) : Int) % 10007 / 10007.0 < (all[0] : Data.Mob_blueprints).rarity.chance) {
                minDifficulty2 = all[0].minDifficulty;
                if (this._level.game.user.br_getDifficulty() >= minDifficulty2) {
                    drop1 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                    drop1.init();
                    var checkedRandom: () -> Float = null;
                    var randomMin: Float = -0.25;
                    var randomSpan: Float = 0.25 - randomMin;
                    drop1.dx = randomMin + randomSpan * (checkedRandom == null ? Math.random() : checkedRandom());
                }
            }
        }
    }

    public override function turnIntoPokebombElite(): en.Mob {
        var e: en.mob.ShopMimic = new en.mob.ShopMimic(this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.merchantType, this.bonusAtkType, null);
        e.init();
        e.loots = this.loots;
        super.initPokebombElite(e);
        super.destroy();
        return e;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
        this.hookObj.destroyed = true;
        this.hookObj = null;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ShopMimic.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.ShopMimic.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, this.merchantType);
        var var4: Int = (this.hasShot ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var4;
        hxbit.enumSer.Macros.En_mob_BonusAttackType.doSerialize(__ctx, this.bonusAtkType);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("merchantType");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.MerchantType"));
        schema.fieldsNames.push("hasShot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bonusAtkType");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.BonusAttackType"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.ShopMimic.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasShot = false;
        this.MAX_BOUNCES_BEFORE_ATTACK = 4;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: MerchantType = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
        this.merchantType = __e;
        this.hasShot = __ctx.input.get(__ctx.inPos++) != 0;
        var __e1: en.mob.BonusAttackType = hxbit.enumSer.Macros.En_mob_BonusAttackType.doUnserialize(__ctx);
        this.bonusAtkType = __e1;
    }

    public static function __anon_28710(arg0: __ClosureCtx_14056, announced: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_14056.Ctx(_, __param): __param; })[0];
        var var11: Bool;
        if (!var6) {
            var hook2: OldSkill = (switch (arg0) { case __ClosureCtx_14056.Ctx(__param, _): __param; }).hook;
            var var17: Float = (hook2.chargeF > 0.0 ? hook2.framesToSec(hook2.chargeF) : 0.0);
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            (switch (arg0) { case __ClosureCtx_14056.Ctx(__param, _): __param; })._level.fx.attackAnnounce((switch (arg0) { case __ClosureCtx_14056.Ctx(__param, _): __param; }));
            var var21: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_14056.Ctx(_, __param): __param; });
            var21[0] = true;
        }
    }

    public static function __anon_28727(arg0: __ClosureCtx_14062, shootDir: Float): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.power, null);
        var ang: Float = ((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir == 1 ? 0.0 : 3.14);
        var var35: Int = ((switch (arg0) { case __ClosureCtx_14062.Ctx(_, __param): __param; })[0] >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir != var35) {
            (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).onDirChange(var35);
        }
        (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir = var35;
        var shootProjectile: ((Int) -> Void) = (shootDir) -> {
        var var92: LibGroup;
        var pivot2: SpritePivot;
        var var121: LibGroup;
        var var125: LibGroup;
        var var128: FrameData;
        var var67: Int = ((switch (arg0) { case __ClosureCtx_14062.Ctx(_, __param): __param; })[0] >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir != var67) {
            (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).onDirChange(var67);
        }
        (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir = var67;
        var trueAng: Float = ang - cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.ang, Float) * 0.017453292519943295 * shootDir * (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir;
        var var84: Null<Float> = (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.speed;
        if (var84 == null) {
            var84 = 1.0;
        }
        var b: en.Bullet = new en.Bullet((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }), a, trueAng, var84, "smallArrow");
        b.init();
        var sprGroup: String = ((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).merchantType == MerchantType.Heals ? "shopMimicProjectilesHeal" : "shopMimicProjectiles");
        var bSpr: HSprite = b.spr;
        var lib2: SpriteLib = bSpr.lib;
        if (sprGroup == null || 0 < 0 || !lib2.groups.exists(sprGroup) || (lib2.groups.get(sprGroup) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + sprGroup;
        }
        if (sprGroup == null) {
            var92 = lib2.currentGroup;
        } else {
            var92 = lib2.groups.get(sprGroup);
        }
        var var97: Int = (Std.random == null ? Std.random : Std.random)(var92.frames.length);
                bSpr.set(null, sprGroup, var97);
        var newX: Float = (b.cx + b.xr) * 24.0 + Math.cos(trueAng) * cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.distance, Float);
        var newY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + Math.sin(trueAng) * cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.distance, Float);
        b.setPosPixel(newX, newY);
        b.maxDist = cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.range, Int) * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 1.0;
        (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).dir, null, null, null);
        (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; })._level.fx.shoot((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).get_shootX(), (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        return;
    };
        var shootWave: (Void -> Void) = () -> {
        var delayer2: Delayer;
        var var13: (Void -> Void);
        var var16: Float;
        var var23: en.mob.ShopMimic;
        var bAtkRangedInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var bAtkRangedInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var triggerDelay3: Null<Float>;
        if ((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).aTarget != null) {
            (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).lookAt((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).aTarget);
        }
        var propsCount: Null<Int> = (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            delayer2 = (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).delayer;
            var13 = () -> shootProjectile(i);
            var16 = i;
            var23 = (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; });
            bAtkRangedInf2 = var23.bAtkRangedInf;
            bAtkRangedInfProps = var23.bAtkRangedInf.props;
            triggerDelay3 = bAtkRangedInfProps.triggerDelay;
            delayer2.addS(null, var13, var16 * cast(bAtkRangedInfProps.triggerDelay, Float));
        }
        return;
    };
        var propsCount2: Int = cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.count, Int);
        var propsTriggerDelay: Float = cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.triggerDelay, Float);
        var delayBetweenWaves: Float = propsCount2 * propsTriggerDelay + cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.triggerDelay2, Float);
        var propsPower2: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.props.power2, Float));
        for (i in 0...propsPower2) {
            (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).delayer.addS(null, () -> {
        var var19: LibGroup;
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_14062.Ctx(__param, _): __param; }).bAtkRangedInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var19 = sprLib.currentGroup;
            } else {
                var19 = sprLib.groups.get(group2);
            }
            var animLength: Int = var19.anim.length;
            var var37: Float = 1.0 / delayBetweenWaves / 30.0;
            play2.stack[play2.stack.length - 1].speed = animLength * var37;
        }
        shootWave();
        return;
    }, i * delayBetweenWaves);
        }
    }
}
