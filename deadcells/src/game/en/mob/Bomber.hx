// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

enum __ClosureCtx_12465 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.Bomber);
}

enum __ClosureCtx_12468 {
    Ctx(arg0: en.mob.Bomber, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: Array<Int>, arg4: Array<Int>);
}

enum __ClosureCtx_12470 {
    Ctx(arg0: en.mob.Bomber, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12474 {
    Ctx(arg0: en.mob.Bomber, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: Array<Int>, arg3: Array<Int>);
}

enum __ClosureCtx_12482 {
    Ctx(arg0: en.mob.Bomber, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: OldSkill);
}

class Bomber extends en.Mob {
    public static var __eclids: Array<Int> = [33982, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Bomber);

    public var diveSkill: tool.skill.OldMobSkill;
    public var diveSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var diveSkillArea: tool.Area;
    public var flySkill: OldSkill;
    public var flyInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var onFront: Bool;
    public var flightTime: Float;
    public var isFlying: Bool;
    public var flyTo: tool.CPoint;
    public var diveHei: Float;
    public var targetUndercoverS: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.flightTime = 0.0;
        super(lvl, x, y, "Bomber", dmgTier, lifeTier);
        this.targetUndercoverS = 0.0;
        this.hei = 72.0;
        this.radius = 19.200000000000003;
        this.isFlying = false;
        this.flyTo = new tool.CPoint(this.cx, this.cy);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Bomber {
        var e: en.mob.Bomber = new en.mob.Bomber(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Bomber.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Bomber0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fly", 12, null, () -> this.isFlying);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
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
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return !this.isFlying;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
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
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
    });
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkAIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", 1.8, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkBIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", 1.8, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkCIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 1.75, null, null);
        this.onFront = false;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function get_shootX(): Float {
        return super.get_shootX() + this.dir * 15;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var var12: Bool;
        var var8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var88: Bool;
        var var95: Int;
        var var106: Int;
        var var115: Int;
        var var126: Int;
        var var127: Int;
        var var28: Int;
        var var29: Int;
        var var30: Int;
        var var129: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var215: LevelMap;
        var var217: Int;
        var var220: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var225: Int;
        var var231: LevelMap;
        var var34: LevelMap;
        var var43: Bool;
        var var322: LevelMap;
        var var324: Int;
        var var327: Int;
        var var44: Bool;
        var var332: SpotFlags;
        var var336: Int;
        var var341: Bool;
        var var344: Int;
        var var345: Int;
        var var347: Int;
        var var349: Int;
        var var350: Bool;
        var var351: Int;
        var var352: Int;
        var var353: Int;
        var var354: Int;
        var var356: Int;
        var var360: Int;
        var var48: Int;
        var var49: Int;
        var var361: Bool;
        var var51: Int;
        var var364: LevelMap;
        var wid2: Int;
        var var383: Bool;
        var wid3: Int;
        var var397: LevelMap;
        var var57: Bool;
        var var451: LevelMap;
        var var453: Int;
        var wid4: Int;
        var var456: Int;
        var var59: Bool;
        var var461: SpotFlags;
        var var465: Int;
        var var471: Int;
        var var477: Int;
        var var480: LevelMap;
        var wid5: Int;
        var var502: Bool;
        var wid6: Int;
        var var516: LevelMap;
        var var571: Bool;
        var var573: LevelMap;
        var var575: Int;
        var wid7: Int;
        var var578: Int;
        var var581: Bool;
        var var584: SpotFlags;
        var var588: Int;
        var var594: Int;
        var var598: Int;
        var var599: Int;
        var var600: Int;
        var var601: Int;
        var var60: ((Int, Int) -> Bool);
        var var605: Int;
        var var606: Int;
        var var608: Int;
        var var610: Int;
        var var611: Bool;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var619: Int;
        var var623: Int;
        var var624: Int;
        var var625: Int;
        var var626: Bool;
        var var629: Int;
        var var633: Int;
        var var639: Int;
        var var643: Int;
        var var649: LevelMap;
        if (!this.isFlying && this.aTarget != null) {
            var arg0ATarget: Entity = this.aTarget;
            if (!Std.is(arg0ATarget, en.inter.Door) && !Std.is(arg0ATarget, en.active.EtheralDoorSocle)) {
                var12 = false;
            } else {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                cx2 = arg0ATarget.cx;
                cy2 = arg0ATarget.cy;
                var12 = cx2 < 0 || cx2 >= var8.wid || cy2 < 0 || cy2 >= var8.hei || var8.collisions[cx2 + cy2 * var8.wid] & 1 != 0;
            }
            if (var12) {
                var88 = this.sightCheckCase(arg0ATarget.cx - 1, arg0ATarget.cy, false, null) || this.sightCheckCase(arg0ATarget.cx + 1, arg0ATarget.cy, false, null);
            } else {
                var95 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var106 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var115 = Std.int((arg0ATarget.cx + arg0ATarget.xr) * 24.0 / 24.0);
                var126 = Std.int(((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5) / 24.0);
                if (null != null) {
                    var127 = var95;
                    var28 = var106;
                    var29 = var115;
                    var30 = var126;
                    if (this._level == null) {
                        var129 = null;
                    } else {
                        var129 = this._level.map;
                    }
                    if (var95 >= 0 && var95 < var129.wid && var106 >= 0 && var106 < var129.hei) {
                        if (var95 < 0 || var95 >= var129.wid || var106 < 0 || var106 >= var129.hei || var129.collisions[var95 + var106 * var129.wid] & 1 != 0 && var129.collisions[var95 + var106 * var129.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var15 = null;
                                } else {
                                    var15 = this._level.map;
                                }
                                if (var95 >= 0 && var95 < var15.wid && var106 >= 0 && var106 < var15.hei) {
                                    if (var15.collisions[var95 + var106 * var15.wid] & 8 != 0) {
                                        if (var95 < 0 || var95 >= var15.wid || var106 + 1 < 0 || var106 + 1 >= var15.hei || var15.collisions[var95 + (var106 + 1) * var15.wid] & 1 != 0) {
                                            var36 = var95 >= 0 && var95 < var15.wid && var106 - 1 >= 0 && var106 - 1 < var15.hei && var15.collisions[var95 + (var106 - 1) * var15.wid] & 512 != 0;
                                        } else {
                                            var36 = true;
                                        }
                                    } else {
                                        var36 = false;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var15 = null;
                            } else {
                                var15 = this._level.map;
                            }
                            if (var95 >= 0 && var95 < var15.wid && var106 >= 0 && var106 < var15.hei) {
                                if (var15.collisions[var95 + var106 * var15.wid] & 8 != 0) {
                                    if (var95 < 0 || var95 >= var15.wid || var106 + 1 < 0 || var106 + 1 >= var15.hei || var15.collisions[var95 + (var106 + 1) * var15.wid] & 1 != 0) {
                                        var36 = var95 >= 0 && var95 < var15.wid && var106 - 1 >= 0 && var106 - 1 < var15.hei && var15.collisions[var95 + (var106 - 1) * var15.wid] & 512 != 0;
                                    } else {
                                        var36 = true;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    }
                    if (!var36) {
                        if (this._level == null) {
                            var215 = null;
                        } else {
                            var215 = this._level.map;
                        }
                        var217 = cast(null, Int);
                        var220 = var95 + var106 * var215.wid;
                        if (var220 >= var215.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var215.fastSpots[var220];
                            if (var40 != null) {
                                if (var217 > 31) {
                                    var225 = var40.high;
                                } else {
                                    var225 = var40.low;
                                }
                                var39 = var225 & 1 << var217 != 0;
                            } else {
                                var39 = false;
                            }
                        }
                    } else {
                        var39 = true;
                    }
                    if (var39) {
                        if (this._level == null) {
                            var231 = null;
                        } else {
                            var231 = this._level.map;
                        }
                        if (var115 >= 0 && var115 < var231.wid && var126 >= 0 && var126 < var231.hei) {
                            if (var115 < 0 || var115 >= var231.wid || var126 < 0 || var126 >= var231.hei || var231.collisions[var115 + var126 * var231.wid] & 1 != 0 && var231.collisions[var115 + var126 * var231.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var34 = null;
                                    } else {
                                        var34 = this._level.map;
                                    }
                                    if (var115 >= 0 && var115 < var34.wid && var126 >= 0 && var126 < var34.hei) {
                                        if (var34.collisions[var115 + var126 * var34.wid] & 8 != 0) {
                                            if (var115 < 0 || var115 >= var34.wid || var126 + 1 < 0 || var126 + 1 >= var34.hei || var34.collisions[var115 + (var126 + 1) * var34.wid] & 1 != 0) {
                                                var43 = var115 >= 0 && var115 < var34.wid && var126 - 1 >= 0 && var126 - 1 < var34.hei && var34.collisions[var115 + (var126 - 1) * var34.wid] & 512 != 0;
                                            } else {
                                                var43 = true;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = this._level.map;
                                }
                                if (var115 >= 0 && var115 < var34.wid && var126 >= 0 && var126 < var34.hei) {
                                    if (var34.collisions[var115 + var126 * var34.wid] & 8 != 0) {
                                        if (var115 < 0 || var115 >= var34.wid || var126 + 1 < 0 || var126 + 1 >= var34.hei || var34.collisions[var115 + (var126 + 1) * var34.wid] & 1 != 0) {
                                            var43 = var115 >= 0 && var115 < var34.wid && var126 - 1 >= 0 && var126 - 1 < var34.hei && var34.collisions[var115 + (var126 - 1) * var34.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        }
                        if (!var43) {
                            if (this._level == null) {
                                var322 = null;
                            } else {
                                var322 = this._level.map;
                            }
                            var324 = cast(null, Int);
                            var327 = var115 + var126 * var322.wid;
                            if (var327 >= var322.fastSpots.length) {
                                var44 = false;
                            } else {
                                var332 = var322.fastSpots[var327];
                                if (var332 != null) {
                                    if (var324 > 31) {
                                        var336 = var332.high;
                                    } else {
                                        var336 = var332.low;
                                    }
                                    var44 = var336 & 1 << var324 != 0;
                                } else {
                                    var44 = false;
                                }
                            }
                        } else {
                            var44 = true;
                        }
                        var341 = !var44;
                    } else {
                        var341 = true;
                    }
                    if (var341) {
                        var88 = false;
                    } else {
                        var344 = var126 - var106;
                        var345 = var115 - var95;
                        var347 = (var344 < 0 ? -var344 : var344);
                        var349 = (var345 < 0 ? -var345 : var345);
                        var350 = var347 > var349;
                        if (var347 > var349) {
                            var127 = var106;
                            var28 = var95;
                            var29 = var126;
                            var30 = var115;
                        }
                        if (var29 < var127) {
                            var351 = var127;
                            var127 = var29;
                            var29 = var351;
                            var352 = var28;
                            var28 = var30;
                            var30 = var352;
                        }
                        var353 = var29 - var127;
                        var354 = var30 - var28;
                        var356 = Math.floor((var30 - var28 < 0 ? -var354 : var354));
                        var360 = Math.floor(var353 / 2.0);
                        var48 = var28;
                        var49 = (var28 < var30 ? 1 : -1);
                        var361 = true;
                        if (var350) {
                            var51 = var29 + 1;
                            for (var362 in var127...var51) {
                                if (this._level == null) {
                                    var364 = null;
                                } else {
                                    var364 = this._level.map;
                                }
                                if (var48 >= 0 && var48 < var364.wid && var362 >= 0 && var362 < var364.hei) {
                                    if (var48 >= 0 && var48 < var364.wid && var362 >= 0 && var362 < var364.hei) {
                                        wid2 = var364.wid;
                                        var383 = var364.collisions[var48 + var362 * var364.wid] & 1 != 0;
                                    } else {
                                        var383 = true;
                                    }
                                    if (var383) {
                                        wid3 = var364.wid;
                                        if (var364.collisions[var48 + var362 * var364.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var397 = null;
                                                } else {
                                                    var397 = this._level.map;
                                                }
                                                if (var48 >= 0 && var48 < var397.wid && var362 >= 0 && var362 < var397.hei) {
                                                    if (var397.collisions[var48 + var362 * var397.wid] & 8 != 0) {
                                                        if (var48 < 0 || var48 >= var397.wid || var362 + 1 < 0 || var362 + 1 >= var397.hei || var397.collisions[var48 + (var362 + 1) * var397.wid] & 1 != 0) {
                                                            var57 = var48 >= 0 && var48 < var397.wid && var362 - 1 >= 0 && var362 - 1 < var397.hei && var397.collisions[var48 + (var362 - 1) * var397.wid] & 512 != 0;
                                                        } else {
                                                            var57 = true;
                                                        }
                                                    } else {
                                                        var57 = false;
                                                    }
                                                } else {
                                                    var57 = false;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = true;
                                        }
                                    } else {
                                        var57 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var397 = null;
                                        } else {
                                            var397 = this._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var397.wid && var362 >= 0 && var362 < var397.hei) {
                                            if (var397.collisions[var48 + var362 * var397.wid] & 8 != 0) {
                                                if (var48 < 0 || var48 >= var397.wid || var362 + 1 < 0 || var362 + 1 >= var397.hei || var397.collisions[var48 + (var362 + 1) * var397.wid] & 1 != 0) {
                                                    var57 = var48 >= 0 && var48 < var397.wid && var362 - 1 >= 0 && var362 - 1 < var397.hei && var397.collisions[var48 + (var362 - 1) * var397.wid] & 512 != 0;
                                                } else {
                                                    var57 = true;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                }
                                if (!var57) {
                                    if (this._level == null) {
                                        var451 = null;
                                    } else {
                                        var451 = this._level.map;
                                    }
                                    var453 = cast(null, Int);
                                    wid4 = var451.wid;
                                    var456 = var48 + var362 * var451.wid;
                                    if (var456 >= var451.fastSpots.length) {
                                        var59 = false;
                                    } else {
                                        var461 = var451.fastSpots[var456];
                                        if (var461 != null) {
                                            if (var453 > 31) {
                                                var465 = var461.high;
                                            } else {
                                                var465 = var461.low;
                                            }
                                            var59 = var465 & 1 << var453 != 0;
                                        } else {
                                            var59 = false;
                                        }
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var361 = false;
                                    break;
                                }
                                var471 = var360 - var356;
                                var360 = var471;
                                if (var471 < 0) {
                                    var48 += var49;
                                    var360 += var353;
                                }
                            }
                        } else {
                            var477 = var29 + 1;
                            for (var478 in var127...var477) {
                                if (this._level == null) {
                                    var480 = null;
                                } else {
                                    var480 = this._level.map;
                                }
                                if (var478 >= 0 && var478 < var480.wid && var48 >= 0 && var48 < var480.hei) {
                                    if (var478 >= 0 && var478 < var480.wid && var48 >= 0 && var48 < var480.hei) {
                                        wid5 = var480.wid;
                                        var502 = var480.collisions[var478 + var48 * var480.wid] & 1 != 0;
                                    } else {
                                        var502 = true;
                                    }
                                    if (var502) {
                                        wid6 = var480.wid;
                                        if (var480.collisions[var478 + var48 * var480.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var516 = null;
                                                } else {
                                                    var516 = this._level.map;
                                                }
                                                if (var478 >= 0 && var478 < var516.wid && var48 >= 0 && var48 < var516.hei) {
                                                    if (var516.collisions[var478 + var48 * var516.wid] & 8 != 0) {
                                                        if (var478 < 0 || var478 >= var516.wid || var48 + 1 < 0 || var48 + 1 >= var516.hei || var516.collisions[var478 + (var48 + 1) * var516.wid] & 1 != 0) {
                                                            var571 = var478 >= 0 && var478 < var516.wid && var48 - 1 >= 0 && var48 - 1 < var516.hei && var516.collisions[var478 + (var48 - 1) * var516.wid] & 512 != 0;
                                                        } else {
                                                            var571 = true;
                                                        }
                                                    } else {
                                                        var571 = false;
                                                    }
                                                } else {
                                                    var571 = false;
                                                }
                                            } else {
                                                var571 = false;
                                            }
                                        } else {
                                            var571 = true;
                                        }
                                    } else {
                                        var571 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var516 = null;
                                        } else {
                                            var516 = this._level.map;
                                        }
                                        if (var478 >= 0 && var478 < var516.wid && var48 >= 0 && var48 < var516.hei) {
                                            if (var516.collisions[var478 + var48 * var516.wid] & 8 != 0) {
                                                if (var478 < 0 || var478 >= var516.wid || var48 + 1 < 0 || var48 + 1 >= var516.hei || var516.collisions[var478 + (var48 + 1) * var516.wid] & 1 != 0) {
                                                    var571 = var478 >= 0 && var478 < var516.wid && var48 - 1 >= 0 && var48 - 1 < var516.hei && var516.collisions[var478 + (var48 - 1) * var516.wid] & 512 != 0;
                                                } else {
                                                    var571 = true;
                                                }
                                            } else {
                                                var571 = false;
                                            }
                                        } else {
                                            var571 = false;
                                        }
                                    } else {
                                        var571 = false;
                                    }
                                }
                                if (!var571) {
                                    if (this._level == null) {
                                        var573 = null;
                                    } else {
                                        var573 = this._level.map;
                                    }
                                    var575 = cast(null, Int);
                                    wid7 = var573.wid;
                                    var578 = var478 + var48 * var573.wid;
                                    if (var578 >= var573.fastSpots.length) {
                                        var581 = false;
                                    } else {
                                        var584 = var573.fastSpots[var578];
                                        if (var584 != null) {
                                            if (var575 > 31) {
                                                var588 = var584.high;
                                            } else {
                                                var588 = var584.low;
                                            }
                                            var581 = var588 & 1 << var575 != 0;
                                        } else {
                                            var581 = false;
                                        }
                                    }
                                } else {
                                    var581 = true;
                                }
                                if (!var581) {
                                    var361 = false;
                                    break;
                                }
                                var594 = var360 - var356;
                                var360 = var594;
                                if (var594 < 0) {
                                    var48 += var49;
                                    var360 += var353;
                                }
                            }
                        }
                        var88 = var361;
                    }
                } else {
                    var598 = var95;
                    var599 = var106;
                    var600 = var115;
                    var601 = var126;
                    if (false) {
                        var60 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var60 = this.isPositionEmpty;
                    }
                    if (var60(var95, var106) && var60(var115, var126)) {
                        var605 = var126 - var106;
                        var606 = var115 - var95;
                        var608 = (var605 < 0 ? -var605 : var605);
                        var610 = (var606 < 0 ? -var606 : var606);
                        var611 = var608 > var610;
                        if (var608 > var610) {
                            var598 = var106;
                            var599 = var95;
                            var600 = var126;
                            var601 = var115;
                        }
                        if (var600 < var598) {
                            var612 = var598;
                            var598 = var600;
                            var600 = var612;
                            var613 = var599;
                            var599 = var601;
                            var601 = var613;
                        }
                        var614 = var600 - var598;
                        var615 = var601 - var599;
                        var619 = Math.floor((var601 - var599 < 0 ? -var615 : var615));
                        var623 = Math.floor(var614 / 2.0);
                        var624 = var599;
                        var625 = (var599 < var601 ? 1 : -1);
                        var626 = true;
                        if (var611) {
                            var629 = var600 + 1;
                            for (var630 in var598...var629) {
                                if (!var60(var624, var630)) {
                                    var626 = false;
                                    break;
                                }
                                var633 = var623 - var619;
                                var623 = var633;
                                if (var633 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        } else {
                            var639 = var600 + 1;
                            for (var640 in var598...var639) {
                                if (!var60(var640, var624)) {
                                    var626 = false;
                                    break;
                                }
                                var643 = var623 - var619;
                                var623 = var643;
                                if (var643 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        }
                        var88 = var626;
                    } else {
                        var88 = false;
                    }
                }
            }
        } else {
            var88 = false;
        }
        if (var88) {
            if (this._level == null) {
                var649 = null;
            } else {
                var649 = this._level.map;
            }
        } else {
            return false;
        }
        var aTargetCx: Int = this.aTarget.cx;
        var aTargetCy: Int = this.aTarget.cy;
        return !(aTargetCx < 0 || aTargetCx >= var649.wid || aTargetCy < 0 || aTargetCy >= var649.hei || var649.collisions[aTargetCx + aTargetCy * var649.wid] & 1 != 0);
    };
        atk.addFrontRect(inf.radius, 1.5, 0.75, null, null);
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27540(__ClosureCtx_12465.Ctx(inf, this), __lam0); };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bomb");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.canUse = () -> !this.isFlying;
        atk1.addFrontRect((cast(inf1.props.range, Int) : Int) * 2, 3.0, inf1.props.distance, null, null);
        var var25: Array<Int> = ([] : Array<Int>);
        var var27: Array<Int> = ([] : Array<Int>);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var27[0] = 0;
        var25[0] = 0;
        atk1.dynOnChargeStart = function(): Void { __anon_27543(__ClosureCtx_12468.Ctx(this, inf1, atk1, var27, var25)); };
        atk1.dynOnAttackAnim = function(): Void { __anon_27544(__ClosureCtx_12470.Ctx(this, inf1, atk1)); };
        atk1.dynOnExecute = function(__lam0: Float): Void { __anon_27545(__ClosureCtx_12474.Ctx(this, inf1, var27, var25), __lam0); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("skyDive");
        this.diveHei = cast(inf2.props.distance, Float);
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        this.diveSkill = atk2;
        this.diveSkillInfos = inf2;
        atk2.canUseOn = (inf) -> {
        var var16: Bool;
        var var13: LevelMap;
        var infCx: Int;
        var infCy: Int;
        var var107: Bool;
        var var118: Int;
        var var133: Int;
        var var142: Int;
        var var153: Int;
        var var154: Int;
        var var29: Int;
        var var30: Int;
        var var31: Int;
        var var156: LevelMap;
        var var19: LevelMap;
        var var37: Bool;
        var var242: LevelMap;
        var var244: Int;
        var var247: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var252: Int;
        var var258: LevelMap;
        var var35: LevelMap;
        var var44: Bool;
        var var349: LevelMap;
        var var351: Int;
        var var354: Int;
        var var45: Bool;
        var var359: SpotFlags;
        var var363: Int;
        var var368: Bool;
        var var371: Int;
        var var372: Int;
        var var374: Int;
        var var376: Int;
        var var377: Bool;
        var var378: Int;
        var var379: Int;
        var var380: Int;
        var var381: Int;
        var var383: Int;
        var var387: Int;
        var var49: Int;
        var var50: Int;
        var var388: Bool;
        var var52: Int;
        var var391: LevelMap;
        var wid2: Int;
        var var410: Bool;
        var wid3: Int;
        var var424: LevelMap;
        var var58: Bool;
        var var478: LevelMap;
        var var480: Int;
        var wid4: Int;
        var var483: Int;
        var var60: Bool;
        var var488: SpotFlags;
        var var492: Int;
        var var498: Int;
        var var504: Int;
        var var507: LevelMap;
        var wid5: Int;
        var var529: Bool;
        var wid6: Int;
        var var543: LevelMap;
        var var598: Bool;
        var var600: LevelMap;
        var var602: Int;
        var wid7: Int;
        var var605: Int;
        var var608: Bool;
        var var611: SpotFlags;
        var var615: Int;
        var var621: Int;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var61: ((Int, Int) -> Bool);
        var var634: Int;
        var var635: Int;
        var var637: Int;
        var var639: Int;
        var var640: Bool;
        var var641: Int;
        var var642: Int;
        var var643: Int;
        var var644: Int;
        var var648: Int;
        var var652: Int;
        var var653: Int;
        var var654: Int;
        var var655: Bool;
        var var658: Int;
        var var662: Int;
        var var668: Int;
        var var672: Int;
        if (this.isFlying && (this.cy + this.yr) * 24.0 < (inf.cy + inf.yr) * 24.0) {
            var var7: Entity = this;
            if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
                var16 = false;
            } else {
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                infCx = inf.cx;
                infCy = inf.cy;
                var16 = infCx < 0 || infCx >= var13.wid || infCy < 0 || infCy >= var13.hei || var13.collisions[infCx + infCy * var13.wid] & 1 != 0;
            }
            if (var16) {
                var107 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
            } else {
                var118 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var133 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var142 = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                var153 = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                if (null != null) {
                    var154 = var118;
                    var29 = var133;
                    var30 = var142;
                    var31 = var153;
                    if (var7._level == null) {
                        var156 = null;
                    } else {
                        var156 = var7._level.map;
                    }
                    if (var118 >= 0 && var118 < var156.wid && var133 >= 0 && var133 < var156.hei) {
                        if (var118 < 0 || var118 >= var156.wid || var133 < 0 || var133 >= var156.hei || var156.collisions[var118 + var133 * var156.wid] & 1 != 0 && var156.collisions[var118 + var133 * var156.wid] & 4 == 0) {
                            if (false) {
                                if (var7._level == null) {
                                    var19 = null;
                                } else {
                                    var19 = var7._level.map;
                                }
                                if (var118 >= 0 && var118 < var19.wid && var133 >= 0 && var133 < var19.hei) {
                                    if (var19.collisions[var118 + var133 * var19.wid] & 8 != 0) {
                                        if (var118 < 0 || var118 >= var19.wid || var133 + 1 < 0 || var133 + 1 >= var19.hei || var19.collisions[var118 + (var133 + 1) * var19.wid] & 1 != 0) {
                                            var37 = var118 >= 0 && var118 < var19.wid && var133 - 1 >= 0 && var133 - 1 < var19.hei && var19.collisions[var118 + (var133 - 1) * var19.wid] & 512 != 0;
                                        } else {
                                            var37 = true;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = true;
                        }
                    } else {
                        if (false) {
                            if (var7._level == null) {
                                var19 = null;
                            } else {
                                var19 = var7._level.map;
                            }
                            if (var118 >= 0 && var118 < var19.wid && var133 >= 0 && var133 < var19.hei) {
                                if (var19.collisions[var118 + var133 * var19.wid] & 8 != 0) {
                                    if (var118 < 0 || var118 >= var19.wid || var133 + 1 < 0 || var133 + 1 >= var19.hei || var19.collisions[var118 + (var133 + 1) * var19.wid] & 1 != 0) {
                                        var37 = var118 >= 0 && var118 < var19.wid && var133 - 1 >= 0 && var133 - 1 < var19.hei && var19.collisions[var118 + (var133 - 1) * var19.wid] & 512 != 0;
                                    } else {
                                        var37 = true;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = false;
                        }
                    }
                    if (!var37) {
                        if (var7._level == null) {
                            var242 = null;
                        } else {
                            var242 = var7._level.map;
                        }
                        var244 = cast(null, Int);
                        var247 = var118 + var133 * var242.wid;
                        if (var247 >= var242.fastSpots.length) {
                            var40 = false;
                        } else {
                            var41 = var242.fastSpots[var247];
                            if (var41 != null) {
                                if (var244 > 31) {
                                    var252 = var41.high;
                                } else {
                                    var252 = var41.low;
                                }
                                var40 = var252 & 1 << var244 != 0;
                            } else {
                                var40 = false;
                            }
                        }
                    } else {
                        var40 = true;
                    }
                    if (var40) {
                        if (var7._level == null) {
                            var258 = null;
                        } else {
                            var258 = var7._level.map;
                        }
                        if (var142 >= 0 && var142 < var258.wid && var153 >= 0 && var153 < var258.hei) {
                            if (var142 < 0 || var142 >= var258.wid || var153 < 0 || var153 >= var258.hei || var258.collisions[var142 + var153 * var258.wid] & 1 != 0 && var258.collisions[var142 + var153 * var258.wid] & 4 == 0) {
                                if (false) {
                                    if (var7._level == null) {
                                        var35 = null;
                                    } else {
                                        var35 = var7._level.map;
                                    }
                                    if (var142 >= 0 && var142 < var35.wid && var153 >= 0 && var153 < var35.hei) {
                                        if (var35.collisions[var142 + var153 * var35.wid] & 8 != 0) {
                                            if (var142 < 0 || var142 >= var35.wid || var153 + 1 < 0 || var153 + 1 >= var35.hei || var35.collisions[var142 + (var153 + 1) * var35.wid] & 1 != 0) {
                                                var44 = var142 >= 0 && var142 < var35.wid && var153 - 1 >= 0 && var153 - 1 < var35.hei && var35.collisions[var142 + (var153 - 1) * var35.wid] & 512 != 0;
                                            } else {
                                                var44 = true;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = true;
                            }
                        } else {
                            if (false) {
                                if (var7._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = var7._level.map;
                                }
                                if (var142 >= 0 && var142 < var35.wid && var153 >= 0 && var153 < var35.hei) {
                                    if (var35.collisions[var142 + var153 * var35.wid] & 8 != 0) {
                                        if (var142 < 0 || var142 >= var35.wid || var153 + 1 < 0 || var153 + 1 >= var35.hei || var35.collisions[var142 + (var153 + 1) * var35.wid] & 1 != 0) {
                                            var44 = var142 >= 0 && var142 < var35.wid && var153 - 1 >= 0 && var153 - 1 < var35.hei && var35.collisions[var142 + (var153 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        }
                        if (!var44) {
                            if (var7._level == null) {
                                var349 = null;
                            } else {
                                var349 = var7._level.map;
                            }
                            var351 = cast(null, Int);
                            var354 = var142 + var153 * var349.wid;
                            if (var354 >= var349.fastSpots.length) {
                                var45 = false;
                            } else {
                                var359 = var349.fastSpots[var354];
                                if (var359 != null) {
                                    if (var351 > 31) {
                                        var363 = var359.high;
                                    } else {
                                        var363 = var359.low;
                                    }
                                    var45 = var363 & 1 << var351 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        var368 = !var45;
                    } else {
                        var368 = true;
                    }
                    if (var368) {
                        var107 = false;
                    } else {
                        var371 = var153 - var133;
                        var372 = var142 - var118;
                        var374 = (var371 < 0 ? -var371 : var371);
                        var376 = (var372 < 0 ? -var372 : var372);
                        var377 = var374 > var376;
                        if (var374 > var376) {
                            var154 = var133;
                            var29 = var118;
                            var30 = var153;
                            var31 = var142;
                        }
                        if (var30 < var154) {
                            var378 = var154;
                            var154 = var30;
                            var30 = var378;
                            var379 = var29;
                            var29 = var31;
                            var31 = var379;
                        }
                        var380 = var30 - var154;
                        var381 = var31 - var29;
                        var383 = Math.floor((var31 - var29 < 0 ? -var381 : var381));
                        var387 = Math.floor(var380 / 2.0);
                        var49 = var29;
                        var50 = (var29 < var31 ? 1 : -1);
                        var388 = true;
                        if (var377) {
                            var52 = var30 + 1;
                            for (var389 in var154...var52) {
                                if (var7._level == null) {
                                    var391 = null;
                                } else {
                                    var391 = var7._level.map;
                                }
                                if (var49 >= 0 && var49 < var391.wid && var389 >= 0 && var389 < var391.hei) {
                                    if (var49 >= 0 && var49 < var391.wid && var389 >= 0 && var389 < var391.hei) {
                                        wid2 = var391.wid;
                                        var410 = var391.collisions[var49 + var389 * var391.wid] & 1 != 0;
                                    } else {
                                        var410 = true;
                                    }
                                    if (var410) {
                                        wid3 = var391.wid;
                                        if (var391.collisions[var49 + var389 * var391.wid] & 4 == 0) {
                                            if (false) {
                                                if (var7._level == null) {
                                                    var424 = null;
                                                } else {
                                                    var424 = var7._level.map;
                                                }
                                                if (var49 >= 0 && var49 < var424.wid && var389 >= 0 && var389 < var424.hei) {
                                                    if (var424.collisions[var49 + var389 * var424.wid] & 8 != 0) {
                                                        if (var49 < 0 || var49 >= var424.wid || var389 + 1 < 0 || var389 + 1 >= var424.hei || var424.collisions[var49 + (var389 + 1) * var424.wid] & 1 != 0) {
                                                            var58 = var49 >= 0 && var49 < var424.wid && var389 - 1 >= 0 && var389 - 1 < var424.hei && var424.collisions[var49 + (var389 - 1) * var424.wid] & 512 != 0;
                                                        } else {
                                                            var58 = true;
                                                        }
                                                    } else {
                                                        var58 = false;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var7._level == null) {
                                            var424 = null;
                                        } else {
                                            var424 = var7._level.map;
                                        }
                                        if (var49 >= 0 && var49 < var424.wid && var389 >= 0 && var389 < var424.hei) {
                                            if (var424.collisions[var49 + var389 * var424.wid] & 8 != 0) {
                                                if (var49 < 0 || var49 >= var424.wid || var389 + 1 < 0 || var389 + 1 >= var424.hei || var424.collisions[var49 + (var389 + 1) * var424.wid] & 1 != 0) {
                                                    var58 = var49 >= 0 && var49 < var424.wid && var389 - 1 >= 0 && var389 - 1 < var424.hei && var424.collisions[var49 + (var389 - 1) * var424.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                }
                                if (!var58) {
                                    if (var7._level == null) {
                                        var478 = null;
                                    } else {
                                        var478 = var7._level.map;
                                    }
                                    var480 = cast(null, Int);
                                    wid4 = var478.wid;
                                    var483 = var49 + var389 * var478.wid;
                                    if (var483 >= var478.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        var488 = var478.fastSpots[var483];
                                        if (var488 != null) {
                                            if (var480 > 31) {
                                                var492 = var488.high;
                                            } else {
                                                var492 = var488.low;
                                            }
                                            var60 = var492 & 1 << var480 != 0;
                                        } else {
                                            var60 = false;
                                        }
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!var60) {
                                    var388 = false;
                                    break;
                                }
                                var498 = var387 - var383;
                                var387 = var498;
                                if (var498 < 0) {
                                    var49 += var50;
                                    var387 += var380;
                                }
                            }
                        } else {
                            var504 = var30 + 1;
                            for (var505 in var154...var504) {
                                if (var7._level == null) {
                                    var507 = null;
                                } else {
                                    var507 = var7._level.map;
                                }
                                if (var505 >= 0 && var505 < var507.wid && var49 >= 0 && var49 < var507.hei) {
                                    if (var505 >= 0 && var505 < var507.wid && var49 >= 0 && var49 < var507.hei) {
                                        wid5 = var507.wid;
                                        var529 = var507.collisions[var505 + var49 * var507.wid] & 1 != 0;
                                    } else {
                                        var529 = true;
                                    }
                                    if (var529) {
                                        wid6 = var507.wid;
                                        if (var507.collisions[var505 + var49 * var507.wid] & 4 == 0) {
                                            if (false) {
                                                if (var7._level == null) {
                                                    var543 = null;
                                                } else {
                                                    var543 = var7._level.map;
                                                }
                                                if (var505 >= 0 && var505 < var543.wid && var49 >= 0 && var49 < var543.hei) {
                                                    if (var543.collisions[var505 + var49 * var543.wid] & 8 != 0) {
                                                        if (var505 < 0 || var505 >= var543.wid || var49 + 1 < 0 || var49 + 1 >= var543.hei || var543.collisions[var505 + (var49 + 1) * var543.wid] & 1 != 0) {
                                                            var598 = var505 >= 0 && var505 < var543.wid && var49 - 1 >= 0 && var49 - 1 < var543.hei && var543.collisions[var505 + (var49 - 1) * var543.wid] & 512 != 0;
                                                        } else {
                                                            var598 = true;
                                                        }
                                                    } else {
                                                        var598 = false;
                                                    }
                                                } else {
                                                    var598 = false;
                                                }
                                            } else {
                                                var598 = false;
                                            }
                                        } else {
                                            var598 = true;
                                        }
                                    } else {
                                        var598 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var7._level == null) {
                                            var543 = null;
                                        } else {
                                            var543 = var7._level.map;
                                        }
                                        if (var505 >= 0 && var505 < var543.wid && var49 >= 0 && var49 < var543.hei) {
                                            if (var543.collisions[var505 + var49 * var543.wid] & 8 != 0) {
                                                if (var505 < 0 || var505 >= var543.wid || var49 + 1 < 0 || var49 + 1 >= var543.hei || var543.collisions[var505 + (var49 + 1) * var543.wid] & 1 != 0) {
                                                    var598 = var505 >= 0 && var505 < var543.wid && var49 - 1 >= 0 && var49 - 1 < var543.hei && var543.collisions[var505 + (var49 - 1) * var543.wid] & 512 != 0;
                                                } else {
                                                    var598 = true;
                                                }
                                            } else {
                                                var598 = false;
                                            }
                                        } else {
                                            var598 = false;
                                        }
                                    } else {
                                        var598 = false;
                                    }
                                }
                                if (!var598) {
                                    if (var7._level == null) {
                                        var600 = null;
                                    } else {
                                        var600 = var7._level.map;
                                    }
                                    var602 = cast(null, Int);
                                    wid7 = var600.wid;
                                    var605 = var505 + var49 * var600.wid;
                                    if (var605 >= var600.fastSpots.length) {
                                        var608 = false;
                                    } else {
                                        var611 = var600.fastSpots[var605];
                                        if (var611 != null) {
                                            if (var602 > 31) {
                                                var615 = var611.high;
                                            } else {
                                                var615 = var611.low;
                                            }
                                            var608 = var615 & 1 << var602 != 0;
                                        } else {
                                            var608 = false;
                                        }
                                    }
                                } else {
                                    var608 = true;
                                }
                                if (!var608) {
                                    var388 = false;
                                    break;
                                }
                                var621 = var387 - var383;
                                var387 = var621;
                                if (var621 < 0) {
                                    var49 += var50;
                                    var387 += var380;
                                }
                            }
                        }
                        var107 = var388;
                    }
                } else {
                    var625 = var118;
                    var626 = var133;
                    var627 = var142;
                    var628 = var153;
                    if (false) {
                        var61 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var61 = this.isPositionEmpty;
                    }
                    if (var61(var118, var133) && var61(var142, var153)) {
                        var634 = var153 - var133;
                        var635 = var142 - var118;
                        var637 = (var634 < 0 ? -var634 : var634);
                        var639 = (var635 < 0 ? -var635 : var635);
                        var640 = var637 > var639;
                        if (var637 > var639) {
                            var625 = var133;
                            var626 = var118;
                            var627 = var153;
                            var628 = var142;
                        }
                        if (var627 < var625) {
                            var641 = var625;
                            var625 = var627;
                            var627 = var641;
                            var642 = var626;
                            var626 = var628;
                            var628 = var642;
                        }
                        var643 = var627 - var625;
                        var644 = var628 - var626;
                        var648 = Math.floor((var628 - var626 < 0 ? -var644 : var644));
                        var652 = Math.floor(var643 / 2.0);
                        var653 = var626;
                        var654 = (var626 < var628 ? 1 : -1);
                        var655 = true;
                        if (var640) {
                            var658 = var627 + 1;
                            for (var659 in var625...var658) {
                                if (!var61(var653, var659)) {
                                    var655 = false;
                                    break;
                                }
                                var662 = var652 - var648;
                                var652 = var662;
                                if (var662 < 0) {
                                    var653 += var654;
                                    var652 += var643;
                                }
                            }
                        } else {
                            var668 = var627 + 1;
                            for (var669 in var625...var668) {
                                if (!var61(var669, var653)) {
                                    var655 = false;
                                    break;
                                }
                                var672 = var652 - var648;
                                var652 = var672;
                                if (var672 < 0) {
                                    var653 += var654;
                                    var652 += var643;
                                }
                            }
                        }
                        var107 = var655;
                    } else {
                        var107 = false;
                    }
                }
            }
        } else {
            var107 = false;
        }
        if (var107) {
            var distToGroundCase2: Float = this.distToGroundCase();
            var propsTriggerDistance: Float = cast(inf2.props.triggerDistance, Float);
            if (distToGroundCase2 >= propsTriggerDistance) {
                return this.distToGroundCase() <= cast(inf2.props.max, Int);
            }
        }
        return false;
    };
        var area: tool.Area = new tool.Area(24.0 * inf2.radius, 24.0 * this.diveHei * 2.0);
        area.setRelativePos(this, 0.0, area.heiPx * 0.5);
        atk2.areas.push(area);
        var daggers: Array<HParticle> = ([] : Array<HParticle>);
        var var109: Int = (cast(this.diveSkillInfos.props.range, Int) : Int) * 2 * 24;
        var var116: Float = cast(this.diveSkillInfos.props.height, Float) * 24.0;
        this.diveSkillArea = new tool.Area(var109, var116);
        this.diveSkillArea.setRelativePos(this, 0.0, 0.0);
        atk2.dynOnChargeStart = () -> {
        var var20: LevelMap;
        var var63: en.mob.Bomber;
        var var64: pr.Level;
        var bomberFlyingDagger2: HParticle;
        var var69: en.mob.Bomber;
        var var70: pr.Level;
        var bomberFlyingDagger3: HParticle;
        var loop2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        var var38: en.mob.Bomber = this;
        var38.bdx *= 0.2;
        var var41: en.mob.Bomber = this;
        var41.bdy *= 0.3;
        var var45: en.mob.Bomber = this;
        var45.dx *= 0.05;
        var var49: en.mob.Bomber = this;
        var49.dy *= 0.05;
        if (this._level == null) {
            var20 = null;
        } else {
            var20 = this._level.map;
        }
        var groundY: Int = var20.getGroundY(this.cx, this.cy);
        var radius2: Int = Std.int(inf2.radius);
        for (i in 1...radius2) {
            var63 = this;
            var64 = var63._level;
            bomberFlyingDagger2 = var63._level.fx.bomberFlyingDagger(this, i * 24);
            daggers.push(bomberFlyingDagger2);
            var69 = this;
            var70 = var69._level;
            bomberFlyingDagger3 = var69._level.fx.bomberFlyingDagger(this, -i * 24);
            daggers.push(bomberFlyingDagger3);
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        atk2.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        this.stopFlight(true);
        this.cancelVelocities();
        this.bump(0.0, cast(inf2.props.bump, Float), true);
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1556086784);
        if (get2 == null || !(var37 < get2.frames) || !false) {
            if (var37 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var37;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1556086784, var37);
                    cd2.fastCheck.set(-1556086784, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.disableRepellingForS(3.0, true);
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-2038431744);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        return;
    };
        atk2.dynOnInterrupt = function(_arg: Float) {
        for (d in daggers) {
            d.kill();
        }
    };
        inf1 = super.getOldSkillInfos("fly");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        this.flyInfos = inf1;
        this.flySkill = s;
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var var15: Float;
        var var40: Float;
        var var48: Float;
        var var64: Float;
        var var23: Bool;
        var eCd: tool.Cooldown;
        var var77: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33982) : Array<en.mob.Bomber>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var40 = 99999.0;
                    } else {
                        var48 = this.cx + this.xr - (e.cx + e.xr);
                        var64 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var40 = var48 * var48 + var64 * var64;
                    }
                    var15 = Math.sqrt(var40);
                }
                var23 = var15 <= 12.0;
            } else {
                var23 = false;
            }
            if (var23) {
                eCd = e.cd;
                var77 = Math.ffloor(cast(inf1.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2036334592);
                if (get2 != null && var77 < get2.frames && false) {
                    continue;
                }
                if (var77 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var77;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2036334592, var77);
                        eCd.fastCheck.set(-2036334592, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        s.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 10795474); };
        s.dynOnExecute = function(__lam0: Float): Void { __anon_27554(__ClosureCtx_12482.Ctx(this, inf1, s), __lam0); };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var4: LevelMap;
        var var34: Bool;
        super.onDamage(a);
        if (this.isFlying) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var34 = !(cx2 < 0 || cx2 >= var4.wid || cy2 < 0 || cy2 >= var4.hei || var4.collisions[cx2 + cy2 * var4.wid] & 1 != 0);
        } else {
            var34 = false;
        }
        if (var34 && a.dmgType == DamageType.Physical) {
            var r: Float = super.getDiminishingFactor(59, 2, 4, null);
            super.setAffectS(8, r);
            super.bump(-0.2 * a.dirSourceToTarget(), 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public override function postUpdate(): Void {
        var var13: Bool;
        var var9: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var74: Bool;
        var var31: Bool;
        var var96: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var fx2: Fx;
        var var120: Float;
        var var130: Float;
        var var133: Float;
        var var36: Bool;
        var var166: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var188: Float;
        var var194: Float;
        var var37: Bool;
        var fx3: Fx;
        var var202: Float;
        var var212: Float;
        var var215: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1553989632)) {
            var spr2: HSprite = this.spr;
            var var42: Float = spr2.scaleY * (0.5 + 0.5 * (1.0 - this.cd._getRatio(-1553989632)));
            spr2.posChanged = true;
            spr2.scaleY = var42;
        }
        if (this.isFlying) {
            var spr3: HSprite = this.spr;
            var var49: Float = spr3.y + Math.sin(this.flightTime * 0.2) * 3.0;
            spr3.posChanged = true;
            spr3.y = var49;
            this.flightTime += super.get_tmod();
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            var cd2: tool.Cooldown = this.cd;
            var var59: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1551892480)) {
                var13 = true;
            } else {
                var9 = Math.ffloor(var59 * 1000.0);
                var9 /= 1000.0;
                get2 = cd2.fastCheck.get(-1551892480);
                if (get2 == null || !(var9 < get2.frames) || !false) {
                    if (var9 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var9;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1551892480, var9);
                            cd2.fastCheck.set(-1551892480, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var74 = !var13;
        } else {
            var74 = false;
        }
        if (var74) {
            tool.OnionSkin.fromEntity(this, null, 16711680, 0.3, false);
        }
        if (this.isFlying && !super.hasSkillCharging()) {
            this._level.fx.tailLine(this, 7812095, 0.6, 1.0, cast 1, cast 0, cast -8);
            var cd3: tool.Cooldown = this.cd;
            var var89: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(-1549795328)) {
                var31 = true;
            } else {
                var96 = Math.ffloor(var89 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(-1549795328);
                if (get3 == null || !(var96 < get3.frames) || !false) {
                    if (var96 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var96;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1549795328, var96);
                            cd3.fastCheck.set(-1549795328, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var31 = false;
            }
            if (!var31) {
                fx2 = this._level.fx;
                if (this.spr != null) {
                    var120 = this.spr.x;
                } else {
                    var120 = (this.cx + this.xr) * 24.0;
                }
                var130 = var120 - this.dir * 13;
                if (this.spr != null) {
                    var133 = this.spr.y;
                } else {
                    var133 = (this.cy + this.yr) * 24.0;
                }
                fx2.bomberJetpack(this, var130, var133 - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1, 14522675, 7812095);
            }
            var cd4: tool.Cooldown = this.cd;
            var var158: Float = 0.03 * this.cd.baseFps;
            if (cd4.fastCheck.exists(-1547698176)) {
                var36 = true;
            } else {
                var166 = Math.ffloor(var158 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(-1547698176);
                if (get4 == null || !(var166 < get4.frames) || !false) {
                    if (var166 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var166;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(-1547698176, var166);
                            cd4.fastCheck.set(-1547698176, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var36 = false;
            }
            if (!var36) {
                var188 = this.dx + this.bdx;
                if (!((var188 < 0.0 ? -var188 : var188) >= 0.04)) {
                    var194 = this.dy + this.bdy;
                    var37 = (var194 < 0.0 ? -var194 : var194) >= 0.04;
                } else {
                    var37 = true;
                }
            } else {
                var37 = false;
            }
            if (var37) {
                fx3 = this._level.fx;
                if (this.spr != null) {
                    var202 = this.spr.x;
                } else {
                    var202 = (this.cx + this.xr) * 24.0;
                }
                var212 = var202 - this.dir * 13;
                if (this.spr != null) {
                    var215 = this.spr.y;
                } else {
                    var215 = (this.cy + this.yr) * 24.0;
                }
                fx3.bomberJetpackSmoke(this, var212, var215 - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1);
            }
        }
    }

    public function startFlight(): Void {
        this.onFront = true;
        super.setDepth(Const.DP_FOREGROUND);
        this.dx *= 0.2;
        this.dy *= 0.2;
        this.flightTime = 0.0;
        this.isFlying = true;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.frict = cast(this.flyInfos.props.frict, Float);
        this.flySkill.startCooldown(null);
    }

    public function stopFlight(safely: Bool): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1556086784);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.isFlying = false;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        this.fallStartY = (this.cy + this.yr) * 24.0;
        this.spr.get_anim().stopWithStateAnims();
        if (safely) {
            super.setAffectS(63, 3.0);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var var31: Float;
        var var9: Bool;
        var var11: Room;
        var var13: LevelMap;
        var var14: Room;
        var var40: LevelMap;
        var var45: Float;
        var var47: Float;
        var var55: Float;
        var var68: Float;
        if (!super.inDetectArea(e)) {
            var var5: Float = this.cx - e.cx;
            if ((var5 < 0.0 ? -var5 : var5) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var31 = this.cy - e.cy;
                var9 = (var31 < 0.0 ? -var31 : var31) >= 3.0;
            } else {
                var9 = false;
            }
        } else {
            var9 = true;
        }
        if (!var9) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var11 = var13.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        if (e._level == null) {
            var14 = null;
        } else {
            if (e._level == null) {
                var40 = null;
            } else {
                var40 = e._level.map;
            }
            var14 = var40.getRoomAt(e.cx, e.cy);
        }
        if (var11 == var14) {
            if (e == null) {
                var45 = 99999.0;
            } else {
                if (e == null) {
                    var47 = 99999.0;
                } else {
                    var55 = this.cx + this.xr - (e.cx + e.xr);
                    var68 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var47 = var55 * var55 + var68 * var68;
                }
                var45 = Math.sqrt(var47);
            }
        } else {
            return false;
        }
        return var45 <= 9.0;
    }

    public override function onStep(): Void {
        super.onStep();
    }

    public override function onLand(floors: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var35: LevelMap;
        var var109: Int;
        var cy2: Int;
        var var39: LevelMap;
        var var125: Int;
        var var128: Int;
        var var43: Bool;
        super.onLand(floors);
        if (this.onFront) {
            this.onFront = false;
            super.setDepth(Const.DP_ROOM_MAIN);
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.diveSkillInfos;
            super.enableRepelling();
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1556086784);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1119270, 11406091);
            super.lockAiS(inf.lockAiAfter);
            super.getOldSkill("skyDive").playHitSfx(null, null, false, 0.0, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("atkCIdle", null, null);
            var cd3: tool.Cooldown = this.cd;
            var var82: Float = Math.ffloor(0.22 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1553989632);
            if (get3 == null || !(var82 < get3.frames) || !false) {
                if (var82 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var82;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1553989632, var82);
                        cd3.fastCheck.set(-1553989632, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            var var106: Int = cast(inf.props.range, Int) + 1;
            for (ox in -cast(inf.props.range, Int)...var106) {
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var109 = this.cx + ox;
                cy2 = this.cy;
                if (!(var109 < 0 || var109 >= var35.wid || cy2 < 0 || cy2 >= var35.hei || var35.collisions[var109 + cy2 * var35.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    var125 = this.cx + ox;
                    var128 = this.cy + 1;
                    var43 = var125 < 0 || var125 >= var39.wid || var128 < 0 || var128 >= var39.hei || var39.collisions[var125 + var128 * var39.wid] & 1 != 0;
                } else {
                    var43 = false;
                }
                if (var43) {
                    this._level.fx.groundExplosion((this.cx + ox + 0.5) * 24.0, (this.cy + 1) * 24, 16711680, null);
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var71: Bool;
        var var12: LevelMap;
        var var18: Float;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var109: Bool;
        var aTarget5: Entity;
        var var116: Bool;
        var cd4: tool.Cooldown;
        var var299: Float;
        var var303: Bool;
        var var308: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var tcy: Int;
        var var332: LevelMap;
        var ceilY: Int;
        var var341: Int;
        var flyTo3: tool.CPoint;
        var cd5: tool.Cooldown;
        var var356: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var398: Bool;
        var var377: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var pf: Platform;
        var var401: LevelMap;
        var cx4: Int;
        var var405: LevelMap;
        var groundY: Int;
        var var59: Bool;
        var cd3: tool.Cooldown;
        var var122: Float;
        var var27: Bool;
        var var129: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var all: Array<h2d.col.IPoint>;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var item2: h2d.col.IPoint;
        var var164: LevelMap;
        var x2: Int;
        var y2: Int;
        var var39: LevelMap;
        var x3: Int;
        var var184: Int;
        var var199: Bool;
        var dhElementsCount2: Int;
        var item3: h2d.col.IPoint;
        var var230: Float;
        var x4: Int;
        var var233: Float;
        var y3: Int;
        var var46: Float;
        var var237: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var48: Float;
        var dhElementsCount3: Int;
        var var262: tool.DecisionHelper.DecisionElement;
        var t: h2d.col.IPoint;
        var flyTo2: tool.CPoint;
        var var273: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var294: Bool;
        var var437: LevelMap;
        var var440: LevelMap;
        var cx5: Int;
        var var445: Int;
        var yr2: Float;
        var var465: LevelMap;
        var var497: Bool;
        var var477: LevelMap;
        var var479: Int;
        var var480: Int;
        var aTarget6: Entity;
        var var508: Float;
        var var509: Float;
        var var515: Float;
        var var536: LevelMap;
        var var539: LevelMap;
        var cx6: Int;
        var var544: Int;
        var yr3: Float;
        var var564: LevelMap;
        var var596: Bool;
        var var576: LevelMap;
        var var578: Int;
        var var579: Int;
        var aTarget7: Entity;
        var var601: LevelMap;
        var var604: LevelMap;
        var cx7: Int;
        var var609: Int;
        var yr4: Float;
        var var629: LevelMap;
        var var663: Bool;
        var var643: LevelMap;
        var var645: Int;
        var var646: Int;
        var aTarget2: Entity;
        var var667: Bool;
        var aTarget8: Entity;
        var var681: Bool;
        if (this.cd.fastCheck.exists(-1556086784)) {
            return;
        }
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var71 = aTarget3.life > 0 && !aTarget3.destroyed;
        } else {
            var71 = false;
        }
        if (var71) {
            var aTargetCy: Int = this.aTarget.cy;
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var var17: Float = aTargetCy - var12.getCeilY(this.aTarget.cx, this.aTarget.cy, null, null);
            var18 = this.diveHei;
            if (var17 < var18) {
                cd2 = this.cd;
                var18 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0);
                var18 /= 1000.0;
                get2 = cd2.fastCheck.get(-1545601024);
                if (get2 == null || !(var18 < get2.frames) || !false) {
                    if (var18 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var18;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1545601024, var18);
                            cd2.fastCheck.set(-1545601024, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.targetUndercoverS += 0.03333333333333333;
            } else {
                if (!this.cd.fastCheck.exists(-1545601024)) {
                    this.targetUndercoverS = 0.0;
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(-1545601024)) {
                this.targetUndercoverS = 0.0;
            }
        }
        if (this.aTarget != null) {
            var aTarget4: Entity = this.aTarget;
            var109 = aTarget4.life > 0 && !aTarget4.destroyed;
        } else {
            var109 = false;
        }
        var targetIsUndercover: Bool = var109 && this.targetUndercoverS >= 0.6;
        if (this.isFlying) {
            if (this.aTarget != null) {
                aTarget5 = this.aTarget;
                var116 = !(aTarget5.life > 0 && !aTarget5.destroyed);
            } else {
                var116 = true;
            }
            if (!var116 && this.aTarget.canBeDetected()) {
                cd4 = this.cd;
                var299 = cast(this.flyInfos.props.tick, Float) * this.cd.baseFps;
                if (cd4.fastCheck.exists(-2038431744)) {
                    var303 = true;
                } else {
                    var308 = Math.ffloor(var299 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(-2038431744);
                    if (get4 == null || !(var308 < get4.frames) || !false) {
                        if (var308 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var308;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-2038431744, var308);
                                cd4.fastCheck.set(-2038431744, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var303 = false;
                }
                if (!var303) {
                    tcy = Std.int(this.aTarget.cy - this.diveHei);
                    if (this._level == null) {
                        var332 = null;
                    } else {
                        var332 = this._level.map;
                    }
                    ceilY = var332.getCeilY(this.aTarget.cx, this.aTarget.cy, null, null);
                    if (ceilY < tcy) {
                        var341 = tcy;
                    } else {
                        var341 = ceilY;
                    }
                    tcy = var341;
                    flyTo3 = this.flyTo;
                    flyTo3.cx = this.aTarget.cx;
                    flyTo3.cy = tcy;
                    cd5 = this.cd;
                    var356 = Math.ffloor((cast(this.flyInfos.props.tick, Float) + 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(-1543503872);
                    if (get5 == null || !(var356 < get5.frames) || !false) {
                        if (var356 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var356;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(-1543503872, var356);
                                cd5.fastCheck.set(-1543503872, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                }
                if (!targetIsUndercover && this.diveSkill.isReady() || !(3.0 >= super.distToGroundCase())) {
                    var398 = false;
                } else {
                    if (this._level == null) {
                        var377 = null;
                    } else {
                        var377 = this._level.map;
                    }
                    cx3 = this.cx;
                    cy3 = this.cy;
                    var398 = !(cx3 < 0 || cx3 >= var377.wid || cy3 < 0 || cy3 >= var377.hei || var377.collisions[cx3 + cy3 * var377.wid] & 1 != 0);
                }
                if (var398) {
                    pf = this.aTarget.get_pf();
                    if (this._level == null) {
                        var401 = null;
                    } else {
                        var401 = this._level.map;
                    }
                    cx4 = this.cx;
                    if (this._level == null) {
                        var405 = null;
                    } else {
                        var405 = this._level.map;
                    }
                    groundY = var405.getGroundY(this.cx, this.cy);
                    var59 = pf == var401.platformGrid[cx4 + groundY * var401.wid];
                } else {
                    var59 = false;
                }
                if (var59) {
                    this.stopFlight(true);
                }
            } else {
                cd3 = this.cd;
                var122 = 5.0 * this.cd.baseFps;
                if (cd3.fastCheck.exists(-2030043136)) {
                    var27 = true;
                } else {
                    var129 = Math.ffloor(var122 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(-2030043136);
                    if (get3 == null || !(var129 < get3.frames) || !false) {
                        if (var129 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var129;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-2030043136, var129);
                                cd3.fastCheck.set(-2030043136, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var27 = false;
                }
                if (!var27) {
                    all = Bresenham.getDisc(this.cx, this.cy, 12);
                    dh = new tool.DecisionHelper((cast all : Array<Dynamic>));
                    dhElementsCount = dh.elementsCount;
                    for (var154 in 0...dhElementsCount) {
                        if (!dh.all[var154].out) {
                            item2 = dh.all[var154].item;
                            if (this._level == null) {
                                var164 = null;
                            } else {
                                var164 = this._level.map;
                            }
                            x2 = item2.x;
                            y2 = item2.y;
                            if (!(x2 < 0 || x2 >= var164.wid || y2 < 0 || y2 >= var164.hei || var164.collisions[x2 + y2 * var164.wid] & 1 != 0)) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                x3 = item2.x;
                                var184 = item2.y + 1;
                                var199 = !(x3 < 0 || x3 >= var39.wid || var184 < 0 || var184 >= var39.hei || var39.collisions[x3 + var184 * var39.wid] & 1 != 0);
                            } else {
                                var199 = true;
                            }
                        } else {
                            var199 = false;
                        }
                        if (var199) {
                            dh.all[var154].out = true;
                        }
                    }
                    dhElementsCount2 = dh.elementsCount;
                    for (var208 in 0...dhElementsCount2) {
                        if (!dh.all[var208].out) {
                            item3 = dh.all[var208].item;
                            var18 = this.cx;
                            var18 += this.xr;
                            var230 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                            x4 = item3.x;
                            var233 = item3.x + 0.5;
                            y3 = item3.y;
                            var46 = item3.y;
                            var46 += 0.5;
                            var237 = dh.all[var208];
                            score2 = var237.score;
                            var48 = Math.sqrt((var18 - var233) * (var18 - var233) + (var230 - var46) * (var230 - var46));
                            var48 = -var48;
                            var237.score = score2 + var48;
                        }
                    }
                    dhElementsCount3 = dh.elementsCount;
                    for (var246 in 0...dhElementsCount3) {
                        if (!dh.all[var246].out) {
                            dh.all[var246].item;
                            var262 = dh.all[var246];
                            var18 = var262.score;
                            var262.score += Math.random() * 4.0;
                        }
                    }
                    t = dh.getBest();
                    if (t != null) {
                        flyTo2 = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    }
                }
                if (super.distToGroundCase() <= 2.0) {
                    if (this._level == null) {
                        var273 = null;
                    } else {
                        var273 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    var294 = !(cx2 < 0 || cx2 >= var273.wid || cy2 < 0 || cy2 >= var273.hei || var273.collisions[cx2 + cy2 * var273.wid] & 1 != 0);
                } else {
                    var294 = false;
                }
                if (var294) {
                    this.stopFlight(true);
                }
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592) && !this.cd.fastCheck.exists(-1541406720)) {
                if (this.affects[15].length <= 0) {
                    if (this._level != null) {
                        if (this._level == null) {
                            var437 = null;
                        } else {
                            var437 = this._level.map;
                        }
                        if (var437 != null) {
                            if (this._level == null) {
                                var440 = null;
                            } else {
                                var440 = this._level.map;
                            }
                            cx5 = this.cx;
                            var445 = this.cy + 1;
                            if (cx5 < 0 || cx5 >= var440.wid || var445 < 0 || var445 >= var440.hei || var440.collisions[cx5 + var445 * var440.wid] & 1 != 0) {
                                yr2 = this.yr;
                                if (this._level == null) {
                                    var465 = null;
                                } else {
                                    var465 = this._level.map;
                                }
                                var18 = var465.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr2 >= var18 && this.dy == 0.0) {
                                    var497 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var477 = null;
                                        } else {
                                            var477 = this._level.map;
                                        }
                                        var479 = this.cx;
                                        var480 = this.cy;
                                        var497 = var479 >= 0 && var479 < var477.wid && var480 >= 0 && var480 < var477.hei && var477.collisions[var479 + var480 * var477.wid] & 512 != 0;
                                    } else {
                                        var497 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var477 = null;
                                    } else {
                                        var477 = this._level.map;
                                    }
                                    var479 = this.cx;
                                    var480 = this.cy;
                                    var497 = var479 >= 0 && var479 < var477.wid && var480 >= 0 && var480 < var477.hei && var477.collisions[var479 + var480 * var477.wid] & 512 != 0;
                                } else {
                                    var497 = false;
                                }
                            }
                        } else {
                            var497 = false;
                        }
                    } else {
                        var497 = false;
                    }
                    if (!var497 && super.distToGroundCase() >= 4.0) {
                        this.dy *= 0.7;
                        this.flySkill.prepare(0);
                    }
                    aTarget6 = this.aTarget;
                    if (aTarget6 == null) {
                        var508 = 99999.0;
                    } else {
                        if (aTarget6 == null) {
                            var509 = 99999.0;
                        } else {
                            var515 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                            var509 = var515 * var515 + var48 * var48;
                        }
                        var508 = Math.sqrt(var509);
                    }
                    var46 = cast(this.flyInfos.props.max, Int);
                    if (var46 >= var508 && this.aTarget.canBeDetected()) {
                        if (this._level != null) {
                            if (this._level == null) {
                                var536 = null;
                            } else {
                                var536 = this._level.map;
                            }
                            if (var536 != null) {
                                if (this._level == null) {
                                    var539 = null;
                                } else {
                                    var539 = this._level.map;
                                }
                                cx6 = this.cx;
                                var544 = this.cy + 1;
                                if (cx6 < 0 || cx6 >= var539.wid || var544 < 0 || var544 >= var539.hei || var539.collisions[cx6 + var544 * var539.wid] & 1 != 0) {
                                    yr3 = this.yr;
                                    if (this._level == null) {
                                        var564 = null;
                                    } else {
                                        var564 = this._level.map;
                                    }
                                    var46 = var564.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                    if (yr3 >= var46 && this.dy == 0.0) {
                                        var596 = true;
                                    } else {
                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                            if (this._level == null) {
                                                var576 = null;
                                            } else {
                                                var576 = this._level.map;
                                            }
                                            var578 = this.cx;
                                            var579 = this.cy;
                                            var596 = var578 >= 0 && var578 < var576.wid && var579 >= 0 && var579 < var576.hei && var576.collisions[var578 + var579 * var576.wid] & 512 != 0;
                                        } else {
                                            var596 = false;
                                        }
                                    }
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var576 = null;
                                        } else {
                                            var576 = this._level.map;
                                        }
                                        var578 = this.cx;
                                        var579 = this.cy;
                                        var596 = var578 >= 0 && var578 < var576.wid && var579 >= 0 && var579 < var576.hei && var576.collisions[var578 + var579 * var576.wid] & 512 != 0;
                                    } else {
                                        var596 = false;
                                    }
                                }
                            } else {
                                var596 = false;
                            }
                        } else {
                            var596 = false;
                        }
                        if (var596 && this.aTarget != null) {
                            aTarget7 = this.aTarget;
                            if (aTarget7._level != null) {
                                if (aTarget7._level == null) {
                                    var601 = null;
                                } else {
                                    var601 = aTarget7._level.map;
                                }
                                if (var601 != null) {
                                    if (aTarget7._level == null) {
                                        var604 = null;
                                    } else {
                                        var604 = aTarget7._level.map;
                                    }
                                    cx7 = aTarget7.cx;
                                    var609 = aTarget7.cy + 1;
                                    if (cx7 < 0 || cx7 >= var604.wid || var609 < 0 || var609 >= var604.hei || var604.collisions[cx7 + var609 * var604.wid] & 1 != 0) {
                                        yr4 = aTarget7.yr;
                                        if (aTarget7._level == null) {
                                            var629 = null;
                                        } else {
                                            var629 = aTarget7._level.map;
                                        }
                                        var48 = var629.getGroundYr(aTarget7.cx, aTarget7.cy, aTarget7.xr, aTarget7.yr);
                                        if (yr4 >= var48 && aTarget7.dy == 0.0) {
                                            var663 = true;
                                        } else {
                                            if (!aTarget7.ignoreSlopes && Math.abs(aTarget7.dy) < 0.1) {
                                                if (aTarget7._level == null) {
                                                    var643 = null;
                                                } else {
                                                    var643 = aTarget7._level.map;
                                                }
                                                var645 = aTarget7.cx;
                                                var646 = aTarget7.cy;
                                                var663 = var645 >= 0 && var645 < var643.wid && var646 >= 0 && var646 < var643.hei && var643.collisions[var645 + var646 * var643.wid] & 512 != 0;
                                            } else {
                                                var663 = false;
                                            }
                                        }
                                    } else {
                                        if (!aTarget7.ignoreSlopes && Math.abs(aTarget7.dy) < 0.1) {
                                            if (aTarget7._level == null) {
                                                var643 = null;
                                            } else {
                                                var643 = aTarget7._level.map;
                                            }
                                            var645 = aTarget7.cx;
                                            var646 = aTarget7.cy;
                                            var663 = var645 >= 0 && var645 < var643.wid && var646 >= 0 && var646 < var643.hei && var643.collisions[var645 + var646 * var643.wid] & 512 != 0;
                                        } else {
                                            var663 = false;
                                        }
                                    }
                                } else {
                                    var663 = false;
                                }
                            } else {
                                var663 = false;
                            }
                            if (!var663) {
                                aTarget2 = this.aTarget;
                                var667 = aTarget2.collisionMode == CollisionMode.Ladder || aTarget2.collisionMode == CollisionMode.WallGrab;
                            } else {
                                var667 = true;
                            }
                        } else {
                            var667 = false;
                        }
                        if (var667 && this.aTarget.get_pf() != super.get_pf()) {
                            this.flySkill.prepare(100);
                        }
                        if (!targetIsUndercover && this.aTarget != null) {
                            aTarget8 = this.aTarget;
                            var681 = aTarget8.life > 0 && !aTarget8.destroyed;
                        } else {
                            var681 = false;
                        }
                        if (var681 && this.diveSkill.isReady()) {
                            if (!super.moveBlocked()) {
                                super.lookAt(this.aTarget);
                            }
                            this.flySkill.prepare(-100);
                        }
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var76: tool.Team;
        var e1: Entity;
        var diveSkillArea2: tool.Area;
        var var88: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var95: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var104: Float;
        var e1Radius: Float;
        var var106: Float;
        var widPx2: Float;
        var var117: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var124: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var135: Float;
        var e1Radius2: Float;
        var var137: Float;
        var widPx3: Float;
        var var29: Bool;
        var var148: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var163: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var176: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var187: Float;
        var e1Hei: Float;
        var var191: Float;
        var e1Hei2: Float;
        var var195: Float;
        var widPx4: Float;
        var var32: Bool;
        var var207: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var223: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var236: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var247: Float;
        var e1Hei3: Float;
        var var251: Float;
        var e1Hei4: Float;
        var var255: Float;
        var widPx5: Float;
        var var85: Bool;
        var var269: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var276: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var287: Float;
        var e1Radius3: Float;
        var var289: Float;
        var widPx6: Float;
        var var295: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var302: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var313: Float;
        var e1Radius4: Float;
        var var315: Float;
        var widPx7: Float;
        var var320: Bool;
        var var322: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var338: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var351: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var362: Float;
        var e1Hei5: Float;
        var var366: Float;
        var e1Hei6: Float;
        var var370: Float;
        var heiPx2: Float;
        var var375: Bool;
        var var377: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var393: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var406: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var417: Float;
        var e1Hei7: Float;
        var var421: Float;
        var e1Hei8: Float;
        var var425: Float;
        var heiPx3: Float;
        var var435: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var440: Float;
        var relativeTo27: Entity;
        var var451: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var465: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var479: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var493: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var499: Float;
        var e1Hei9: Float;
        var var503: Float;
        var widPx8: Float;
        var var516: Float;
        var e1Radius5: Float;
        var var518: Float;
        var widPx9: Float;
        var var520: Float;
        var e1Radius6: Float;
        var var531: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var536: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var550: Float;
        var widPx10: Float;
        var var554: Float;
        var e1Radius7: Float;
        var var561: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var566: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var578: Float;
        var widPx11: Float;
        var var584: Float;
        var e1Radius8: Float;
        var var589: Bool;
        var var592: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var606: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var620: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var634: Float;
        var e1Hei10: Float;
        var var638: Float;
        var heiPx4: Float;
        var var642: Float;
        var e1Radius9: Float;
        var var647: Bool;
        var var650: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var664: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var678: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var692: Float;
        var e1Hei11: Float;
        var var696: Float;
        var heiPx5: Float;
        var var700: Float;
        var e1Radius10: Float;
        var diveSkillInfos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var a: tool.atk.AttackData;
        var e1Cd: tool.Cooldown;
        var var721: Int;
        var var724: Int;
        var e1Cd2: tool.Cooldown;
        var var731: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var757: Float;
        var var765: Float;
        var var769: Float;
        var var774: Float;
        var a1: Float;
        var var839: Float;
        var var846: Float;
        var var851: Float;
        var var855: Float;
        var cd3: tool.Cooldown;
        var var873: Float;
        var var877: Bool;
        var var882: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var915: Int;
        var aTarget2: Entity;
        var aTarget3: Entity;
        var var933: Float;
        var var935: Float;
        var var945: Float;
        var var960: Float;
        var var966: Bool;
        var cdInst4: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.isFlying && (super.isUnconscious() || super.moveBlocked())) {
            this.stopFlight(false);
        }
        if (super.isUnconscious()) {
            var cd2: tool.Cooldown = this.cd;
            var var53: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1541406720);
            if (get2 == null || !(var53 < get2.frames) || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(-1541406720, var53);
                        cd2.fastCheck.set(-1541406720, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            this.dy += cast(super.getOldSkillInfos("skyDive").props.speed, Float) * super.getMoveSpeedMul();
            if (this._team == null) {
                e = null;
            } else {
                var76 = this._team;
                e = var76.opponentsIterator.reset(var76);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed) {
                    diveSkillArea2 = this.diveSkillArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (diveSkillArea2.isCircle) {
                                if (diveSkillArea2.relativeTo == null) {
                                    var88 = diveSkillArea2.x;
                                } else {
                                    relativeTo3 = diveSkillArea2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var95 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = diveSkillArea2.relativeTo;
                                    var88 = var95 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var104 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var106 = var104 - e1.radius;
                                widPx2 = diveSkillArea2.widPx;
                                if (var88 >= var106 - diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var117 = diveSkillArea2.x;
                                    } else {
                                        relativeTo4 = diveSkillArea2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var124 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = diveSkillArea2.relativeTo;
                                        var117 = var124 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var135 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var137 = var135 + e1.radius;
                                    widPx3 = diveSkillArea2.widPx;
                                    var29 = var117 < var137 + diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var29 = false;
                                }
                                if (var29) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var148 = diveSkillArea2.y;
                                    } else {
                                        relativeTo6 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = diveSkillArea2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var163 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = diveSkillArea2.relativeTo;
                                            var148 = var163 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo9 = diveSkillArea2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var176 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var148 = var176 - relativeTo9.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var187 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var191 = var187 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var195 = var191 - e1.hei * 0.5;
                                    widPx4 = diveSkillArea2.widPx;
                                    var32 = var148 >= var195 - diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var32 = false;
                                }
                                if (var32) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var207 = diveSkillArea2.y;
                                    } else {
                                        relativeTo10 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = diveSkillArea2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var223 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = diveSkillArea2.relativeTo;
                                            var207 = var223 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo13 = diveSkillArea2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var236 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var207 = var236 - relativeTo13.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var247 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var251 = var247 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var255 = var251 + e1.hei * 0.5;
                                    widPx5 = diveSkillArea2.widPx;
                                    var85 = var207 < var255 + diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var85 = false;
                                }
                            } else {
                                if (diveSkillArea2.relativeTo == null) {
                                    var269 = diveSkillArea2.x;
                                } else {
                                    relativeTo14 = diveSkillArea2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var276 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = diveSkillArea2.relativeTo;
                                    var269 = var276 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var287 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var289 = var287 - e1.radius;
                                widPx6 = diveSkillArea2.widPx;
                                if (var269 >= var289 - diveSkillArea2.widPx * 0.5) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var295 = diveSkillArea2.x;
                                    } else {
                                        relativeTo16 = diveSkillArea2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var302 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = diveSkillArea2.relativeTo;
                                        var295 = var302 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var313 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var315 = var313 + e1.radius;
                                    widPx7 = diveSkillArea2.widPx;
                                    var320 = var295 < var315 + diveSkillArea2.widPx * 0.5;
                                } else {
                                    var320 = false;
                                }
                                if (var320) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var322 = diveSkillArea2.y;
                                    } else {
                                        relativeTo18 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = diveSkillArea2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var338 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = diveSkillArea2.relativeTo;
                                            var322 = var338 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo21 = diveSkillArea2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var351 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var322 = var351 - relativeTo21.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var362 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var366 = var362 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var370 = var366 - e1.hei * 0.5;
                                    heiPx2 = diveSkillArea2.heiPx;
                                    var375 = var322 >= var370 - diveSkillArea2.heiPx * 0.5;
                                } else {
                                    var375 = false;
                                }
                                if (var375) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var377 = diveSkillArea2.y;
                                    } else {
                                        relativeTo22 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = diveSkillArea2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var393 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = diveSkillArea2.relativeTo;
                                            var377 = var393 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo25 = diveSkillArea2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var406 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var377 = var406 - relativeTo25.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var417 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var421 = var417 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var425 = var421 + e1.hei * 0.5;
                                    heiPx3 = diveSkillArea2.heiPx;
                                    var85 = var377 < var425 + diveSkillArea2.heiPx * 0.5;
                                } else {
                                    var85 = false;
                                }
                            }
                        } else {
                            if (diveSkillArea2.isCircle) {
                                if (diveSkillArea2.relativeTo == null) {
                                    var435 = diveSkillArea2.x;
                                } else {
                                    relativeTo26 = diveSkillArea2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var440 = cx11 + relativeTo26.xr;
                                    relativeTo27 = diveSkillArea2.relativeTo;
                                    var435 = var440 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                if (diveSkillArea2.relativeTo == null) {
                                    var451 = diveSkillArea2.y;
                                } else {
                                    relativeTo28 = diveSkillArea2.relativeTo;
                                    if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = diveSkillArea2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var465 = cy19 + relativeTo29.yr;
                                        relativeTo30 = diveSkillArea2.relativeTo;
                                        var451 = var465 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                    } else {
                                        relativeTo31 = diveSkillArea2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var479 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var451 = var479 * 24.0 - relativeTo31.hei * 0.5 + diveSkillArea2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var493 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var499 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var503 = var499 - e1.hei * 0.5;
                                widPx8 = diveSkillArea2.widPx;
                                var516 = diveSkillArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var518 = var516 + e1.radius;
                                widPx9 = diveSkillArea2.widPx;
                                var520 = diveSkillArea2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var85 = (var435 - var493) * (var435 - var493) + (var451 - var503) * (var451 - var503) <= var518 * (var520 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (diveSkillArea2.relativeTo == null) {
                                    var531 = diveSkillArea2.x;
                                } else {
                                    relativeTo32 = diveSkillArea2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var536 = cx13 + relativeTo32.xr;
                                    relativeTo33 = diveSkillArea2.relativeTo;
                                    var531 = var536 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var550 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = diveSkillArea2.widPx;
                                var554 = var531 - diveSkillArea2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var550 >= var554 - e1.radius * 0.75) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var561 = diveSkillArea2.x;
                                    } else {
                                        relativeTo34 = diveSkillArea2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var566 = cx15 + relativeTo34.xr;
                                        relativeTo35 = diveSkillArea2.relativeTo;
                                        var561 = var566 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var578 = e1Cx14 + e1.xr;
                                    widPx11 = diveSkillArea2.widPx;
                                    var584 = var561 + diveSkillArea2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var589 = var578 * 24.0 < var584 + e1.radius * 0.75;
                                } else {
                                    var589 = false;
                                }
                                if (var589) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var592 = diveSkillArea2.y;
                                    } else {
                                        relativeTo36 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = diveSkillArea2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var606 = cy23 + relativeTo37.yr;
                                            relativeTo38 = diveSkillArea2.relativeTo;
                                            var592 = var606 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo39 = diveSkillArea2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var620 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var592 = var620 * 24.0 - relativeTo39.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var634 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var638 = var634 - e1.hei * 0.5;
                                    heiPx4 = diveSkillArea2.heiPx;
                                    var642 = var592 - diveSkillArea2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var647 = var638 >= var642 - e1.radius * 0.75;
                                } else {
                                    var647 = false;
                                }
                                if (var647) {
                                    if (diveSkillArea2.relativeTo == null) {
                                        var650 = diveSkillArea2.y;
                                    } else {
                                        relativeTo40 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = diveSkillArea2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var664 = cy27 + relativeTo41.yr;
                                            relativeTo42 = diveSkillArea2.relativeTo;
                                            var650 = var664 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            relativeTo43 = diveSkillArea2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var678 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var650 = var678 * 24.0 - relativeTo43.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var692 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var696 = var692 - e1.hei * 0.5;
                                    heiPx5 = diveSkillArea2.heiPx;
                                    var700 = var650 + diveSkillArea2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var85 = var696 < var700 + e1.radius * 0.75;
                                } else {
                                    var85 = false;
                                }
                            }
                        }
                    } else {
                        var85 = false;
                    }
                } else {
                    var85 = false;
                }
                if (var85 && !e1.cd.fastCheck.exists(-1539309568 | (this.__uid & 2097151))) {
                    diveSkillInfos2 = this.diveSkillInfos;
                    a = tool.atk.AttackUtils.createFromMob(this, this.diveSkillInfos.power, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        e1Cd = e1.cd;
                        var721 = this.__uid;
                        var724 = -1539309568 | (this.__uid & 2097151);
                        e1Cd2 = e1.cd;
                        var731 = Math.ffloor(e1.cd.baseFps * 1000.0) / 1000.0;
                        fastCheck2 = e1Cd.fastCheck;
                        get3 = e1Cd.fastCheck.get(var724);
                        if (get3 != null && var731 < get3.frames && false) {
                            continue;
                        }
                        if (var731 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cdList2 = cast e1Cd.cdList;
                                e1Cd.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var731;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(var724, var731);
                                fastCheck3 = e1Cd.fastCheck;
                                e1Cd.fastCheck.set(var724, cdInst2);
                                e1Cd.cdList.push(cdInst2);
                            }
                        }
                    }
                }
            }
        }
        if (this.isFlying) {
            if (!super.aiLocked() && !super.moveBlocked() && !super.hasSkillCharging()) {
                super.disableRepellingForS(0.3, true);
                var757 = this.cx + this.xr;
                var765 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var769 = this.flyTo.cx + 0.5;
                var774 = this.flyTo.cy + 0.5;
                if (Math.sqrt((var757 - var769) * (var757 - var769) + (var765 - var774) * (var765 - var774)) > 0.3) {
                    a1 = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    this.dy += Math.sin(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    var839 = this.cx + this.xr;
                    var846 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var851 = this.flyTo.cx + 0.5;
                    var855 = this.flyTo.cy + 0.5;
                    if (Math.sqrt((var839 - var851) * (var839 - var851) + (var846 - var855) * (var846 - var855)) < 0.7) {
                        this.dx *= 0.7;
                        this.dy *= 0.7;
                    }
                }
                cd3 = this.cd;
                var873 = 0.2 * this.cd.baseFps;
                if (cd3.fastCheck.exists(-2023751680)) {
                    var877 = true;
                } else {
                    var882 = Math.ffloor(var873 * 1000.0) / 1000.0;
                    get4 = cd3.fastCheck.get(-2023751680);
                    if (get4 == null || !(var882 < get4.frames) || !false) {
                        if (var882 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd3.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd3.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var882;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-2023751680, var882);
                                cd3.fastCheck.set(-2023751680, cdInst3);
                                cd3.cdList.push(cdInst3);
                            }
                        }
                    }
                    var877 = false;
                }
                if (!var877) {
                    if (this.aTarget == null) {
                        var915 = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                    } else {
                        aTarget2 = this.aTarget;
                        if (aTarget2 == null) {
                            var915 = this.dir;
                        } else {
                            var915 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                    }
                    super.setDirDelayed(var915);
                }
            }
            if (this.aTarget != null) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var933 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var935 = 99999.0;
                    } else {
                        var945 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var960 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var935 = var945 * var945 + var960 * var960;
                    }
                    var933 = Math.sqrt(var935);
                }
                var966 = var933 <= 22.0;
            } else {
                var966 = false;
            }
            if (var966) {
                super.addThreat(this.aTarget, 5.0);
            }
            if (this.affects[15].length > 0) {
                this.stopFlight(false);
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var987: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(316669952);
        if (get5 == null || !(var987 < get5.frames) || !false) {
            if (var987 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd4.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd4.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var987;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(316669952, var987);
                    cd4.fastCheck.set(316669952, cdInst4);
                    cd4.cdList.push(cdInst4);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bomber.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Bomber.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isFlying ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.flyTo);
        var diveHei2: Float = this.diveHei;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), diveHei2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, diveHei2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var targetUndercoverS2: Float = this.targetUndercoverS;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), targetUndercoverS2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, targetUndercoverS2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isFlying");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("flyTo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("diveHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("targetUndercoverS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Bomber.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.flightTime = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isFlying = __ctx.input.get(__ctx.inPos++) != 0;
        this.flyTo = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.diveHei = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.targetUndercoverS = float2;
    }

    public static function __anon_27540(_arg: __ClosureCtx_12465, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_12465.Ctx(_, __param): __param; }).bump((switch (_arg) { case __ClosureCtx_12465.Ctx(_, __param): __param; }).dir * cast((switch (_arg) { case __ClosureCtx_12465.Ctx(__param, _): __param; }).props.bump, Float), 0.0, null);
    }

    public static function __anon_27543(arg0: __ClosureCtx_12468): Void {
        var loop2: AnimManager = (switch (arg0) { case __ClosureCtx_12468.Ctx(__param, _, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12468.Ctx(_, __param, _, _, _): __param; }).chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12468.Ctx(_, __param, _, _, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12468.Ctx(_, _, __param, _, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var aTargetCy: Int = (switch (arg0) { case __ClosureCtx_12468.Ctx(__param, _, _, _, _): __param; }).aTarget.cy;
        var var25: Array<Int> = (switch (arg0) { case __ClosureCtx_12468.Ctx(_, _, _, __param, _): __param; });
        var25[0] = (switch (arg0) { case __ClosureCtx_12468.Ctx(__param, _, _, _, _): __param; }).aTarget.cx;
        var var46: Array<Int> = (switch (arg0) { case __ClosureCtx_12468.Ctx(_, _, _, _, __param): __param; });
        var46[0] = aTargetCy;
    }

    public static function __anon_27544(arg0: __ClosureCtx_12470): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12470.Ctx(__param, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12470.Ctx(_, __param, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12470.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12470.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_27545(arg0: __ClosureCtx_12474, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade((switch (arg0) { case __ClosureCtx_12474.Ctx(__param, _, _, _): __param; }));
        g.init();
        var gCd: tool.Cooldown = g.cd;
        var var29: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).props.triggerDelay, Float) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
        if (get2 == null || !(var29 < get2.frames) || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var29);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        g.cancelVelocities();
        g.throwUsingFakePhysics((switch (arg0) { case __ClosureCtx_12474.Ctx(_, _, __param, _): __param; })[0], (switch (arg0) { case __ClosureCtx_12474.Ctx(_, _, _, __param): __param; })[0]);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var82: Float;
        var var90: Float;
        var var102: Float;
        var var108: Float;
        var var116: Float;
        var var28: Bool;
        var var130: Int;
        var var136: Float;
        var var155: Float;
        var var46: String;
        var var41: Array<Float>;
        var var172: Float;
        var var181: Float;
        var var186: Float;
        var var199: Float;
        var var212: Float;
        var var230: Float;
        var var246: Float;
        var var254: Float;
        var var289: Float;
        var var291: Float;
        var var303: Float;
        var var319: Float;
        var var326: Float;
        var var328: Bool;
        var r: Float = (switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(0.5, 0.5, 0.3);
        if ((switch (arg0) { case __ClosureCtx_12474.Ctx(__param, _, _, _): __param; })._team == null) {
            e = null;
        } else {
            var var76: tool.Team = (switch (arg0) { case __ClosureCtx_12474.Ctx(__param, _, _, _): __param; })._team;
            e = var76.opponentsIterator.reset(var76);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var82 = 99999.0;
                } else {
                    var90 = (g.cx + g.xr) * 24.0;
                    var102 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var108 = (e1.cx + e1.xr) * 24.0;
                    var116 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var82 = (var90 - var108) * (var90 - var108) + (var102 - var116) * (var102 - var116);
                }
                var28 = var82 <= r * r;
            } else {
                var28 = false;
            }
            if (var28) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_12474.Ctx(__param, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var130 = g.dir;
                    } else {
                        var136 = g.cx + g.xr;
                        var130 = ((e1.cx + e1.xr) * 24.0 < var136 * 24.0 ? -1 : 1);
                    }
                    e1.bump(var130 * 0.3, -0.2, null);
                }
            }
        }
        var radius2: Float = (switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).radius;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).power;
        if (power2 == null) {
            var155 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var155 = cast(power2, Float);
                case TBool:
                    var155 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var155 = 0.0;
                        } else {
                            if (power2 == null) {
                                var46 = null;
                            } else {
                                var46 = Std.string(power2);
                            }
                            var155 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                        }
                    } else {
                        var41 = power2;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var172 = var41[0];
                                if (null == null) {
                                    var181 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var186 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var186;
                                    var181 = 0.9 + ((Std.int(var186) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var199 = var172 * var181;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var212 = Std.int((var199 > 0.0 ? var199 + 0.5 : (var199 < 0.0 ? var199 - 0.5 : 0.0)));
                                } else {
                                    var212 = var199;
                                }
                                var155 = var212;
                            } else {
                                var155 = var41[0];
                            }
                        } else {
                            if (false) {
                                var155 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var230 = var41[0];
                                    var155 = var230 + Math.random() * (var41[1] - var230);
                                } else {
                                    var246 = var41[0];
                                    var254 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var254;
                                    var155 = var246 + ((Std.int(var254) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var246);
                                }
                            }
                        }
                    }
                default:
                    var155 = 0.0;
            }
        }
        if (!(0.0 >= var155) && g._level != null) {
            for (var21 in g._level.listCurrentQuadElements) {
                if (var21 == null) {
                    var289 = 99999.0;
                } else {
                    if (var21 == null) {
                        var291 = 99999.0;
                    } else {
                        var303 = g.cx + g.xr - (var21.cx + var21.xr);
                        var319 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var291 = var303 * var303 + var319 * var319;
                    }
                    var289 = Math.sqrt(var291);
                }
                if (var289 < radius2) {
                    var326 = var155 * g.getIntensityFromDist(var21, radius2);
                    if (var326 <= 0.0) {
                        continue;
                    }
                    var328 = true;
                    if (g.parent != null) {
                        var328 = Std.is(g.parent, en.Hero);
                    }
                    if (var328) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var326, null, var21);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var326, null, var21);
                    }
                }
            }
        }
        return;
    };
    }

    public static function __anon_27554(arg0: __ClosureCtx_12482, inf: Float): Void {
        var var48: Int;
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).startFlight();
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; })._level.fx.flightStartJump(((switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).yr) * 24.0, 5674665);
        var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).aTarget;
        var var47: en.mob.Bomber = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; });
        if (aTarget2 == null) {
            var48 = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var54: Float = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).xr;
            var48 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var54 * 24.0 ? -1 : 1);
        }
        var47.bump(var48 * (cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, _, __param): __param; }).data, Int) : Int) / 100.0 * cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).props.bump, Float) * 0.4, -cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).props.bump, Float), null);
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).lockAiAfter);
        (switch (arg0) { case __ClosureCtx_12482.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var e: Event = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; })._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_bomber_fly.wav", hxd.res.Sound) : hxd.res.Sound), (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }), null, null, null);
        e.holdWhile(function(): Bool {
        if ((switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).isFlying) {
            var life2: Int = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).life;
            if (life2 > 0) {
                return !(switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.0, null);
    }
}
