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
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (!onSlope && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return !this.isFlying;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (onSlope) {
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
            var var28: Int;
            var var29: Int;
            var var30: Int;
            var var15: LevelMap;
            var var40: SpotFlags;
            var var225: Int;
            var var44: Bool;
            var var336: Int;
            var var349: Int;
            var var351: Int;
            var var354: Int;
            var var48: Int;
            var var49: Int;
            var wid2: Int;
            var var383: Bool;
            var wid3: Int;
            var wid4: Int;
            var var465: Int;
            var var480: LevelMap;
            var wid5: Int;
            var wid6: Int;
            var wid7: Int;
            var var588: Int;
            var var598: Int;
            var var600: Int;
            var var60: ((Int, Int) -> Bool);
            var var605: Int;
            var var608: Int;
            var var611: Bool;
            var var615: Int;
            var var625: Int;
            var var626: Bool;
            var var639: Int;
            var var643: Int;
            var var88: Bool;
            if (!this.isFlying && this.aTarget != null) {
                var arg0ATarget: Entity = this.aTarget;
                var var12: Bool;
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
                if (Std.is(arg0ATarget, en.inter.Door) || Std.is(arg0ATarget, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = arg0ATarget.cx;
                    var tr0_eCy: Int = arg0ATarget.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    var88 = this.sightCheckCase(arg0ATarget.cx - 1, arg0ATarget.cy, (null : Null<Int>)) || this.sightCheckCase(arg0ATarget.cx + 1, arg0ATarget.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((arg0ATarget.cx + arg0ATarget.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5) / 24.0);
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
                            var88 = false;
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
                            var88 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var88 = false;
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
                            var88 = tr0_var626;
                        }
                    }
                }
            } else {
                var88 = false;
            }
            var var649: LevelMap;
            if (var88) {
                if (this._level == null) {
                    var649 = null;
                } else {
                    var649 = this._level.map;
                }
                var aTargetCx: Int = this.aTarget.cx;
                var aTargetCy: Int = this.aTarget.cy;
                return !(var649.hasColl(aTargetCx, aTargetCy));}
            return false;
        };
        atk.addFrontRect(inf.radius, 1.5, 0.75, null, null);
        atk.dynOnChargeStart = () -> {
            var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            return;
        };
        atk.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            atk.playReleaseSfx(null, null);
            return;
        };
        atk.dynOnExecute = function(__lam0: Float): Void {
            this.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bomb");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.canUse = () -> !this.isFlying;
        atk1.addFrontRect((cast(inf1.props.range, Int) : Int) * 2, 3.0, inf1.props.distance, null, null);
        var var27:Array<Int>;var var25:Array<Int>=[];var27=[];
        var id = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        var27[0] = 0;
        var25[0] = 0;
        atk1.dynOnChargeStart=function():Void {    var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            atk1.playChargeSfx(null, null);var y=this.aTarget.cy; var27[0]=this.aTarget.cx;var25[0]=y;};
        atk1.dynOnAttackAnim = function(): Void {
            var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
        };
        atk1.dynOnExecute = function(inf: Float): Void {
            var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g.init();
            var gCd: tool.Cooldown = g.cd;
            gCd._setF(369098752, cast(inf1.props.triggerDelay, Float) * g.cd.baseFps, false);
            g.cancelVelocities();
            g.throwUsingFakePhysics(var27[0], var25[0]);
            g.onTrigger = () -> {
                var e: tool.Team.TeamIterator;
                var var116: Float;
                var var28: Bool;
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
                var r: Float = inf1.radius * 24.0;
                g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
                g._level.viewport.shakeS(0.5, 0.5, 0.3);
                if (this._team == null) {
                    e = null;
                } else {
                    var var76: tool.Team = this._team;
                    e = var76.opponentsIterator.reset(var76);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    if (e1.canBeHitBy(g)) {
                        var var82: Float;
                        if (e1 == null) {
                            var82 = 99999.0;
                        } else {
                            var var90: Float = (g.cx + g.xr) * 24.0;
                            var var102: Float = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                            var var108: Float = (e1.cx + e1.xr) * 24.0;
                            var var116 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var82 = (var90 - var108) * (var90 - var108) + (var102 - var116) * (var102 - var116);
                        }
                        var28 = var82 <= r * r;
                    } else {
                        var28 = false;
                    }
                    if (var28) {
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                        a.addTag(9);
                        a.carrier = g;
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            var var130 = e1 == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                            e1.bump(var130 * 0.3, -0.2, null);
                        }
                    }
                }
                var radius2: Float = inf1.radius;
                var power2: Dynamic = inf1.power;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                var var155: Float;
                if (power2 == null) {
                    var155 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(power2);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            var155 = cast(power2, Float);
                        case TBool:
                            var155 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = power2;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    var155 = trR0_var15[0];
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
                                    var155 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    var155 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        var155 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        var155 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var155 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            var155 = 0.0;
                    }
                }
                if (!(0.0 >= var155) && g._level != null) {
                    for (var21 in g._level.listCurrentQuadElements) {
                        var var289: Float;
                        if (var21 == null) {
                            var289 = 99999.0;
                        } else {
                            var var291: Float;
                            if (var21 == null) {
                                var291 = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var var303: Float = g.cx + g.xr - (var21.cx + var21.xr);
                                var var319: Float = g.cy + g.yr - rpHalf * g.hei - (var21.cy + var21.yr - rpHalf * var21.hei);
                                var291 = var303 * var303 + var319 * var319;
                            }
                            var289 = Math.sqrt(var291);
                        }
                        if (var289 < radius2) {
                            var var326: Float = var155 * g.getIntensityFromDist(var21, radius2);
                            if (var326 <= 0.0) {
                                continue;
                            }
                            var var328: Bool = true;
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
        };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("skyDive");
        this.diveHei = cast(inf2.props.distance, Float);
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        this.diveSkill = atk2;
        this.diveSkillInfos = inf2;
        atk2.canUseOn = (inf) -> {
            var var29: Int;
            var var30: Int;
            var var37: Bool;
            var var40: Bool;
            var var41: SpotFlags;
            var var252: Int;
            var var44: Bool;
            var var349: LevelMap;
            var var351: Int;
            var var354: Int;
            var var45: Bool;
            var var363: Int;
            var var383: Int;
            var var49: Int;
            var wid2: Int;
            var wid3: Int;
            var var478: LevelMap;
            var var480: Int;
            var wid4: Int;
            var var60: Bool;
            var var492: Int;
            var wid5: Int;
            var wid6: Int;
            var var598: Bool;
            var var600: LevelMap;
            var wid7: Int;
            var var605: Int;
            var var608: Bool;
            var var611: SpotFlags;
            var var615: Int;
            var var625: Int;
            var var626: Int;
            var var61: ((Int, Int) -> Bool);
            var var639: Int;
            var var640: Bool;
            var var643: Int;
            var var107: Bool;
            if (this.isFlying && (this.cy + this.yr) * 24.0 < (inf.cy + inf.yr) * 24.0) {
                var var16: Bool;
                var tr1_var9: level.LevelMap;
                var tr1_var129: level.LevelMap;
                var tr1_var16: level.LevelMap;
                var tr1_var215: level.LevelMap;
                var tr1_var41: level.LevelTypes.SpotFlags;
                var tr1_var231: level.LevelMap;
                var tr1_var35: level.LevelMap;
                var tr1_var322: level.LevelMap;
                var tr1_var332: level.LevelTypes.SpotFlags;
                var tr1_var354: Int;
                var tr1_var364: level.LevelMap;
                var tr1_var397: level.LevelMap;
                var tr1_var451: level.LevelMap;
                var tr1_var461: level.LevelTypes.SpotFlags;
                var tr1_var480: level.LevelMap;
                var tr1_var516: level.LevelMap;
                var tr1_var573: level.LevelMap;
                var tr1_var584: level.LevelTypes.SpotFlags;
                var tr1_var615: Int;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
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
                    var107 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                        if (tr1_rtOwner0._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = tr1_rtOwner0._level.map;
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
                            if (tr1_rtOwner0._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = tr1_rtOwner0._level.map;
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
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    tr1_var332 = tr1_var322.fastSpots[tr1_var327];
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
                            var107 = false;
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
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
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
                                            tr1_var461 = tr1_var451.fastSpots[tr1_var456];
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
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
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
                                            tr1_var584 = tr1_var573.fastSpots[tr1_var578];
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
                            var107 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            var107 = false;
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
                            var107 = tr1_var626;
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
        this.diveSkillArea = new tool.Area((cast(this.diveSkillInfos.props.range, Int):Int)*2*24,cast(this.diveSkillInfos.props.height,Float)*24.0);
        this.diveSkillArea.setRelativePos(this, 0.0, 0.0);
        atk2.dynOnChargeStart = () -> {
            var var64: pr.Level;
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
            var var20: LevelMap;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var groundY: Int = var20.getGroundY(this.cx, this.cy);
            for (i in 1...Std.int(inf2.radius)) {
                var var63: en.mob.Bomber = this;
                var bomberFlyingDagger2: HParticle = var63._level.fx.bomberFlyingDagger(this, i * 24);
                daggers.push(bomberFlyingDagger2);
                var var69: en.mob.Bomber = this;
                var bomberFlyingDagger3: HParticle = var69._level.fx.bomberFlyingDagger(this, -i * 24);
                daggers.push(bomberFlyingDagger3);
            }
            return;
        };
        atk2.dynOnAttackAnim = () -> {
            atk2.playChargeSfx(null, null);
            var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            play2.stopOnLastFrame();
            return;
        };
        atk2.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.CdInst;
            atk2.playReleaseSfx(null, null);
            this.stopFlight(true);
            this.cancelVelocities();
            this.bump(0.0, cast(inf2.props.bump, Float), true);
            var cd2: tool.Cooldown = this.cd;
            var var37: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1556086784);
            if (get2!=null && var37<get2.frames && false) {} else {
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
            cd3._unsetK(-2038431744);
            return;
        };
        atk2.dynOnInterrupt = function(_arg: Float) {
            for (d in daggers) {
                d.kill();
            }
        };
        var inf1=super.getOldSkillInfos("fly");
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
            var get2: tool.Cooldown.CdInst;
            var cdInst: tool.Cooldown.CdInst;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33982) : Array<en.mob.Bomber>)) {
                var var23: Bool;
                if (e != this && e.life > 0 && !e.destroyed) {
                    if (e == null) {
                        var15 = 99999.0;
                    } else {
                        if (e == null) {
                            var40 = 99999.0;
                        } else {
                            var rpHalf2 = 0.020833333333333332;
                            var var48 = this.cx + this.xr - (e.cx + e.xr);
                            var var64 = this.cy + this.yr - rpHalf2 * this.hei - (e.cy + e.yr - rpHalf2 * e.hei);
                            var40 = var48 * var48 + var64 * var64;
                        }
                        var15 = Math.sqrt(var40);
                    }
                    var23 = var15 <= 12.0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var eCd: tool.Cooldown = e.cd;
                    var var77: Float = Math.ffloor(cast(inf1.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(-2036334592);
                    if (get2 != null && var77 < get2.frames && false) {
                    }else {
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
                    }}
            }
            s.playChargeSfx(null, null);
            return;
        };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 10795474); };
        s.dynOnExecute = function(inf: Float): Void {
            this.startFlight();
            this._level.fx.flightStartJump((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 5674665);
            var aTarget2: Entity = this.aTarget;
            this.bump((aTarget2==null?this.dir:((this.cx+this.xr)*24.0 > (aTarget2.cx+aTarget2.xr)*24.0 ? -1:1)) * (cast(s.data, Int) : Int) / 100.0 * cast(inf1.props.bump, Float) * 0.4, -cast(inf1.props.bump, Float), null);
            this.lockAiS(inf1.lockAiAfter);
            s.playReleaseSfx(null, null);
            var e: Event = this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_bomber_fly.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
            e.holdWhile(function(): Bool {
                if (this.isFlying) {
                    var life2: Int = this.life;
                    if (life2 > 0) {
                        return !this.destroyed;
                    }
                    return false;
                }
                return false;
            }, true, (null:(hxd.snd.Channel -> Void)));
        };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var var34: Bool;
        if (this.isFlying) {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var34 = !(var4.hasColl(cx2, cy2));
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
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1553989632)) {
            var spr2: HSprite = this.spr;
            var scaled: Float = spr2.scaleY * (0.5 + 0.5 * (1.0 - this.cd._getRatio(-1553989632)));
            spr2.posChanged = true;
            spr2.scaleY = scaled;
        }
        if (this.isFlying) {
            var spr3: HSprite = this.spr;
            var bobbed: Float = spr3.y + Math.sin(this.flightTime * 0.2) * 3.0;
            spr3.posChanged = true;
            spr3.y = bobbed;
            this.flightTime += super.get_tmod();
        }
        if (this.cd.fastCheck.exists(-1556086784) && !this.cd._hasSetF(-1551892480, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16711680, false);
        }
        if (this.isFlying && !super.hasSkillCharging()) {
            this._level.fx.tailLine(this, 7812095, 0.6, 1.0, cast 1, cast 0, cast -8);
            if (!this.cd._hasSetF(-1549795328, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.bomberJetpack(this, (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) - this.dir * 13), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)) - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1, 14522675, 7812095);
            }
            var var37: Bool;
            if (!this.cd._hasSetF(-1547698176, 0.03 * this.cd.baseFps, false)) {
                var var188: Float;
                var188 = this.dx + this.bdx;
                if (!((var188 < 0.0 ? -var188 : var188) >= 0.04)) {
                    var var194: Float;
                    var194 = this.dy + this.bdy;
                    var37 = (var194 < 0.0 ? -var194 : var194) >= 0.04;
                } else {
                    var37 = true;
                }
            } else {
                var37 = false;
            }
            if (var37) {
                this._level.fx.bomberJetpackSmoke(this, (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) - this.dir * 13), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)) - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1);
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
        cd2._unsetK(-1556086784);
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
        var var9: Bool;
        if (!super.inDetectArea(e)) {
            var var5: Float = this.cx - e.cx;
            if ((var5 < 0.0 ? -var5 : var5) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var var31: Float;
                var31 = this.cy - e.cy;
                var9 = (var31 < 0.0 ? -var31 : var31) >= 3.0;
            } else {
                var9 = false;
            }
        } else {
            var9 = true;
        }
        var var11: Room;
        if (!var9) {
            if (this._level == null) {
                var11 = null;
            } else {
                var var13: LevelMap = (this._level == null ? null : this._level.map);
                var11 = var13.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        var var14: Room;
        if (e._level == null) {
            var14 = null;
        } else {
            var var40: LevelMap = (e._level == null ? null : e._level.map);
            var14 = var40.getRoomAt(e.cx, e.cy);
        }
        var var45: Float;
        if (var11 == var14) {
            if (e == null) {
                var45 = 99999.0;
            } else {
                var var47: Float;
                if (e == null) {
                    var47 = 99999.0;
                } else {
                    var var55: Float;
                    var55 = this.cx + this.xr - (e.cx + e.xr);
                    var var68: Float;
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
        super.onLand(floors);
        if (this.onFront) {
            this.onFront = false;
            super.setDepth(Const.DP_ROOM_MAIN);
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.diveSkillInfos;
            super.enableRepelling();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1556086784);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1119270, 11406091);
            super.lockAiS(inf.lockAiAfter);
            super.getOldSkill("skyDive").playHitSfx(null, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("atkCIdle", null, null);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1553989632, 0.22 * this.cd.baseFps, false);
            var var106: Int = cast(inf.props.range, Int) + 1;
            for (ox in -cast(inf.props.range, Int)...var106) {
                var var35: LevelMap;
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var var109: Int;
                var109 = this.cx + ox;
                var cy2: Int;
                cy2 = this.cy;
                var var43: Bool;
                if (!(var35.hasColl(var109, cy2))) {
                    var var39: LevelMap;
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    var var125: Int;
                    var125 = this.cx + ox;
                    var var128: Int;
                    var128 = this.cy + 1;
                    var43 = var39.hasColl(var125, var128);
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
        var owner = this;
        if (this.cd.fastCheck.exists(-1556086784)) {
            return;
        }
        var var71: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var71 = aTarget3.life > 0 && !aTarget3.destroyed;
        } else {
            var71 = false;
        }
        if (var71 && this.aTarget.cy - (this._level == null ? null : this._level.map).getCeilY(this.aTarget.cx, this.aTarget.cy, null, null) < this.diveHei) {
            this.cd._setF(-1545601024, 0.3 * this.cd.baseFps, false);
            this.targetUndercoverS += 0.03333333333333333;
        } else {
            if (!this.cd.fastCheck.exists(-1545601024)) {
                this.targetUndercoverS = 0.0;
            }
        }
        var var109: Bool;
        if (this.aTarget != null) {
            var aTarget4: Entity = this.aTarget;
            var109 = aTarget4.life > 0 && !aTarget4.destroyed;
        } else {
            var109 = false;
        }
        var targetIsUndercover: Bool = var109 && this.targetUndercoverS >= 0.6;
        if (this.isFlying) {
            var var116: Bool;
            if (this.aTarget != null) {
                var aTarget5: Entity = this.aTarget;
                var116 = !(aTarget5.life > 0 && !aTarget5.destroyed);
            } else {
                var116 = true;
            }
            if (var116 || !this.aTarget.canBeDetected()) {
                if (!this.cd._hasSetF(-2030043136, 5.0 * this.cd.baseFps, false)) {
                    var all: Array<h2d.col.IPoint> = Bresenham.getDisc(this.cx, this.cy, 12);
                    var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (var154 in 0...dh.elementsCount) {
                        var var199: Bool;
                        if (!dh.all[var154].out) {
                            var item2: h2d.col.IPoint = dh.all[var154].item;
                            var var164: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x2: Int = item2.x;
                            var y2: Int = item2.y;
                            if (!(var164.hasColl(x2, y2))) {
                                var var39: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x3: Int = item2.x;
                                var var184: Int = item2.y + 1;
                                var199 = !(var39.hasColl(x3, var184));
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
                    for (var208 in 0...dh.elementsCount) {
                        if (!dh.all[var208].out) {
                            var item3: h2d.col.IPoint = dh.all[var208].item;
                            var var18 = owner.cx + owner.xr;
                            var var230: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var var233 = item3.x + 0.5;
                            var var46 = item3.y + 0.5;
                            var var237: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var208];
                            var237.score += -Math.sqrt((var18 - var233) * (var18 - var233) + (var230 - var46) * (var230 - var46));
                        }
                    }
                    for (var246 in 0...dh.elementsCount) {
                        if (!dh.all[var246].out) {
                            var randomPoint:h2d.col.IPoint = dh.all[var246].item; randomPoint;
                            var var262: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var246];
                            var262.score += Math.random() * 4.0;
                        }
                    }
                    var t: h2d.col.IPoint = dh.getBest();
                    if (t != null) {
                        var flyTo2: tool.CPoint = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    }
                }
                var var294: Bool;
                if (super.distToGroundCase() <= 2.0) {
                    var var273: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    var294 = !(var273.hasColl(cx2, cy2));
                } else {
                    var294 = false;
                }
                if (var294) {
                    this.stopFlight(true);
                }
            } else {
                if (!this.cd._hasSetF(-2038431744, cast(this.flyInfos.props.tick, Float) * this.cd.baseFps, false)) {
                    var tcy: Int = Std.int(this.aTarget.cy - this.diveHei);
                    var var332: LevelMap = (this._level == null ? null : this._level.map);
                    var ceilY: Int = var332.getCeilY(this.aTarget.cx, this.aTarget.cy, null, null);
                    tcy = (ceilY < tcy ? tcy : ceilY);
                    var flyTo3: tool.CPoint = this.flyTo;
                    flyTo3.cx = this.aTarget.cx;
                    flyTo3.cy = tcy;
                    this.cd._setF(-1543503872, (cast(this.flyInfos.props.tick, Float) + 0.2) * this.cd.baseFps, false);
                }
                var var398: Bool;
                if ((targetIsUndercover || !this.diveSkill.isReady()) && super.distToGroundCase() <= 3.0) {
                    var var377: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = this.cx;
                    var cy3: Int = this.cy;
                    var398 = !(var377.hasColl(cx3, cy3));
                } else {
                    var398 = false;
                }
                var var59: Bool;
                if (var398) {
                    var pf: Platform = this.aTarget.get_pf();
                    var var401: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int = this.cx;
                    var var405: LevelMap = (this._level == null ? null : this._level.map);
                    var groundY: Int = var405.getGroundY(this.cx, this.cy);
                    var59 = pf == var401.platformGrid[cx4 + groundY * var401.wid];
                } else {
                    var59 = false;
                }
                if (var59) {
                    this.stopFlight(true);
                }
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592) && !this.cd.fastCheck.exists(-1541406720)) {
                if (this.affects[15].length <= 0) {
                    var var497: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (!var497 && super.distToGroundCase() >= 4.0) {
                        this.dy *= 0.7;
                        this.flySkill.prepare(0);
                    }
                    var aTarget6: Entity = this.aTarget;
                    var var508: Float;
                    if (aTarget6 == null) {
                        var508 = 99999.0;
                    } else {
                        var var509: Float;
                        if (aTarget6 == null) {
                            var509 = 99999.0;
                        } else {
                            var rpHalf = 0.020833333333333332;
                            var var515: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var var48 = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                            var509 = var515 * var515 + var48 * var48;
                        }
                        var508 = Math.sqrt(var509);
                    }
                    var var46 = cast(this.flyInfos.props.max, Int);
                    if (var46 >= var508 && this.aTarget.canBeDetected()) {
                        var var596: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var var667: Bool;
                        if (var596 && this.aTarget != null) {
                            var aTarget7: Entity = this.aTarget;
                            var var663: Bool = aTarget7._level != null && (aTarget7._level == null ? null : aTarget7._level.map) != null && ((aTarget7._level == null ? null : aTarget7._level.map).hasColl(aTarget7.cx, aTarget7.cy + 1) && aTarget7.yr >= (aTarget7._level == null ? null : aTarget7._level.map).getGroundYr(aTarget7.cx, aTarget7.cy, aTarget7.xr, aTarget7.yr) && aTarget7.dy == 0.0 || !aTarget7.ignoreSlopes && Math.abs(aTarget7.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget7._level == null ? null : aTarget7._level.map); var slopeX: Int = aTarget7.cx; var slopeY: Int = aTarget7.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                            if (!var663) {
                                var aTarget2: Entity = this.aTarget;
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
                        var var681: Bool;
                        if (!targetIsUndercover && this.aTarget != null) {
                            var aTarget8: Entity = this.aTarget;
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
        super.fixedUpdate();
        if (this.isFlying && (super.isUnconscious() || super.moveBlocked())) {
            this.stopFlight(false);
        }
        if (super.isUnconscious()) {
            this.cd._setS(-1541406720, 0.5, false);
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            this.dy += cast(super.getOldSkillInfos("skyDive").props.speed, Float) * super.getMoveSpeedMul();
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var76: tool.Team;
                var76 = this._team;
                e = var76.opponentsIterator.reset(var76);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var85: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    var diveSkillArea2: tool.Area;
                    diveSkillArea2 = this.diveSkillArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (diveSkillArea2.isCircle) {
                                var var88: Float;
                                if (diveSkillArea2.relativeTo == null) {
                                    var88 = diveSkillArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = diveSkillArea2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var var95: Float;
                                    var95 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = diveSkillArea2.relativeTo;
                                    var88 = var95 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var104: Float;
                                var104 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var var106: Float;
                                var106 = var104 - e1.radius;
                                var widPx2: Float;
                                widPx2 = diveSkillArea2.widPx;
                                var var29: Bool;
                                if (var88 >= var106 - diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var117: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var117 = diveSkillArea2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = diveSkillArea2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var var124: Float;
                                        var124 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = diveSkillArea2.relativeTo;
                                        var117 = var124 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var135: Float;
                                    var135 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var var137: Float;
                                    var137 = var135 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = diveSkillArea2.widPx;
                                    var29 = var117 < var137 + diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var29 = false;
                                }
                                var var32: Bool;
                                if (var29) {
                                    var var148: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var148 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = diveSkillArea2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var var163: Float;
                                            var163 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = diveSkillArea2.relativeTo;
                                            var148 = var163 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = diveSkillArea2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var var176: Float;
                                            var176 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            var148 = var176 - relativeTo9.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var var187: Float;
                                    var187 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var var191: Float;
                                    var191 = var187 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var var195: Float;
                                    var195 = var191 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = diveSkillArea2.widPx;
                                    var32 = var148 >= var195 - diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var32 = false;
                                }
                                if (var32) {
                                    var var207: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var207 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = diveSkillArea2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var var223: Float;
                                            var223 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = diveSkillArea2.relativeTo;
                                            var207 = var223 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = diveSkillArea2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var var236: Float;
                                            var236 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            var207 = var236 - relativeTo13.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var247: Float;
                                    var247 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var251: Float;
                                    var251 = var247 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var var255: Float;
                                    var255 = var251 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = diveSkillArea2.widPx;
                                    var85 = var207 < var255 + diveSkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var85 = false;
                                }
                            } else {
                                var var269: Float;
                                if (diveSkillArea2.relativeTo == null) {
                                    var269 = diveSkillArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = diveSkillArea2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var var276: Float;
                                    var276 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = diveSkillArea2.relativeTo;
                                    var269 = var276 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var var287: Float;
                                var287 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var var289: Float;
                                var289 = var287 - e1.radius;
                                var widPx6: Float;
                                widPx6 = diveSkillArea2.widPx;
                                var var320: Bool;
                                if (var269 >= var289 - diveSkillArea2.widPx * 0.5) {
                                    var var295: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var295 = diveSkillArea2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = diveSkillArea2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var var302: Float;
                                        var302 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = diveSkillArea2.relativeTo;
                                        var295 = var302 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var var313: Float;
                                    var313 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var var315: Float;
                                    var315 = var313 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = diveSkillArea2.widPx;
                                    var320 = var295 < var315 + diveSkillArea2.widPx * 0.5;
                                } else {
                                    var320 = false;
                                }
                                var var375: Bool;
                                if (var320) {
                                    var var322: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var322 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = diveSkillArea2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var var338: Float;
                                            var338 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = diveSkillArea2.relativeTo;
                                            var322 = var338 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = diveSkillArea2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var var351: Float;
                                            var351 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            var322 = var351 - relativeTo21.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var362: Float;
                                    var362 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var var366: Float;
                                    var366 = var362 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var var370: Float;
                                    var370 = var366 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = diveSkillArea2.heiPx;
                                    var375 = var322 >= var370 - diveSkillArea2.heiPx * 0.5;
                                } else {
                                    var375 = false;
                                }
                                if (var375) {
                                    var var377: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var377 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = diveSkillArea2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var var393: Float;
                                            var393 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = diveSkillArea2.relativeTo;
                                            var377 = var393 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = diveSkillArea2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var var406: Float;
                                            var406 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            var377 = var406 - relativeTo25.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var var417: Float;
                                    var417 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var var421: Float;
                                    var421 = var417 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var425: Float;
                                    var425 = var421 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = diveSkillArea2.heiPx;
                                    var85 = var377 < var425 + diveSkillArea2.heiPx * 0.5;
                                } else {
                                    var85 = false;
                                }
                            }
                        } else {
                            if (diveSkillArea2.isCircle) {
                                var var435: Float;
                                if (diveSkillArea2.relativeTo == null) {
                                    var435 = diveSkillArea2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = diveSkillArea2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var var440: Float;
                                    var440 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = diveSkillArea2.relativeTo;
                                    var435 = var440 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                var var451: Float;
                                if (diveSkillArea2.relativeTo == null) {
                                    var451 = diveSkillArea2.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = diveSkillArea2.relativeTo;
                                    if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = diveSkillArea2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var var465: Float;
                                        var465 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = diveSkillArea2.relativeTo;
                                        var451 = var465 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = diveSkillArea2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var var479: Float;
                                        var479 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        var451 = var479 * 24.0 - relativeTo31.hei * 0.5 + diveSkillArea2.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var493: Float;
                                var493 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var499: Float;
                                var499 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var var503: Float;
                                var503 = var499 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = diveSkillArea2.widPx;
                                var var516: Float;
                                var516 = diveSkillArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var var518: Float;
                                var518 = var516 + e1.radius;
                                var widPx9: Float;
                                widPx9 = diveSkillArea2.widPx;
                                var var520: Float;
                                var520 = diveSkillArea2.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var85 = (var435 - var493) * (var435 - var493) + (var451 - var503) * (var451 - var503) <= var518 * (var520 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var531: Float;
                                if (diveSkillArea2.relativeTo == null) {
                                    var531 = diveSkillArea2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = diveSkillArea2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var var536: Float;
                                    var536 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = diveSkillArea2.relativeTo;
                                    var531 = var536 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var550: Float;
                                var550 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = diveSkillArea2.widPx;
                                var var554: Float;
                                var554 = var531 - diveSkillArea2.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var var589: Bool;
                                if (var550 >= var554 - e1.radius * 0.75) {
                                    var var561: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var561 = diveSkillArea2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = diveSkillArea2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var var566: Float;
                                        var566 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = diveSkillArea2.relativeTo;
                                        var561 = var566 * 24.0 + diveSkillArea2.x * diveSkillArea2.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var var578: Float;
                                    var578 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = diveSkillArea2.widPx;
                                    var var584: Float;
                                    var584 = var561 + diveSkillArea2.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    var589 = var578 * 24.0 < var584 + e1.radius * 0.75;
                                } else {
                                    var589 = false;
                                }
                                var var647: Bool;
                                if (var589) {
                                    var var592: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var592 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = diveSkillArea2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var var606: Float;
                                            var606 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = diveSkillArea2.relativeTo;
                                            var592 = var606 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = diveSkillArea2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var var620: Float;
                                            var620 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            var592 = var620 * 24.0 - relativeTo39.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var var634: Float;
                                    var634 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var var638: Float;
                                    var638 = var634 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = diveSkillArea2.heiPx;
                                    var var642: Float;
                                    var642 = var592 - diveSkillArea2.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    var647 = var638 >= var642 - e1.radius * 0.75;
                                } else {
                                    var647 = false;
                                }
                                if (var647) {
                                    var var650: Float;
                                    if (diveSkillArea2.relativeTo == null) {
                                        var650 = diveSkillArea2.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = diveSkillArea2.relativeTo;
                                        if (diveSkillArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = diveSkillArea2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var var664: Float;
                                            var664 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = diveSkillArea2.relativeTo;
                                            var650 = var664 * 24.0 - diveSkillArea2.relativeTo.hei * 0.5 + diveSkillArea2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = diveSkillArea2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var var678: Float;
                                            var678 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            var650 = var678 * 24.0 - relativeTo43.hei * 0.5 + diveSkillArea2.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var var692: Float;
                                    var692 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var var696: Float;
                                    var696 = var692 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = diveSkillArea2.heiPx;
                                    var var700: Float;
                                    var700 = var650 + diveSkillArea2.heiPx * 0.5;
                                    var e1Radius10: Float;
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
                    var diveSkillInfos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    diveSkillInfos2 = this.diveSkillInfos;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, this.diveSkillInfos.power, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var e1Cd: tool.Cooldown;
                        e1Cd = e1.cd;
                        var var721: Int;
                        var721 = this.__uid;
                        var var724: Int;
                        var724 = -1539309568 | (this.__uid & 2097151);
                        var e1Cd2: tool.Cooldown;
                        e1Cd2 = e1.cd;
                        var var731: Float;
                        var731 = Math.ffloor(e1.cd.baseFps * 1000.0) / 1000.0;
                        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                        fastCheck2 = e1Cd.fastCheck;
                        var get3: tool.Cooldown.CdInst;
                        get3 = e1Cd.fastCheck.get(var724);
                        if (get3 != null && var731 < get3.frames && false) {
                            continue;
                        }
                        if (var731 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                var cdList2: Array<tool.Cooldown.CdInst>;
                                cdList2 = cast e1Cd.cdList;
                                e1Cd.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var731;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(var724, var731);
                                var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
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
                var var757: Float;
                var757 = this.cx + this.xr;
                var var765: Float;
                var765 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var769: Float;
                var769 = this.flyTo.cx + 0.5;
                var var774: Float;
                var774 = this.flyTo.cy + 0.5;
                if (Math.sqrt((var757 - var769) * (var757 - var769) + (var765 - var774) * (var765 - var774)) > 0.3) {
                    var a1: Float;
                    a1 = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    this.dy += Math.sin(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    var var839: Float;
                    var839 = this.cx + this.xr;
                    var var846: Float;
                    var846 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var var851: Float;
                    var851 = this.flyTo.cx + 0.5;
                    var var855: Float;
                    var855 = this.flyTo.cy + 0.5;
                    if (Math.sqrt((var839 - var851) * (var839 - var851) + (var846 - var855) * (var846 - var855)) < 0.7) {
                        this.dx *= 0.7;
                        this.dy *= 0.7;
                    }
                }
                if (!this.cd._hasSetS(-2023751680, 0.2, false)) {
                    var var915: Int;
                    if (this.aTarget == null) {
                        var915 = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                    } else {
                        var aTarget2: Entity;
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
            var var966: Bool;
            if (this.aTarget != null) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var933: Float;
                if (aTarget3 == null) {
                    var933 = 99999.0;
                } else {
                    var var935: Float;
                    if (aTarget3 == null) {
                        var935 = 99999.0;
                    } else {
                        var var945: Float;
                        var945 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var960: Float;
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
        this.cd._setS(316669952, 10.0, false);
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
        (switch (arg0) { case __ClosureCtx_12468.Ctx(_, _, __param, _, _): __param; }).playChargeSfx(null, null);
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
        (switch (arg0) { case __ClosureCtx_12470.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
    }

    public static function __anon_27545(arg0: __ClosureCtx_12474, inf: Float): Void {
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade((switch (arg0) { case __ClosureCtx_12474.Ctx(__param, _, _, _): __param; }));
        g.init();
        var gCd: tool.Cooldown = g.cd;
        gCd._setF(369098752, cast((switch (arg0) { case __ClosureCtx_12474.Ctx(_, __param, _, _): __param; }).props.triggerDelay, Float) * g.cd.baseFps, false);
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
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).startFlight();
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; })._level.fx.flightStartJump(((switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).yr) * 24.0, 5674665);
        var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).aTarget;
        var var47: en.mob.Bomber = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; });
        var var48: Int;
        if (aTarget2 == null) {
            var48 = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var54: Float = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).xr;
            var48 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var54 * 24.0 ? -1 : 1);
        }
        var47.bump(var48 * (cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, _, __param): __param; }).data, Int) : Int) / 100.0 * cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).props.bump, Float) * 0.4, -cast((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).props.bump, Float), null);
        (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_12482.Ctx(_, __param, _): __param; }).lockAiAfter);
        (switch (arg0) { case __ClosureCtx_12482.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        var e: Event = (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; })._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_bomber_fly.wav", hxd.res.Sound); }) : hxd.res.Sound), (switch (arg0) { case __ClosureCtx_12482.Ctx(__param, _, _): __param; }), null, null, null);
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
