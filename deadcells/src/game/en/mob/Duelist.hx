// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_12877 {
    Ctx(arg0: en.mob.Duelist, arg1: Int);
}

enum __ClosureCtx_12886 {
    Ctx(arg0: en.mob.Duelist, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_12888 {
    Ctx(arg0: en.mob.Duelist, arg1: haxe.ds.StringMap<Dynamic>);
}

class Duelist extends en.Mob {
    public static var __eclids: Array<Int> = [41498, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Duelist);

    public var backDashX: Float;
    public var backDash: OldSkill;
    public var backDashInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var dashBehindAtk: tool.skill.OldMobSkill;
    public var dashBehindInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Duelist", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 15.600000000000001;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Duelist {
        var e: en.mob.Duelist = new en.mob.Duelist(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Duelist.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Duelist0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var10: LevelMap = (this._level == null ? null : this._level.map);
            if (var10 != null) {
                var var41: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var44: Int = this.cy + 1;
                if (var41.hasColl(cx2, var44) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var68: LevelMap = (this._level == null ? null : this._level.map);
                    var var70: Int = this.cx;
                    var var71: Int = this.cy;
                    var18 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var10: LevelMap = (this._level == null ? null : this._level.map);
            if (var10 != null) {
                var var41: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var44: Int = this.cy + 1;
                if (var41.hasColl(cx2, var44) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var68: LevelMap = (this._level == null ? null : this._level.map);
                    var var70: Int = this.cx;
                    var var71: Int = this.cy;
                    var18 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                } else {
                    var18 = false;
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.4, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "loadIdleAtkA", 2.5, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var114_src = ["idle", "walk"];
        var var29: Array<String> = ["loadAtkA"];
        var var109: Null<Float> = 1.0;
        if (var109 == null) {
            var109 = 1.0;
        }
        for (var114 in var114_src) {
            for (var117 in var29) {
                anim.registerTransition(var114, var117, "idleLoadAtkA", var109, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.backDashInf = super.getOldSkillInfos("backDash");
        this.backDash = super.createOldSkill(this.backDashInf.id, null);
        this.backDash.setTimers(this.backDashInf.charge, this.backDashInf.coolDown, this.backDashInf.lockAiAfter);
        this.backDash.dynOnExecute = function(_arg: Float) {
        
        var var32: ((Float) -> Void);
        this.stopEverything();
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 2654423);
        if (!this.moveBlocked()) {
            var dx: Float = -this.dir * cast(this.backDashInf.props.distance, Float) * 24.0;
            while (true) {
                if (!(!((this._level == null ? null : this._level.map).hasColl(this.cx + Std.int(dx / 24.0), this.cy)) ? !((this._level == null ? null : this._level.map).hasColl(this.cx + Std.int(dx / 24.0), this.cy + 1)) : true)) {
                    break;
                }
                dx += this.dir * 24;
            }
            if ((dx < 0.0 ? -dx : dx) < 48.0) {
                return;
            }
            this.cancelVelocities();
            this.backDashX = (this.cx + this.xr) * 24.0;
            
            
            

            this.tw.create_(function(): Dynamic { return this.backDashX; }, function(_setV: Dynamic): Void { this.backDashX = cast(_setV, Float); }, null, this.backDashX + dx, TType.TBurnIn, cast(this.backDashInf.props.duration, Float) * 1000.0);
            this.disableRepellingForS(cast(this.backDashInf.props.duration, Float), true);
            this.setAffectS(5, cast(this.backDashInf.props.duration, Float));
            this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + dx, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2654423);
            this.backDash.playReleaseSfx(null, null);
            var anim: AnimManager = this.spr.get_anim();
            var var200: Float = 30.0 * (cast(this.backDashInf.props.duration, Float) + this.backDashInf.lockAiAfter);
            if (var200 > 0.0) {
                anim.play(this.backDashInf.execAnim, null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = var200;
                }
            }
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(this.backDashInf.execAnimSpd, Float);
            }
            this.cd._setF(1170210816, cast(this.backDashInf.props.duration, Float) * this.cd.baseFps, false);
            this.aTarget.cd._setF(1105199104, 1.5 * this.aTarget.cd.baseFps, false);
            this.resetQueuedOldSkill();
            this.cd._setF(1939865600, 1.2 * this.cd.baseFps, false);
        }
    };
        this.dashBehindInf = super.getOldSkillInfos("dashBehind");
        this.dashBehindAtk = super.createOldMobSkill(this.dashBehindInf);
        this.dashBehindAtk.setTimers(this.dashBehindInf.charge, this.dashBehindInf.coolDown, this.dashBehindInf.lockAiAfter);
        this.dashBehindAtk.addFrontRect(this.dashBehindInf.radius, 2.0, null, null, null);
        var propsDistance: Float = cast(this.dashBehindInf.props.distance, Float);
        var distBehind: Int = Std.int((propsDistance > 0.0 ? propsDistance + 0.5 : (propsDistance < 0.0 ? propsDistance - 0.5 : 0.0)));
        this.dashBehindAtk.canUse = () -> {
        var var12: Bool;
        var var82: Float;
        var var84: Float;
        var var22: Bool;
        var var27: Bool;
        var var137: Int;
        var var142: Bool;
    var rtMotionDefault2543: Bool;
        var var146: LevelMap;
        var var166: Bool;
        var var173: Int;
        if (this.aTarget == null || this.get_pf() == null) return false;
        {
            var aTarget2: Entity = this.aTarget;
            var dirTo: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
            if (!this.moveBlocked() && this.aTarget.get_pf() == this.get_pf()) {
                var aTarget3: Entity = this.aTarget;
                var12 = this.aTarget.dir == (this == null ? aTarget3.dir : ((aTarget3.cx + aTarget3.xr : Float) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
            } else {
                var12 = false;
            }
            if (var12) {
                var pf: Platform = this.get_pf();
                var cx2: Int = this.cx;
                var var73: Int = (dirTo == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
                var aTarget4: Entity = this.aTarget;
                if (aTarget4 == null) {
                    var82 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var84 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var var93: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var var109: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        var84 = var93 * var93 + var109 * var109;
                    }
                    var82 = Math.sqrt(var84);
                }
                var22 = var73 > var82 + distBehind;
            } else {
                var22 = false;
            }
            if (var22) {
                var var23: LevelMap = (this._level == null ? null : this._level.map);
                var spotK: Int = 17;
                var var132: Int = this.aTarget.cx + dirTo * distBehind + this.get_pf().walkY * var23.wid;
                if (var132 >= var23.fastSpots.length) {
                    var27 = false;
                } else {
                    var var28: SpotFlags = var23.fastSpots[var132];
                    if (var28 != null && (spotK > 31 ? var28.high : var28.low) & 1 << spotK != 0) { var27 = true; } else { var27 = false; }
                }
                var142 = !var27;
                var27 = var142;
            } else {
                rtMotionDefault2543 = false;
                var27 = rtMotionDefault2543;
            }
            if (var27) {
                var146 = (this._level == null ? null : this._level.map);
            } else {
                return false;
            }
            var spotK2: Int = 17;
            var var163: Int = this.aTarget.cx + dirTo * distBehind + (this.get_pf().walkY - 1) * var146.wid;
            if (var163 >= var146.fastSpots.length) {
                var166 = false;
            } else {
                var var169: SpotFlags = var146.fastSpots[var163];
                if (var169 != null && (spotK2 > 31 ? var169.high : var169.low) & 1 << spotK2 != 0) { var166 = true; } else { var166 = false; }
            }
            return !var166;
        }
    };
        this.dashBehindAtk.dynOnExecute = function(__lam0: Float): Void {
            this.stopEverything();
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 14123048);
            if (!this.moveBlocked()) {
                var startX: Float = (this.cx + this.xr) * 24.0;
                var startY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var aTarget2: Entity = this.aTarget;
                var targetCX: Int = this.aTarget.cx + (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * distBehind;
                var targetCY: Int = this.get_pf().walkY;
                var aTarget4: Entity = this.aTarget;
                this.setPosCase(targetCX, targetCY, 0.5 + 0.4 * (aTarget4 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)), 1.0);
                var aTarget3: Entity = this.aTarget;
                var var134: Int = ((aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var134) {
                    this.onDirChange(var134);
                }
                this.dir = var134;
                this._level.fx.entityHorizontalTeleport(this, startX, startY, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14123048);
                this.dashBehindAtk.playReleaseSfx(null, null);
                var oldSkill: OldSkill = this.getOldSkill("thrust1");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "thrust1";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
            }
        };
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("thrust1", "fxDuelistAtkA/fxDuelistAtkA");
        fxs.set("thrust2", "fxDuelistAtkB/fxDuelistAtkB");
        fxs.set("thrust3", "fxDuelistAtkB/fxDuelistAtkB");
        var initThrust: ((String, String) -> ((Float) -> Void)) = function(__lam0: String, __lam1: String): ((Float) -> Void) {
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos(__lam0);
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addFrontRect(inf.radius, 2.0, null, null, null);
                atk.dynOnChargeStart = () -> {
                var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
                atk.playChargeSfx(null, null);
                this.cancelVelocities();
                return;
            };
                atk.dynOnAttackAnim = () -> {
                var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                if (__lam1 != null) {
                    this.spr.get_anim().stopOnLastFrame();
                }
                atk.playReleaseSfx(null, null);
                var p: HParticle = this._level.fx.playEnmAnim(fxs.get(__lam0), (this.cx + this.xr) * 24.0 + this.dir * cast(inf.props.x, Float), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf.props.y, Float), this.dir, 1.0, atk.getCastSpeed(), null);
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var propsColor: Int = cast(this._infos.props.color, Int);
                var ratio: Float = cast 1.0;
                var var114: Float = cast(16777215, UInt) >>> 16;
                var var120: Float = var114 + ((((propsColor >>> 16 : UInt))) - var114) * ratio;
                p.r = Std.int((var120 > 0.0 ? var120 + 0.5 : (var120 < 0.0 ? var120 - 0.5 : 0.0))) / 255.0;
                var var134: Float = cast(16777215, UInt) >>> 8 & 255;
                var var141: Float = var134 + ((((propsColor >>> 8 & 255 : UInt))) - var134) * ratio;
                p.g = Std.int((var141 > 0.0 ? var141 + 0.5 : (var141 < 0.0 ? var141 - 0.5 : 0.0))) / 255.0;
                var var153: Float = cast(16777215, UInt) & 255;
                var var158: Float = var153 + (((propsColor & 255 : UInt)) - var153) * ratio;
                p.b = Std.int((var158 > 0.0 ? var158 + 0.5 : (var158 < 0.0 ? var158 - 0.5 : 0.0))) / 255.0;
                return;
            };
                atk.dynOnChargeComplete = function(): Void {
                var var43: Float;
                var var52: Int;
                var var26: Float = this.dir * cast(inf.props.bump, Float);
                if (this.life > 0 && !this.destroyed) {
                    var var30: Int = (var26 > 0.0 ? 1 : -1);
                    var var40: Float = 0.5 + (this.dx + this.bdx + (var26 < 0.0 ? -var26 : var26)) * 5.0;
                    if (this.get_pf() == null) {
                        var43 = 0.0;
                    } else {
                        var var49: Float = this.cx + this.xr;
                        if (var30 == -1) {
                            var52 = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            var52 = pf.left + pf.wid - 1 + 1;
                        }
                        var var60: Float = var49 - var52;
                        var43 = (var60 < 0.0 ? -var60 : var60);
                    }
                    if (var40 < var43) {
                        this.bump(var26, 0.0, true);
                    }
                }
                if (__lam1 != null) {
                    var oldSkill: OldSkill = this.getOldSkill(__lam1);
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + __lam1;
                    }
                    this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
                }
            };
                atk.dynOnTouchEntity = function(__lam0: Entity): Void {
                    if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, __lam0).isSuccess()) {
                        __lam0.bump(this.dir * cast(inf.props.bump, Float) * 0.5, 0.0, null);
                    }
                };
                var var19: ((Float) -> Void) = function(__lam0: Float) {
                this.spr.get_anim().stopWithStateAnims();
                this.resetQueuedOldSkill();
            };
                atk.dynOnInterrupt = var19;
                return var19;
        };
        initThrust("thrust1", "thrust2");
        initThrust("thrust2", "thrust3");
        initThrust("thrust3", null);
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(1170210816);
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1170210816) && !this.cd._hasSetF(1941962752, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 2654423, 0.2);
        }
        var spr2: HSprite = this.spr;
        var x2: Float = spr2.x;
        var dir2: Int = this.dir;
        var var80: Float;
        if (this.spr.get_anim() != null) {
            if (this.spr.get_anim().stack[0] != null) {
                var80 = this.spr.get_anim().stack[0].curFrameCpt;
            } else {
                var80 = 0.0;
            }
        } else {
            var80 = 0.0;
        }
        var var90: Float = (this.spr.frame + var80) / (this.spr.group.frames.length - 1);
        var var92: Float = (var90 < 1.0 ? var90 : 1.0);
        spr2.posChanged = true;
        var var35: Float = dir2;
        var var36: Float = if (this.spr.groupName == "atkA") {
            -40.0;
        } else if (this.spr.groupName == "atkALoadAtkA") {
            0.0;
        } else if (this.spr.groupName == "atkB") {
            -45.0;
        } else {
            (this.spr.groupName == "loadIdleAtkA" ? -(1.0 - var92) * 45.0 : 0.0);
        };
        spr2.x = x2 + var35 * var36;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return this.cd.fastCheck.exists(1170210816);
        }
        return true;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1170210816)) {
            super.setPosPixel(this.backDashX, (this.cy + this.yr) * 24.0 - 1e-06);
        } else {
            var var21: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        var21 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                } else {
                    var21 = true;
                }
            } else {
                var21 = false;
            }
            var var107: Bool;
            if (var21 && !super.isUnconscious() && this.affects[23].length <= 0 && this.aTarget != null) {
                var aTarget2: Entity = this.aTarget;
                var107 = aTarget2.life > 0 && !aTarget2.destroyed;
            } else {
                var107 = false;
            }
            var var31: Bool;
            if (var107 && Std.is(this.aTarget, en.Hero) && (cast this.aTarget : en.Hero).isChargingSkill()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dir2: Int;
                dir2 = this.dir;
                var var114: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                var31 = dir2 == var114;
            } else {
                var31 = false;
            }
            var var39: Bool;
            if (var31 && this.backDash.isReady() && !this.cd.fastCheck.exists(1170210816) && !this.cd.fastCheck.exists(1939865600)) {
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var var137: Float;
                if (aTarget4 == null) {
                    var137 = 99999.0;
                } else {
                    var var139: Float;
                    if (aTarget4 == null) {
                        var139 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var var146: Float;
                        var146 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var var159: Float;
                        var159 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        var139 = var146 * var146 + var159 * var159;
                    }
                    var137 = Math.sqrt(var139);
                }
                var39 = var137 <= cast(this.backDashInf.props.triggerDistance, Float);
            } else {
                var39 = false;
            }
            var var43: Bool;
            if (var39) {
                var var169: Float;
                var169 = this.cy - this.aTarget.cy;
                var43 = (var169 < 0.0 ? -var169 : var169) <= 2.0;
            } else {
                var43 = false;
            }
            if (var43) {
                this.backDash.prepare(null);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.cancelVelocities();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dashing") {
            var oldSkill: OldSkill = super.getOldSkill("thrust1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "thrust1";
            }
            var thrust: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            thrust.resetCoolDown();
            super.queueAttack(thrust, false, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Duelist.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Duelist.__clid;
    }

    public static function __anon_27842(arg0: __ClosureCtx_12877, distBehind: Float): Void {
        (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).stopEverything();
        (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; })._level.fx.chargeStarFree(((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).hei * 0.5, 0.5, 14123048);
        if (!(switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).moveBlocked()) {
            var startX: Float = ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr) * 24.0;
            var startY: Float = ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).hei * 0.5;
            var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).aTarget;
            var aTargetCx: Int = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).aTarget.cx;
            var var15: Int;
            if (aTarget2 == null) {
                var15 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dir;
            } else {
                var var86: Float;
                var86 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr;
                var15 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var86 * 24.0 ? -1 : 1);
            }
            var targetCX: Int = aTargetCx + var15 * (switch (arg0) { case __ClosureCtx_12877.Ctx(_, __param): __param; });
            var targetCY: Int = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).get_pf().walkY;
            var aTarget4: Entity = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).aTarget;
            var var98: en.mob.Duelist = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; });
            var var20: Int;
            if (aTarget4 == null) {
                var20 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dir;
            } else {
                var var105: Float;
                var105 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr;
                var20 = ((aTarget4.cx + aTarget4.xr) * 24.0 < var105 * 24.0 ? -1 : 1);
            }
            var98.setPosCase(targetCX, targetCY, 0.5 + 0.4 * var20, 1.0);
            var aTarget3: Entity = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).aTarget;
            var var119: Int;
            if (aTarget3 == null) {
                var119 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dir;
            } else {
                var var125: Float;
                var125 = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr;
                var119 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var125 * 24.0 ? -1 : 1);
            }
            var var134: Int = (var119 >= 0 ? 1 : -1);
            if ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dir != var134) {
                (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).onDirChange(var134);
            }
            (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dir = var134;
            (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; })._level.fx.entityHorizontalTeleport((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }), startX, startY, ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).hei * 0.5, 14123048);
            (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).dashBehindAtk.playReleaseSfx(null, null);
            var oldSkill: OldSkill = (switch (arg0) { case __ClosureCtx_12877.Ctx(__param, _): __param; }).getOldSkill("thrust1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "thrust1";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
        }
    }

    public static function __anon_27843(arg0: __ClosureCtx_12888, fxs: String, skillName: String): ((Float) -> Void) {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).getOldSkillInfos(fxs);
        var atk: tool.skill.OldMobSkill = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).cancelVelocities();
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        if (skillName != null) {
            (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).spr.get_anim().stopOnLastFrame();
        }
        atk.playReleaseSfx(null, null);
        var p: HParticle = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; })._level.fx.playEnmAnim((switch (arg0) { case __ClosureCtx_12888.Ctx(_, __param): __param; }).get(fxs), ((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).dir * cast(inf.props.x, Float), ((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).hei * 0.5 + cast(inf.props.y, Float), (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).dir, 1.0, atk.getCastSpeed(), null);
        if ((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).type);
            (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; })._infos = get2;
        }
        var propsColor: Int = cast((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; })._infos.props.color, Int);
        var var114: Float = 16777215 >>> 16;
        var var120: Float = var114 + ((((propsColor >>> 16 : UInt))) - var114) * 1.0;
        p.r = Std.int((var120 > 0.0 ? var120 + 0.5 : (var120 < 0.0 ? var120 - 0.5 : 0.0))) / 255.0;
        var var134: Float = 16777215 >>> 8 & 255;
        var var141: Float = var134 + ((((propsColor >>> 8 & 255 : UInt))) - var134) * 1.0;
        p.g = Std.int((var141 > 0.0 ? var141 + 0.5 : (var141 < 0.0 ? var141 - 0.5 : 0.0))) / 255.0;
        var var153: Float = 16777215 & 255;
        var var158: Float = var153 + (((propsColor & 255 : UInt)) - var153) * 1.0;
        p.b = Std.int((var158 > 0.0 ? var158 + 0.5 : (var158 < 0.0 ? var158 - 0.5 : 0.0))) / 255.0;
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var var43: Float;
        var var49: Float;
        var var52: Int;
        var pf: Platform;
        var var60: Float;
        var var26: Float = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).dir * cast(inf.props.bump, Float);
        var life2: Int = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).destroyed) {
            var var30: Int = (var26 > 0.0 ? 1 : -1);
            var var40: Float = 0.5 + ((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).dx + (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).bdx + (var26 < 0.0 ? -var26 : var26)) * 5.0;
            if ((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).get_pf() == null) {
                var43 = 0.0;
            } else {
                var49 = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).xr;
                if (var30 == -1) {
                    var52 = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).get_pf().left;
                } else {
                    pf = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).get_pf();
                    var52 = pf.left + pf.wid - 1 + 1;
                }
                var60 = var49 - var52;
                var43 = (var60 < 0.0 ? -var60 : var60);
            }
            if (var40 < var43) {
                (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).bump(var26, 0.0, true);
            }
        }
        if (skillName != null) {
            var oldSkill: OldSkill = (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).getOldSkill(skillName);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + skillName;
            }
            var var24: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).queueAttack(var24, false, null);
        }
        return;
    };
        atk.dynOnTouchEntity = (__lam0: Entity) -> __anon_27847(__ClosureCtx_12886.Ctx((switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }), inf), __lam0);
        var var19: ((Float) -> Void) = function(fxs: Float) {
        (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_12888.Ctx(__param, _): __param; }).resetQueuedOldSkill();
    };
        atk.dynOnInterrupt = var19;
        return var19;
    }

    public static function __anon_27847(arg0: __ClosureCtx_12886, inf: Entity): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (arg0) { case __ClosureCtx_12886.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_12886.Ctx(_, __param): __param; }).power, null, inf);
        if (a.isSuccess()) {
            inf.bump((switch (arg0) { case __ClosureCtx_12886.Ctx(__param, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_12886.Ctx(_, __param): __param; }).props.bump, Float) * 0.5, 0.0, null);
        }
    }
}
