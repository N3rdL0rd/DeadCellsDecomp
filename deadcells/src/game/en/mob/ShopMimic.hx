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
    public var meleeDeckDh: tool.DecisionHelper;
    public var midRangeDeck: Array<OldSkill>;
    public var midRangeDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var midRangeDeckDh: tool.DecisionHelper;
    public var rangedDeck: Array<OldSkill>;
    public var rangedDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var rangedDeckDh: tool.DecisionHelper;
    public var afterHookDeck: Array<OldSkill>;
    public var afterHookDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterHookDeckDh: tool.DecisionHelper;
    public var afterParryDeck: Array<OldSkill>;
    public var afterParryDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterParryDeckDh: tool.DecisionHelper;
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
            this.delayer.addF(null, () -> this.midRange.prepare(null), 1.0);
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
        while (var2 < Entity.maxAffects) {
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
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var skin: String = "";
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
        var var53: Int;
        var var54: Int;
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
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
        var var53: Int;
        var var54: Int;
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
        if (var18) {
            return this.cd.fastCheck.exists(1736441856);
        }
        return false;
    }, false, null);
        this.spr.get_anim().registerStateAnim("stun", 20, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
        var var53: Int;
        var var54: Int;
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
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        var key1: OldSkill;
        var var342: tool.DecisionHelper.DecisionElement;
        var var381: tool.DecisionHelper.DecisionElement;
        var var422: tool.DecisionHelper.DecisionElement;
        var var463: tool.DecisionHelper.DecisionElement;
        var var505: tool.DecisionHelper.DecisionElement;
        super.initSkills();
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
            play2.stack[play2.stack.length - 1].speed = var19.anim.length * (1.0 / meleeInfCharge / 30.0);
        }
        this.melee.playChargeSfx(null, null, false, 0.0, null);
    };
        this.melee.dynOnAttackAnim = function() {
        var var34: LibGroup;
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.meleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.melee.getCastSpeed());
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
            play2.stack[play2.stack.length - 1].speed = var34.anim.length * (1.0 / meleeInfLockAiAfter / 30.0);
        }
        this.melee.playReleaseSfx(null, null, false, 0.0, null);
    };
        this.melee.dynOnExecute = function(r: Float) {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var14: Float;
        var relativeTo2: Entity;
        var var64: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var95: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var24: Bool;
        var var152: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var34: Bool;
        var var214: Float;
        var relativeTo8: Entity;
        var var240: Float;
        var relativeTo9: Entity;
        var var265: Bool;
        var var267: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var320: Bool;
        var var322: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var395: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var437: Float;
        var var447: Float;
        var var475: Float;
        var relativeTo17: Entity;
        var var505: Float;
        var relativeTo18: Entity;
        var var533: Bool;
        var var536: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var591: Bool;
        var var594: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this._team == null) {
            o = null;
        } else {
            var var30: tool.Team = this._team;
            o = var30.opponentsIterator.reset(var30);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var arg0MeleeArea: tool.Area = this.meleeArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (arg0MeleeArea.isCircle) {
                        if (arg0MeleeArea.relativeTo == null) {
                            var14 = arg0MeleeArea.x;
                        } else {
                            relativeTo2 = arg0MeleeArea.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                        }
                        if (var14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var64 = arg0MeleeArea.x;
                            } else {
                                relativeTo3 = arg0MeleeArea.relativeTo;
                                var64 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var19 = var64 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var95 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = arg0MeleeArea.relativeTo;
                                    var95 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo5 = arg0MeleeArea.relativeTo;
                                    var95 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var24 = var95 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var152 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = arg0MeleeArea.relativeTo;
                                    var152 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo7 = arg0MeleeArea.relativeTo;
                                    var152 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var34 = var152 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                    } else {
                        if (arg0MeleeArea.relativeTo == null) {
                            var214 = arg0MeleeArea.x;
                        } else {
                            relativeTo8 = arg0MeleeArea.relativeTo;
                            var214 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                        }
                        if (var214 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx * 0.5) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var240 = arg0MeleeArea.x;
                            } else {
                                relativeTo9 = arg0MeleeArea.relativeTo;
                                var240 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var265 = var240 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx * 0.5;
                        } else {
                            var265 = false;
                        }
                        if (var265) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var267 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = arg0MeleeArea.relativeTo;
                                    var267 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo11 = arg0MeleeArea.relativeTo;
                                    var267 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var320 = var267 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.heiPx * 0.5;
                        } else {
                            var320 = false;
                        }
                        if (var320) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var322 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = arg0MeleeArea.relativeTo;
                                    var322 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo13 = arg0MeleeArea.relativeTo;
                                    var322 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var34 = var322 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.heiPx * 0.5;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    if (arg0MeleeArea.isCircle) {
                        if (arg0MeleeArea.relativeTo == null) {
                            var13 = arg0MeleeArea.x;
                        } else {
                            relativeTo14 = arg0MeleeArea.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                        }
                        if (arg0MeleeArea.relativeTo == null) {
                            var395 = arg0MeleeArea.y;
                        } else {
                            if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                relativeTo15 = arg0MeleeArea.relativeTo;
                                var395 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                            } else {
                                relativeTo16 = arg0MeleeArea.relativeTo;
                                var395 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MeleeArea.y;
                            }
                        }
                        var437 = (o1.cx + o1.xr) * 24.0;
                        var447 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var34 = (var13 - var437) * (var13 - var437) + (var395 - var447) * (var395 - var447) <= (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (arg0MeleeArea.relativeTo == null) {
                            var475 = arg0MeleeArea.x;
                        } else {
                            relativeTo17 = arg0MeleeArea.relativeTo;
                            var475 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var475 - arg0MeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var505 = arg0MeleeArea.x;
                            } else {
                                relativeTo18 = arg0MeleeArea.relativeTo;
                                var505 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var533 = (o1.cx + o1.xr) * 24.0 < var505 + arg0MeleeArea.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var533 = false;
                        }
                        if (var533) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var536 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = arg0MeleeArea.relativeTo;
                                    var536 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo20 = arg0MeleeArea.relativeTo;
                                    var536 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var591 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var536 - arg0MeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var591 = false;
                        }
                        if (var591) {
                            if (arg0MeleeArea.relativeTo == null) {
                                var594 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = arg0MeleeArea.relativeTo;
                                    var594 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    relativeTo22 = arg0MeleeArea.relativeTo;
                                    var594 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var34 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var594 + arg0MeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var34 = false;
                        }
                    }
                }
            } else {
                var34 = false;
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
            play2.stack[play2.stack.length - 1].speed = var19.anim.length * (1.0 / midRangeInfCharge / 30.0);
        }
        this.midRange.playChargeSfx(null, null, false, 0.0, null);
    };
        this.midRange.dynOnAttackAnim = function() {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.midRangeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.midRange.getCastSpeed());
        this.spr.get_anim().play(this.midRangeInf.execAnim, null, null);
        this.midRange.playReleaseSfx(null, null, false, 0.0, null);
    };
        this.midRange.dynOnExecute = function(r: Float) {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var objectMap4: Float;
        var relativeTo2: Entity;
        var var71: Float;
        var relativeTo3: Entity;
        var var21: Bool;
        var var102: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var26: Bool;
        var var159: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var objectMap: Bool;
        var var221: Float;
        var relativeTo8: Entity;
        var var247: Float;
        var relativeTo9: Entity;
        var var272: Bool;
        var var274: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var327: Bool;
        var var329: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var387: Float;
        var relativeTo14: Entity;
        var var403: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var445: Float;
        var var455: Float;
        var var483: Float;
        var relativeTo17: Entity;
        var var513: Float;
        var relativeTo18: Entity;
        var var541: Bool;
        var var544: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var599: Bool;
        var var602: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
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
            o1 = o.next();
            var arg0MidRangeArea: tool.Area = this.midRangeArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (arg0MidRangeArea.isCircle) {
                        if (arg0MidRangeArea.relativeTo == null) {
                            objectMap4 = arg0MidRangeArea.x;
                        } else {
                            relativeTo2 = arg0MidRangeArea.relativeTo;
                            objectMap4 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                        }
                        if (objectMap4 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var71 = arg0MidRangeArea.x;
                            } else {
                                relativeTo3 = arg0MidRangeArea.relativeTo;
                                var71 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var21 = var71 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var21 = false;
                        }
                        if (var21) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var102 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = arg0MidRangeArea.relativeTo;
                                    var102 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo5 = arg0MidRangeArea.relativeTo;
                                    var102 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            var26 = var102 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var159 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = arg0MidRangeArea.relativeTo;
                                    var159 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo7 = arg0MidRangeArea.relativeTo;
                                    var159 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            objectMap = var159 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            objectMap = false;
                        }
                    } else {
                        if (arg0MidRangeArea.relativeTo == null) {
                            var221 = arg0MidRangeArea.x;
                        } else {
                            relativeTo8 = arg0MidRangeArea.relativeTo;
                            var221 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                        }
                        if (var221 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx * 0.5) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var247 = arg0MidRangeArea.x;
                            } else {
                                relativeTo9 = arg0MidRangeArea.relativeTo;
                                var247 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var272 = var247 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx * 0.5;
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var274 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = arg0MidRangeArea.relativeTo;
                                    var274 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo11 = arg0MidRangeArea.relativeTo;
                                    var274 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            var327 = var274 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.heiPx * 0.5;
                        } else {
                            var327 = false;
                        }
                        if (var327) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var329 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = arg0MidRangeArea.relativeTo;
                                    var329 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo13 = arg0MidRangeArea.relativeTo;
                                    var329 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            objectMap = var329 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.heiPx * 0.5;
                        } else {
                            objectMap = false;
                        }
                    }
                } else {
                    if (arg0MidRangeArea.isCircle) {
                        if (arg0MidRangeArea.relativeTo == null) {
                            var387 = arg0MidRangeArea.x;
                        } else {
                            relativeTo14 = arg0MidRangeArea.relativeTo;
                            var387 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                        }
                        if (arg0MidRangeArea.relativeTo == null) {
                            var403 = arg0MidRangeArea.y;
                        } else {
                            if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                relativeTo15 = arg0MidRangeArea.relativeTo;
                                var403 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                            } else {
                                relativeTo16 = arg0MidRangeArea.relativeTo;
                                var403 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MidRangeArea.y;
                            }
                        }
                        var445 = (o1.cx + o1.xr) * 24.0;
                        var455 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        objectMap = (var387 - var445) * (var387 - var445) + (var403 - var455) * (var403 - var455) <= (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (arg0MidRangeArea.relativeTo == null) {
                            var483 = arg0MidRangeArea.x;
                        } else {
                            relativeTo17 = arg0MidRangeArea.relativeTo;
                            var483 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var483 - arg0MidRangeArea.widPx * 0.5 - o1.radius * 0.75) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var513 = arg0MidRangeArea.x;
                            } else {
                                relativeTo18 = arg0MidRangeArea.relativeTo;
                                var513 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var541 = (o1.cx + o1.xr) * 24.0 < var513 + arg0MidRangeArea.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var541 = false;
                        }
                        if (var541) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var544 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = arg0MidRangeArea.relativeTo;
                                    var544 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo20 = arg0MidRangeArea.relativeTo;
                                    var544 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            var599 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var544 - arg0MidRangeArea.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var599 = false;
                        }
                        if (var599) {
                            if (arg0MidRangeArea.relativeTo == null) {
                                var602 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = arg0MidRangeArea.relativeTo;
                                    var602 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    relativeTo22 = arg0MidRangeArea.relativeTo;
                                    var602 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            objectMap = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var602 + arg0MidRangeArea.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            objectMap = false;
                        }
                    }
                }
            } else {
                objectMap = false;
            }
            if (objectMap && tool.atk.AttackUtils.createFromMobAndHit(this, this.midRangeInf.power, null, o1).isSuccess()) {
                o1.bump(0.0, -cast(this.midRangeInf.props.bump, Float), null);
                o1.setAffectS(8, cast(this.midRangeInf.props.stunTime, Float), 0.0, null);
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
        this.ranged.playChargeSfx(null, null, false, 0.0, null);
    };
        this.ranged.dynOnAttackAnim = function() {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.rangedInf.fxId, (this.cx + this.xr) * 24.0 + 120 * this.dir, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.ranged.getCastSpeed());
        this.spr.get_anim().play(this.rangedInf.execAnim, null, null);
        this.ranged.playReleaseSfx(null, null, false, 0.0, null);
    };
        this.ranged.dynOnExecute = function(r: Float) {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var15: Float;
        var relativeTo2: Entity;
        var var64: Float;
        var relativeTo3: Entity;
        var var20: Bool;
        var var95: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var25: Bool;
        var var152: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var34: Bool;
        var var214: Float;
        var relativeTo8: Entity;
        var var240: Float;
        var relativeTo9: Entity;
        var var265: Bool;
        var var267: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var320: Bool;
        var var322: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var380: Float;
        var relativeTo14: Entity;
        var var396: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var438: Float;
        var var448: Float;
        var var476: Float;
        var relativeTo17: Entity;
        var var506: Float;
        var relativeTo18: Entity;
        var var534: Bool;
        var var537: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var592: Bool;
        var var595: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.lockAiS(this.rangedInf.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var var30: tool.Team = this._team;
            o = var30.opponentsIterator.reset(var30);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var arg0RangedArea: tool.Area = this.rangedArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (arg0RangedArea.isCircle) {
                        if (arg0RangedArea.relativeTo == null) {
                            var15 = arg0RangedArea.x;
                        } else {
                            relativeTo2 = arg0RangedArea.relativeTo;
                            var15 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                        }
                        if (var15 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0RangedArea.relativeTo == null) {
                                var64 = arg0RangedArea.x;
                            } else {
                                relativeTo3 = arg0RangedArea.relativeTo;
                                var64 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var20 = var64 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (arg0RangedArea.relativeTo == null) {
                                var95 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = arg0RangedArea.relativeTo;
                                    var95 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo5 = arg0RangedArea.relativeTo;
                                    var95 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var25 = var95 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            if (arg0RangedArea.relativeTo == null) {
                                var152 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = arg0RangedArea.relativeTo;
                                    var152 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo7 = arg0RangedArea.relativeTo;
                                    var152 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var34 = var152 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                    } else {
                        if (arg0RangedArea.relativeTo == null) {
                            var214 = arg0RangedArea.x;
                        } else {
                            relativeTo8 = arg0RangedArea.relativeTo;
                            var214 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                        }
                        if (var214 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx * 0.5) {
                            if (arg0RangedArea.relativeTo == null) {
                                var240 = arg0RangedArea.x;
                            } else {
                                relativeTo9 = arg0RangedArea.relativeTo;
                                var240 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var265 = var240 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx * 0.5;
                        } else {
                            var265 = false;
                        }
                        if (var265) {
                            if (arg0RangedArea.relativeTo == null) {
                                var267 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = arg0RangedArea.relativeTo;
                                    var267 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo11 = arg0RangedArea.relativeTo;
                                    var267 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var320 = var267 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.heiPx * 0.5;
                        } else {
                            var320 = false;
                        }
                        if (var320) {
                            if (arg0RangedArea.relativeTo == null) {
                                var322 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = arg0RangedArea.relativeTo;
                                    var322 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo13 = arg0RangedArea.relativeTo;
                                    var322 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var34 = var322 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.heiPx * 0.5;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    if (arg0RangedArea.isCircle) {
                        if (arg0RangedArea.relativeTo == null) {
                            var380 = arg0RangedArea.x;
                        } else {
                            relativeTo14 = arg0RangedArea.relativeTo;
                            var380 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                        }
                        if (arg0RangedArea.relativeTo == null) {
                            var396 = arg0RangedArea.y;
                        } else {
                            if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                relativeTo15 = arg0RangedArea.relativeTo;
                                var396 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                            } else {
                                relativeTo16 = arg0RangedArea.relativeTo;
                                var396 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0RangedArea.y;
                            }
                        }
                        var438 = (o1.cx + o1.xr) * 24.0;
                        var448 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var34 = (var380 - var438) * (var380 - var438) + (var396 - var448) * (var396 - var448) <= (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (arg0RangedArea.relativeTo == null) {
                            var476 = arg0RangedArea.x;
                        } else {
                            relativeTo17 = arg0RangedArea.relativeTo;
                            var476 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var476 - arg0RangedArea.widPx * 0.5 - o1.radius * 0.75) {
                            if (arg0RangedArea.relativeTo == null) {
                                var506 = arg0RangedArea.x;
                            } else {
                                relativeTo18 = arg0RangedArea.relativeTo;
                                var506 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var534 = (o1.cx + o1.xr) * 24.0 < var506 + arg0RangedArea.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var534 = false;
                        }
                        if (var534) {
                            if (arg0RangedArea.relativeTo == null) {
                                var537 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = arg0RangedArea.relativeTo;
                                    var537 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo20 = arg0RangedArea.relativeTo;
                                    var537 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var592 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var537 - arg0RangedArea.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var592 = false;
                        }
                        if (var592) {
                            if (arg0RangedArea.relativeTo == null) {
                                var595 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = arg0RangedArea.relativeTo;
                                    var595 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    relativeTo22 = arg0RangedArea.relativeTo;
                                    var595 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var34 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var595 + arg0RangedArea.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var34 = false;
                        }
                    }
                }
            } else {
                var34 = false;
            }
            if (var34) {
                tool.atk.AttackUtils.createFromMobAndHit(this, this.rangedInf.power, null, o1);
            }
        }
    };
        var announced: Array<Dynamic> = [false];
        this.hookInf = super.getOldSkillInfos("hook");
        var targetGetterFunction: (Void -> Array<Dynamic>) = function(): Array<Dynamic> {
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
        this.hook.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.nemesisTarget);
        this.fxHook = this._level.fx.playTimeKeeperAttack(this, "fxThrowLoadKingsBlade", 99999, 16773535, 16530435);
        var var25: Array<Dynamic> = announced;
        var25[0] = false;
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        return;
    };
        this.hook.dynOnCharging = (__anon_28710).bind(__ClosureCtx_14056.Ctx(this, announced), _);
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
            play2.stack[play2.stack.length - 1].speed = var20.anim.length * (1.0 / hookInfCharge / 30.0);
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
        var ang: Float;
        var arg0NemesisTarget2: Entity;
        var var61: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.hookInf.power, this.brutalityTier);
        var arg0NemesisTarget: Entity = this.nemesisTarget;
        if (arg0NemesisTarget == null) {
            ang = 0.0;
        } else {
            ang = Math.atan2((arg0NemesisTarget.cy + arg0NemesisTarget.yr) * 24.0 - arg0NemesisTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0NemesisTarget.cx + arg0NemesisTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        if (!this.isFacing(this.nemesisTarget)) {
            ang = (this.dir == 1 ? 0.0 : 3.14);
        } else {
            if (ang > 0.0) {
                arg0NemesisTarget2 = this.nemesisTarget;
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
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_hookshot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    };
        this.hookObj.onRetractComplete = function(hooked: Bool) {
        this.unlockAi();
        this.lockAiS(this.hookInf.lockAiAfter);
        this.spr.get_anim().stopWithStateAnims();
        if (hooked) {
            this.lookAt(this.aTarget);
            (this.afterHookDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
            this.hookObj.hooked.setPosCase(Std.int(this.cx + cast(this.hookInf.props.width, Float) * this.dir), this.cy, null, null);
            this.hookObj.hooked.setAffectS(15, cast(this.hookInf.props.duration, Float), 0.0, null);
            this._level.fx.roots(this.hookObj.hooked, 1.5, 8186742, true);
        }
    };
        this.hookObj.onHook = function(e: Entity) {
        e.cancelVelocities();
        e.setAffectS(8, cast(this.hookInf.props.stunTime, Float), 0.0, null);
        e.lookAt(this);
    };
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(jumpData);
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.teleJump.listAlikes = function(): Array<Dynamic> {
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
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1738539008);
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
                    cdInst = new tool.Cooldown.CdInst(1738539008, var24);
                    arg0Cd.fastCheck.set(1738539008, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.teleJump.prepare(null);
        this.delayer.addS(null, () -> this.jumpAway.playReleaseSfx(null, null, false, 0.0, null), this.teleJumpInf.charge);
    };
        this.teleJump.onJumpEndCallback = function() {
        if (this.cd.fastCheck.exists(1738539008)) {
            this.lockAiS(this.jumpAwayInf.lockAiAfter * 2.0);
            this.delayer.addS(null, () -> (this.rangedDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null), this.jumpAwayInf.lockAiAfter);
            var arg0Cd: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1738539008);
            if (get2 != null) {
                arg0Cd.cdList.remove(get2);
                get2.frames = 0.0;
                arg0Cd.fastCheck.remove(get2.k);
            }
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
            play2.stack[play2.stack.length - 1].speed = var19.anim.length * (1.0 / bAtkMeleeInfCharge / 30.0);
        }
        this.bAtkMelee.playChargeSfx(null, null, false, 0.0, null);
    };
            this.bAtkMelee.dynOnAttackAnim = function() {
        var var34: LibGroup;
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkMeleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.bAtkMelee.getCastSpeed());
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
            play2.stack[play2.stack.length - 1].speed = var34.anim.length * (1.0 / bAtkMeleeInfLockAiAfter / 30.0);
        }
        this.bAtkMelee.playReleaseSfx(null, null, false, 0.0, null);
    };
            this.bAtkMelee.dynOnExecute = function(r: Float) {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var38: Float;
        var relativeTo2: Entity;
        var var66: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var97: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var24: Bool;
        var var154: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var35: Bool;
        var var216: Float;
        var relativeTo8: Entity;
        var var242: Float;
        var relativeTo9: Entity;
        var var267: Bool;
        var var269: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var322: Bool;
        var var324: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var382: Float;
        var relativeTo14: Entity;
        var var398: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var440: Float;
        var var450: Float;
        var var478: Float;
        var relativeTo17: Entity;
        var var508: Float;
        var relativeTo18: Entity;
        var var536: Bool;
        var var539: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var594: Bool;
        var var597: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.bAtkMeleeArea.setRelativePos(this, 72.0, -24.0);
        if (this._team == null) {
            o = null;
        } else {
            var var30: tool.Team = this._team;
            o = var30.opponentsIterator.reset(var30);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var arg0BAtkMeleeArea: tool.Area = this.bAtkMeleeArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (arg0BAtkMeleeArea.isCircle) {
                        if (arg0BAtkMeleeArea.relativeTo == null) {
                            var38 = arg0BAtkMeleeArea.x;
                        } else {
                            relativeTo2 = arg0BAtkMeleeArea.relativeTo;
                            var38 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                        }
                        if (var38 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var66 = arg0BAtkMeleeArea.x;
                            } else {
                                relativeTo3 = arg0BAtkMeleeArea.relativeTo;
                                var66 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                            }
                            var19 = var66 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var97 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = arg0BAtkMeleeArea.relativeTo;
                                    var97 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo5 = arg0BAtkMeleeArea.relativeTo;
                                    var97 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var24 = var97 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var154 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = arg0BAtkMeleeArea.relativeTo;
                                    var154 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo7 = arg0BAtkMeleeArea.relativeTo;
                                    var154 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var35 = var154 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var35 = false;
                        }
                    } else {
                        if (arg0BAtkMeleeArea.relativeTo == null) {
                            var216 = arg0BAtkMeleeArea.x;
                        } else {
                            relativeTo8 = arg0BAtkMeleeArea.relativeTo;
                            var216 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                        }
                        if (var216 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx * 0.5) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var242 = arg0BAtkMeleeArea.x;
                            } else {
                                relativeTo9 = arg0BAtkMeleeArea.relativeTo;
                                var242 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                            }
                            var267 = var242 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx * 0.5;
                        } else {
                            var267 = false;
                        }
                        if (var267) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var269 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = arg0BAtkMeleeArea.relativeTo;
                                    var269 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo11 = arg0BAtkMeleeArea.relativeTo;
                                    var269 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var322 = var269 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.heiPx * 0.5;
                        } else {
                            var322 = false;
                        }
                        if (var322) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var324 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = arg0BAtkMeleeArea.relativeTo;
                                    var324 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo13 = arg0BAtkMeleeArea.relativeTo;
                                    var324 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var35 = var324 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.heiPx * 0.5;
                        } else {
                            var35 = false;
                        }
                    }
                } else {
                    if (arg0BAtkMeleeArea.isCircle) {
                        if (arg0BAtkMeleeArea.relativeTo == null) {
                            var382 = arg0BAtkMeleeArea.x;
                        } else {
                            relativeTo14 = arg0BAtkMeleeArea.relativeTo;
                            var382 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                        }
                        if (arg0BAtkMeleeArea.relativeTo == null) {
                            var398 = arg0BAtkMeleeArea.y;
                        } else {
                            if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                relativeTo15 = arg0BAtkMeleeArea.relativeTo;
                                var398 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                            } else {
                                relativeTo16 = arg0BAtkMeleeArea.relativeTo;
                                var398 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkMeleeArea.y;
                            }
                        }
                        var440 = (o1.cx + o1.xr) * 24.0;
                        var450 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var35 = (var382 - var440) * (var382 - var440) + (var398 - var450) * (var398 - var450) <= (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (arg0BAtkMeleeArea.relativeTo == null) {
                            var478 = arg0BAtkMeleeArea.x;
                        } else {
                            relativeTo17 = arg0BAtkMeleeArea.relativeTo;
                            var478 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var478 - arg0BAtkMeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var508 = arg0BAtkMeleeArea.x;
                            } else {
                                relativeTo18 = arg0BAtkMeleeArea.relativeTo;
                                var508 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                            }
                            var536 = (o1.cx + o1.xr) * 24.0 < var508 + arg0BAtkMeleeArea.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var536 = false;
                        }
                        if (var536) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var539 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = arg0BAtkMeleeArea.relativeTo;
                                    var539 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo20 = arg0BAtkMeleeArea.relativeTo;
                                    var539 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var594 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var539 - arg0BAtkMeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var594 = false;
                        }
                        if (var594) {
                            if (arg0BAtkMeleeArea.relativeTo == null) {
                                var597 = arg0BAtkMeleeArea.y;
                            } else {
                                if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = arg0BAtkMeleeArea.relativeTo;
                                    var597 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                } else {
                                    relativeTo22 = arg0BAtkMeleeArea.relativeTo;
                                    var597 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkMeleeArea.y;
                                }
                            }
                            var35 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var597 + arg0BAtkMeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var35 = false;
                        }
                    }
                }
            } else {
                var35 = false;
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
            var shootDir: Array<Int> = [0];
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
            play2.stack[play2.stack.length - 1].speed = var20.anim.length * (1.0 / bAtkRangedInfCharge / 30.0);
        }
        this.bAtkRanged.playChargeSfx(null, null, false, 0.0, null);
        var var55: Array<Int> = shootDir;
        var var57: en.mob.ShopMimic = this;
        var55[0] = var57.dir;
        return;
    };
            this.bAtkRanged.dynOnAttackAnim = () -> this.bAtkRanged.playReleaseSfx(null, null, false, 0.0, null);
            this.bAtkRanged.dynOnExecute = (__anon_28727).bind(__ClosureCtx_14062.Ctx(this, shootDir), _);
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Shield || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkShieldInf = super.getOldSkillInfos("bAtkShield");
            this.bAtkShield = super.createOldSkill("bAtkShield", null);
            this.bAtkShield.useMobSkillInfos(this.bAtkShieldInf, 1.0);
            this.bAtkShield.dynOnChargeStart = function() {
        var var52: Int;
        var var71: Float;
        var play2: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.bAtkShieldInf.chargeAnimSpd, Float);
        }
        play2.play("shield", 99999, true);
        this.bAtkShield.playChargeSfx(null, null, false, 0.0, null);
        Boot.ME.slowMo(0.25, 0.75, false, true);
        this._level.fx.shieldParryStart(this, 4480637, null);
        var arg0ATarget: Entity = this.aTarget;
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
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var22: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1740636160)) {
            var10 = true;
        } else {
            var var25: Float = Math.ffloor(var22 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1740636160);
            if (get2 == null || var25 >= get2.frames || !false) {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1740636160, var25);
                        arg0Cd.fastCheck.set(1740636160, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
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
            play2.stack[play2.stack.length - 1].speed = var20.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0);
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
            play2.stack[play2.stack.length - 1].speed = var20.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0);
        }
        this.removeAllAffects(100);
        this.bAtkShield.playHitSfx(null, null, false, 0.0, null);
    };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Power || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkPowerInf = super.getOldSkillInfos("bAtkPower");
            this.bAtkPower = super.createOldMobSkill(this.bAtkPowerInf);
            if (this.bAtkPowerArea == null) {
                this.bAtkPowerArea = new tool.Area(this.bAtkPowerInf.radius * 24.0, null);
            }
            this.bAtkPowerAffects = [88, 89, 90, 94];
            this.bAtkPower.dynOnChargeStart = function() {
        var var32: LibGroup;
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, "fxShopmimicLoadPowerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir).setAnimDuration(this.bAtkPowerInf.charge / this.bAtkPower.getCastSpeed());
        var play2: AnimManager = this.spr.get_anim().play(this.bAtkPowerInf.chargeAnim, null, null);
        var bAtkPowerInfCharge: Float = this.bAtkPowerInf.charge;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var32 = sprLib.currentGroup;
            } else {
                var32 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var32.anim.length * (1.0 / bAtkPowerInfCharge / 30.0);
        }
        this.bAtkPower.playChargeSfx(null, null, false, 0.0, null);
    };
            this.bAtkPower.dynOnAttackAnim = function() {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkPowerInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.bAtkPower.getCastSpeed());
        this.spr.get_anim().play(this.bAtkPowerInf.execAnim, null, null);
        this.bAtkPower.playReleaseSfx(null, null, false, 0.0, null);
    };
            this.bAtkPower.dynOnExecute = function(r: Float) {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var61: Float;
        var relativeTo2: Entity;
        var var90: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var121: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var24: Bool;
        var var178: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var58: Bool;
        var var240: Float;
        var relativeTo8: Entity;
        var var266: Float;
        var relativeTo9: Entity;
        var var291: Bool;
        var var293: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var346: Bool;
        var var348: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var406: Float;
        var relativeTo14: Entity;
        var var422: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var464: Float;
        var var474: Float;
        var var502: Float;
        var relativeTo17: Entity;
        var var532: Float;
        var relativeTo18: Entity;
        var var560: Bool;
        var var563: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var618: Bool;
        var var621: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.bAtkPowerArea.setAbsolutePos((this.cx + this.xr) * 24.0 - 6 * this.dir, (this.cy + this.yr) * 24.0 - 28.0);
        if (this._team == null) {
            o = null;
        } else {
            var var51: tool.Team = this._team;
            o = var51.opponentsIterator.reset(var51);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var arg0BAtkPowerArea: tool.Area = this.bAtkPowerArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (arg0BAtkPowerArea.isCircle) {
                        if (arg0BAtkPowerArea.relativeTo == null) {
                            var61 = arg0BAtkPowerArea.x;
                        } else {
                            relativeTo2 = arg0BAtkPowerArea.relativeTo;
                            var61 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                        }
                        if (var61 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var90 = arg0BAtkPowerArea.x;
                            } else {
                                relativeTo3 = arg0BAtkPowerArea.relativeTo;
                                var90 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                            }
                            var19 = var90 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var121 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = arg0BAtkPowerArea.relativeTo;
                                    var121 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo5 = arg0BAtkPowerArea.relativeTo;
                                    var121 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var24 = var121 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var178 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = arg0BAtkPowerArea.relativeTo;
                                    var178 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo7 = arg0BAtkPowerArea.relativeTo;
                                    var178 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var58 = var178 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var58 = false;
                        }
                    } else {
                        if (arg0BAtkPowerArea.relativeTo == null) {
                            var240 = arg0BAtkPowerArea.x;
                        } else {
                            relativeTo8 = arg0BAtkPowerArea.relativeTo;
                            var240 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                        }
                        if (var240 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx * 0.5) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var266 = arg0BAtkPowerArea.x;
                            } else {
                                relativeTo9 = arg0BAtkPowerArea.relativeTo;
                                var266 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                            }
                            var291 = var266 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx * 0.5;
                        } else {
                            var291 = false;
                        }
                        if (var291) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var293 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = arg0BAtkPowerArea.relativeTo;
                                    var293 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo11 = arg0BAtkPowerArea.relativeTo;
                                    var293 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var346 = var293 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.heiPx * 0.5;
                        } else {
                            var346 = false;
                        }
                        if (var346) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var348 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = arg0BAtkPowerArea.relativeTo;
                                    var348 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo13 = arg0BAtkPowerArea.relativeTo;
                                    var348 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var58 = var348 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.heiPx * 0.5;
                        } else {
                            var58 = false;
                        }
                    }
                } else {
                    if (arg0BAtkPowerArea.isCircle) {
                        if (arg0BAtkPowerArea.relativeTo == null) {
                            var406 = arg0BAtkPowerArea.x;
                        } else {
                            relativeTo14 = arg0BAtkPowerArea.relativeTo;
                            var406 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                        }
                        if (arg0BAtkPowerArea.relativeTo == null) {
                            var422 = arg0BAtkPowerArea.y;
                        } else {
                            if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                relativeTo15 = arg0BAtkPowerArea.relativeTo;
                                var422 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                            } else {
                                relativeTo16 = arg0BAtkPowerArea.relativeTo;
                                var422 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkPowerArea.y;
                            }
                        }
                        var464 = (o1.cx + o1.xr) * 24.0;
                        var474 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var58 = (var406 - var464) * (var406 - var464) + (var422 - var474) * (var422 - var474) <= (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (arg0BAtkPowerArea.relativeTo == null) {
                            var502 = arg0BAtkPowerArea.x;
                        } else {
                            relativeTo17 = arg0BAtkPowerArea.relativeTo;
                            var502 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var502 - arg0BAtkPowerArea.widPx * 0.5 - o1.radius * 0.75) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var532 = arg0BAtkPowerArea.x;
                            } else {
                                relativeTo18 = arg0BAtkPowerArea.relativeTo;
                                var532 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                            }
                            var560 = (o1.cx + o1.xr) * 24.0 < var532 + arg0BAtkPowerArea.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var560 = false;
                        }
                        if (var560) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var563 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = arg0BAtkPowerArea.relativeTo;
                                    var563 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo20 = arg0BAtkPowerArea.relativeTo;
                                    var563 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var618 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var563 - arg0BAtkPowerArea.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var618 = false;
                        }
                        if (var618) {
                            if (arg0BAtkPowerArea.relativeTo == null) {
                                var621 = arg0BAtkPowerArea.y;
                            } else {
                                if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = arg0BAtkPowerArea.relativeTo;
                                    var621 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                } else {
                                    relativeTo22 = arg0BAtkPowerArea.relativeTo;
                                    var621 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkPowerArea.y;
                                }
                            }
                            var58 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var621 + arg0BAtkPowerArea.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var58 = false;
                        }
                    }
                }
            } else {
                var58 = false;
            }
            if (var58 && tool.atk.AttackUtils.createFromMobAndHit(this, this.bAtkPowerInf.power, null, o1).isSuccess()) {
                var affect: Null<Int> = this.rseed.arrayPick((cast this.bAtkPowerAffects : Array<Dynamic>));
                o1.bump(0.0, -cast(this.bAtkPowerInf.props.bump, Float), null);
                o1.setAffectS(8, cast(this.bAtkPowerInf.props.stunTime, Float), 0.0, null);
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
            play2.stack[play2.stack.length - 1].speed = var19.anim.length * (1.0 / bAtkFoodInfCharge / 30.0);
        }
        this.bAtkFood.playChargeSfx(null, null, false, 0.0, null);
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
            play2.stack[play2.stack.length - 1].speed = var19.anim.length * (1.0 / bAtkFoodInfLockAiAfter / 30.0);
        }
        this.bAtkFood.playReleaseSfx(null, null, false, 0.0, null);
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
            this.bAtkFood.dynOnInterrupt = (r) -> this.setAffectS(8, cast(this.bAtkFoodInf.props.stunTime, Float), 0.0, null);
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
        while (key.hasNext()) {
            key1 = key.next();
            this.meleeDeck.push(key1);
        }
        this.meleeDeckDh = new tool.DecisionHelper((cast this.meleeDeck : Array<Dynamic>));
        var meleeDeckDh2: tool.DecisionHelper = this.meleeDeckDh;
        var elementsCount2: Int = meleeDeckDh2.elementsCount;
        for (var335 in 0...elementsCount2) {
            if (!meleeDeckDh2.all[var335].out) {
                var342 = meleeDeckDh2.all[var335];
                var342.score += cast(this.meleeDeckWeights.get(meleeDeckDh2.all[var335].item), Int);
            }
        }
        this.midRangeDeck = ([] : Array<OldSkill>);
        key = this.midRangeDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.midRangeDeck.push(key1);
        }
        this.midRangeDeckDh = new tool.DecisionHelper((cast this.midRangeDeck : Array<Dynamic>));
        var midRangeDeckDh2: tool.DecisionHelper = this.midRangeDeckDh;
        var elementsCount3: Int = midRangeDeckDh2.elementsCount;
        for (var372 in 0...elementsCount3) {
            if (!midRangeDeckDh2.all[var372].out) {
                var381 = midRangeDeckDh2.all[var372];
                var381.score += cast(this.midRangeDeckWeights.get(midRangeDeckDh2.all[var372].item), Int);
            }
        }
        this.rangedDeck = ([] : Array<OldSkill>);
        key = this.rangedDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.rangedDeck.push(key1);
        }
        this.rangedDeckDh = new tool.DecisionHelper((cast this.rangedDeck : Array<Dynamic>));
        var rangedDeckDh2: tool.DecisionHelper = this.rangedDeckDh;
        var elementsCount4: Int = rangedDeckDh2.elementsCount;
        for (var413 in 0...elementsCount4) {
            if (!rangedDeckDh2.all[var413].out) {
                var422 = rangedDeckDh2.all[var413];
                var422.score += cast(this.rangedDeckWeights.get(rangedDeckDh2.all[var413].item), Int);
            }
        }
        this.afterHookDeck = ([] : Array<OldSkill>);
        key = this.afterHookDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.afterHookDeck.push(key1);
        }
        this.afterHookDeckDh = new tool.DecisionHelper((cast this.afterHookDeck : Array<Dynamic>));
        var afterHookDeckDh2: tool.DecisionHelper = this.afterHookDeckDh;
        var elementsCount5: Int = afterHookDeckDh2.elementsCount;
        for (var454 in 0...elementsCount5) {
            if (!afterHookDeckDh2.all[var454].out) {
                var463 = afterHookDeckDh2.all[var454];
                var463.score += cast(this.afterHookDeckWeights.get(afterHookDeckDh2.all[var454].item), Int);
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
            var afterParryDeckDh2: tool.DecisionHelper = this.afterParryDeckDh;
            var elementsCount6: Int = afterParryDeckDh2.elementsCount;
            for (var496 in 0...elementsCount6) {
                if (!afterParryDeckDh2.all[var496].out) {
                    var505 = afterParryDeckDh2.all[var496];
                    var505.score += cast(this.afterParryDeckWeights.get(afterParryDeckDh2.all[var496].item), Int);
                }
            }
        }
    }

    public function eatItem(t: Float): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        if (this.itemToEat == null) {
            return;
        }
        this.midRange.ignoreInterrupt = false;
        this.itemToEat.disableAllPhysics(true);
        var itemToEat2: en.inter.ItemDrop = this.itemToEat;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = function(): Dynamic {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        return (arg0ItemToEat.cx + arg0ItemToEat.xr) * 24.0;
    };
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        arg0ItemToEat.setPosPixel(cast(_setV, Float), (arg0ItemToEat.cy + arg0ItemToEat.yr) * 24.0);
    };
        var12 = var11;
        var _tween: Tween = tw2.create_(var10, var12, (itemToEat2.cx + itemToEat2.xr) * 24.0, (this.cx + this.xr) * 24.0, TType.TElasticStart, t * 1000.0);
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
        var var8: LevelMap;
        var var56: LevelMap;
        var cx2: Int;
        var var59: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var82: LevelMap;
        var var84: Int;
        var var85: Int;
        var aTarget2: Entity;
        var var113: LevelMap;
        var var116: LevelMap;
        var cx3: Int;
        var var121: Int;
        var yr3: Float;
        var var141: LevelMap;
        var groundYr2: Float;
        var var30: Bool;
        var var153: LevelMap;
        var var155: Int;
        var var156: Int;
        var var39: Bool;
        var aTarget3: Entity;
        var var176: Float;
        var var177: Float;
        var var184: Float;
        var var197: Float;
        var aTarget4: Entity;
        var var210: Float;
        var var212: Float;
        var var222: Float;
        var var237: Float;
        var aTarget5: Entity;
        var var254: Float;
        var var256: Float;
        var var266: Float;
        var var280: Float;
        if (this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(492830720)) {
            return;
        }
        super.behaviourAi();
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
                var59 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var56.wid || var59 < 0 || var59 >= var56.hei || var56.collisions[cx2 + var59 * var56.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var82 = null;
                            } else {
                                var82 = this._level.map;
                            }
                            var84 = this.cx;
                            var85 = this.cy;
                            var22 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var82 = null;
                        } else {
                            var82 = this._level.map;
                        }
                        var84 = this.cx;
                        var85 = this.cy;
                        var22 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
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
        if (var22) {
            if (this.aTarget != null && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && !this.cd.fastCheck.exists(73400320) && this.teleJump.isReady()) {
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    if (aTarget2._level == null) {
                        var113 = null;
                    } else {
                        var113 = aTarget2._level.map;
                    }
                    if (var113 != null) {
                        if (aTarget2._level == null) {
                            var116 = null;
                        } else {
                            var116 = aTarget2._level.map;
                        }
                        cx3 = aTarget2.cx;
                        var121 = aTarget2.cy + 1;
                        if (cx3 < 0 || cx3 >= var116.wid || var121 < 0 || var121 >= var116.hei || var116.collisions[cx3 + var121 * var116.wid] & 1 != 0) {
                            yr3 = aTarget2.yr;
                            if (aTarget2._level == null) {
                                var141 = null;
                            } else {
                                var141 = aTarget2._level.map;
                            }
                            groundYr2 = var141.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                            if (yr3 >= groundYr2 && aTarget2.dy == 0.0) {
                                var30 = true;
                            } else {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    if (aTarget2._level == null) {
                                        var153 = null;
                                    } else {
                                        var153 = aTarget2._level.map;
                                    }
                                    var155 = aTarget2.cx;
                                    var156 = aTarget2.cy;
                                    var30 = var155 >= 0 && var155 < var153.wid && var156 >= 0 && var156 < var153.hei && var153.collisions[var155 + var156 * var153.wid] & 512 != 0;
                                } else {
                                    var30 = false;
                                }
                            }
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var153 = null;
                                } else {
                                    var153 = aTarget2._level.map;
                                }
                                var155 = aTarget2.cx;
                                var156 = aTarget2.cy;
                                var30 = var155 >= 0 && var155 < var153.wid && var156 >= 0 && var156 < var153.hei && var153.collisions[var155 + var156 * var153.wid] & 512 != 0;
                            } else {
                                var30 = false;
                            }
                        }
                    } else {
                        var30 = false;
                    }
                } else {
                    var30 = false;
                }
            } else {
                var30 = false;
            }
            if (var30 && this.aTarget.get_pf() != super.get_pf()) {
                var39 = true;
            } else {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var176 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var177 = 99999.0;
                    } else {
                        var184 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var197 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var177 = var184 * var184 + var197 * var197;
                    }
                    var176 = Math.sqrt(var177);
                }
                var39 = var176 > cast(this.walkBounceInf.props.distance, Float) * 3.0;
            }
            if (var39) {
                this.teleJump.prepare(null);
            }
            if (this.aTarget != null) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var210 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var212 = 99999.0;
                    } else {
                        var222 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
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
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var254 = 99999.0;
                    } else {
                        if (aTarget5 == null) {
                            var256 = 99999.0;
                        } else {
                            var266 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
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
        var cdInst: tool.Cooldown.CdInst;
        super.onLand(floors);
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(65011712);
        if (get2 == null || var19 >= get2.frames || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(65011712, var19);
                    cd2.fastCheck.set(65011712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var var8: Array<{ var x: Int; var y: Int; }>;
        var points: Array<tool.CPoint>;
        var var69: Float;
        var item2: { var x: Int; var y: Int; };
        var viewport2: Viewport;
        var var98: Float;
        var var110: Float;
        var var32: Bool;
        var var119: tool.DecisionHelper.DecisionElement;
        var item3: { var x: Int; var y: Int; };
        var aTarget3: Entity;
        var var145: Float;
        var var153: Float;
        var var157: Float;
        var var160: Float;
        var var163: tool.DecisionHelper.DecisionElement;
        var var191: tool.DecisionHelper.DecisionElement;
        var var220: Float;
        var item4: { var x: Int; var y: Int; };
        var viewport3: Viewport;
        var var263: Float;
        var var276: Float;
        var var284: Bool;
        var var287: tool.DecisionHelper.DecisionElement;
        var var313: Float;
        var var316: tool.DecisionHelper.DecisionElement;
        var item5: { var x: Int; var y: Int; };
        var aTarget4: Entity;
        var var347: Float;
        var var355: Float;
        var var359: Float;
        var var363: Float;
        var var366: tool.DecisionHelper.DecisionElement;
        var var397: tool.DecisionHelper.DecisionElement;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var40 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var40 = false;
        }
        if (var40 && this.aTarget.get_pf() != null) {
            var8 = ([] : Array<{ var x: Int; var y: Int; }>);
            points = this.aTarget.get_pf().getPoints();
        } else {
            return null;
        }
        for (var13 in points) {
            var8.push({ x: var13.cx, y: var13.cy });
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var8 : Array<Dynamic>));
        if (this.cd.fastCheck.exists(1738539008)) {
            var dhElementsCount: Int = dh.elementsCount;
            for (var55 in 0...dhElementsCount) {
                if (!dh.all[var55].out) {
                    var69 = Math.abs(this.aTarget.cx - (cast dh.all[var55].item : { var x: Int; var y: Int; }).x);
                    if (!(cast(this.jumpAwayInf.props.distance, Float) >= var69)) {
                        dh.all[var55].out = true;
                    }
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var78 in 0...dhElementsCount2) {
                if (!dh.all[var78].out) {
                    item2 = dh.all[var78].item;
                    viewport2 = this._level.viewport;
                    var98 = item2.x * 24 - viewport2.x;
                    if (((viewport2.wid >> 1) + 100 : Float) >= (var98 < 0.0 ? -var98 : var98)) {
                        var110 = item2.y * 24 - viewport2.y;
                        var32 = (var110 < 0.0 ? -var110 : var110) <= ((viewport2.hei >> 1) + 100 : Float);
                    } else {
                        var32 = false;
                    }
                    var119 = dh.all[var78];
                    var119.score += (var32 ? 2.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var127 in 0...dhElementsCount3) {
                if (!dh.all[var127].out) {
                    item3 = dh.all[var127].item;
                    aTarget3 = this.aTarget;
                    var145 = aTarget3.cx + aTarget3.xr;
                    var153 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var157 = item3.x + 0.5;
                    var160 = item3.y + 0.5;
                    var163 = dh.all[var127];
                    var163.score += Math.sqrt((var145 - var157) * (var145 - var157) + (var153 - var160) * (var153 - var160));
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var175 in 0...dhElementsCount4) {
                if (!dh.all[var175].out) {
                    dh.all[var175].item;
                    var191 = dh.all[var175];
                    var191.score += Math.random() * 5.0;
                }
            }
        } else {
            var dhElementsCount5: Int = dh.elementsCount;
            for (var201 in 0...dhElementsCount5) {
                if (!dh.all[var201].out) {
                    var220 = Math.abs(this.aTarget.cx - (cast dh.all[var201].item : { var x: Int; var y: Int; }).x);
                    if (!(cast(this.teleJumpInf.props.range, Int) * (1.0 + Math.abs(this.aTarget.dx) * 2.0) >= var220)) {
                        dh.all[var201].out = true;
                    }
                }
            }
            var dhElementsCount6: Int = dh.elementsCount;
            for (var241 in 0...dhElementsCount6) {
                if (!dh.all[var241].out) {
                    item4 = dh.all[var241].item;
                    viewport3 = this._level.viewport;
                    var263 = item4.x * 24 - viewport3.x;
                    if (((viewport3.wid >> 1) + 100 : Float) >= (var263 < 0.0 ? -var263 : var263)) {
                        var276 = item4.y * 24 - viewport3.y;
                        var284 = (var276 < 0.0 ? -var276 : var276) <= ((viewport3.hei >> 1) + 100 : Float);
                    } else {
                        var284 = false;
                    }
                    var287 = dh.all[var241];
                    var287.score += (var284 ? 2.0 : 0.0);
                }
            }
            var dhElementsCount7: Int = dh.elementsCount;
            for (var295 in 0...dhElementsCount7) {
                if (!dh.all[var295].out) {
                    var313 = (cast dh.all[var295].item : { var x: Int; var y: Int; }).x - this.aTarget.cx;
                    var316 = dh.all[var295];
                    var316.score += ((var313 > 0.0 ? 1 : (var313 < 0.0 ? -1 : 0)) == this.aTarget.dir ? 10.0 : 0.0);
                }
            }
            var dhElementsCount8: Int = dh.elementsCount;
            for (var329 in 0...dhElementsCount8) {
                if (!dh.all[var329].out) {
                    item5 = dh.all[var329].item;
                    aTarget4 = this.aTarget;
                    var347 = aTarget4.cx + aTarget4.xr;
                    var355 = aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei;
                    var359 = item5.x + 0.5;
                    var363 = item5.y + 0.5;
                    var366 = dh.all[var329];
                    var366.score += Math.sqrt((var347 - var359) * (var347 - var359) + (var355 - var363) * (var355 - var363));
                }
            }
            var dhElementsCount9: Int = dh.elementsCount;
            for (var381 in 0...dhElementsCount9) {
                if (!dh.all[var381].out) {
                    dh.all[var381].item;
                    var397 = dh.all[var381];
                    var397.score += Math.random() * 5.0;
                }
            }
        }
        return cast dh.getBest();
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var41: Bool;
        var var51: Int;
        var var85: Bool;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block && super.isChargingSkill("bAtkShield") && !a.hasTag(7) && (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource2: Entity = a.source;
            var41 = aSource2.life > 0 && !aSource2.destroyed;
        } else {
            var41 = false;
        }
        if (var41) {
            this.bAtkShield.interrupt();
            (this.afterParryDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
            a.source.setAffectS(8, cast(this.bAtkShieldInf.props.stunTime, Float), 0.0, null);
            var aSource3: Entity = a.source;
            var aSource: Entity = a.source;
            var propsBump: Float = cast(this.bAtkShieldInf.props.bump, Float);
            if (aSource3 == null) {
                var51 = this.dir;
            } else {
                var51 = ((aSource3.cx + aSource3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            aSource.bump(propsBump * var51, -cast(this.bAtkShieldInf.props.bump, Float), null);
        }
        if (super.isChargingSkill("bAtkFood") && (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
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
        var jingle: hxd.snd.Channel = Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_elite_win.wav", hxd.res.Sound) : hxd.res.Sound));
        Audio.ME.stopOverrideMusic(jingle.duration);
        this._level.fx.heavyMobDeath(this, 6785688);
        this.dropBlueprint();
        Achievements.setAchievement(EAchievement.FIGHT_BEAT_MIMIC);
    }

    public function dropBlueprint(): Void {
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
            if (this._level == null) {
                var22 = null;
            } else {
                var22 = this._level.game.user;
            }
            hasUnlockedItem2 = var22.itemMeta.hasUnlockedItem(var19.item);
            if (!hasUnlockedItem2) {
                if (this._level == null) {
                    var47 = null;
                } else {
                    var47 = this._level.game.user;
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
                    if (null == null) {
                        var35 = Math.random();
                    } else {
                        var35 = (null : () -> Dynamic)();
                    }
                    drop1.dx = -0.25 + (0.25 - -0.25) * var35;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasShot = input2.get(inPos2) != 0;
        var __e1: en.mob.BonusAttackType = hxbit.enumSer.Macros.En_mob_BonusAttackType.doUnserialize(__ctx);
        this.bonusAtkType = __e1;
    }

    public static function __anon_28710(arg0: __ClosureCtx_14056, announced: Float): Void {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = (switch (arg0) { case __ClosureCtx_14056.Ctx(_, __param): __param; })[0];
        if (!var6) {
            var hook2: OldSkill = (switch (arg0) { case __ClosureCtx_14056.Ctx(__param, _): __param; }).hook;
            if (hook2.chargeF > 0.0) {
                var17 = hook2.framesToSec(hook2.chargeF);
            } else {
                var17 = 0.0;
            }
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
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (sprGroup == null) {
                bSpr.groupName = null;
                bSpr.group = null;
                bSpr.frameData = null;
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (sprGroup != null && sprGroup != bSpr.groupName) {
            bSpr.groupName = sprGroup;
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var121 = lib4.currentGroup;
            } else {
                var121 = lib4.groups.get(groupName2);
            }
            bSpr.group = var121;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var125 = lib3.currentGroup;
            } else {
                var125 = lib3.groups.get(groupName3);
            }
            if (var125 == null) {
                var128 = null;
            } else {
                var128 = var125.frames[var97];
            }
            bSpr.frameData = var128;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var97)';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(var97);
        } else {
            bSpr.setEmptyTexture();
        }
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
