// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_13531 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Necromant);
}

enum __ClosureCtx_13533 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.Necromant);
}

class Necromant extends en.Mob {
    public static var __eclids: Array<Int> = [47958, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Necromant);

    public var reviveSkill: OldSkill;
    public var reviveSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var nbRevive: Int;
    public var revivedEntities: Array<Entity>;
    public var isFleeing: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.isFleeing = false;
        this.nbRevive = 0;
        super(lvl, x, y, "Necromant", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        this.pfEndMinDist = 2;
        this.revivedEntities = ([] : Array<Entity>);
        this.nbRevive = 0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Necromant {
        var e: en.mob.Necromant = new en.mob.Necromant(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Necromant.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Necromant0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var71: Bool;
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("melee");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, true, null);
        atk.dynOnChargeStart = (__anon_28338).bind(__ClosureCtx_13531.Ctx(inf, atk, this));
        atk.dynOnAttackAnim = (__anon_28339).bind(__ClosureCtx_13531.Ctx(inf, atk, this));
        atk.dynOnChargeComplete = (__anon_28340).bind(__ClosureCtx_13531.Ctx(inf, atk, this));
        atk.dynOnTouchEntity = (__anon_28341).bind(__ClosureCtx_13533.Ctx(inf, this), _);
        var reviveTarget: Array<Entity> = [null];
        this.reviveSkillInf = super.getOldSkillInfos("revive");
        this.reviveSkill = super.createOldSkill("revive", null);
        this.reviveSkill.useSoundsFromMob(this.reviveSkillInf);
        this.reviveSkill.setTimers(this.reviveSkillInf.charge, this.reviveSkillInf.coolDown, this.reviveSkillInf.lockAiAfter);
        this.reviveSkill.dynOnChargeStart = () -> {
        var reviveTarget_: Entity = this.getReviveTarget();
        var var4: Array<Entity> = reviveTarget;
        var4[0] = reviveTarget_;
        var var6: Entity = reviveTarget[0];
        if (var6 == null) {
            this.reviveSkill.interrupt();
            return;
        }
        var loop2: AnimManager = this.spr.get_anim().play(this.reviveSkillInf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(this.reviveSkillInf.chargeAnimSpd, Float);
        }
        this.reviveSkill.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.reviveSkill.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play(this.reviveSkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.reviveSkillInf.execAnimSpd, Float);
        }
    };
        this.reviveSkill.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, this.reviveSkill.getCastSpeed(), null);
        var var16: Entity = reviveTarget[0];
        var var21: { function activateByNecromant(a0: en.mob.Necromant): Entity; } = cast(var16, en.interfaces.INecromancable);
        var revivedEntity: Entity = var21.activateByNecromant(this);
        this._level.lAudio.playEventAt(this.reviveSkill.sfxRelease, (reviveTarget[0].cx + reviveTarget[0].xr) * 24.0, (reviveTarget[0].cy + reviveTarget[0].yr) * 24.0 - reviveTarget[0].hei * 0.5, null, null, null);
        if (revivedEntity != null) {
            this.revivedEntities.push(revivedEntity);
        }
        var var110: en.mob.Necromant = this;
        var110.nbRevive++;
        var nbRevive2: Int = this.nbRevive;
        if (nbRevive2 == 3) {
            Achievements.setAchievement(EAchievement.FEAT_NECROMANT_REVIVE_3_MOBS);
        }
        return;
    };
        inf = super.getOldSkillInfos("placeBarrier");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk1.addFrontCircle(inf.radius, true, inf.props.distance);
        atk1.canUse = function(): Bool {
        var pf: Platform;
        var targetBarrierCx: Int;
        var var5: Int;
        var var22: Int;
        if (this.get_pf() != null) {
            pf = this.get_pf();
            targetBarrierCx = this.getTargetBarrierCx();
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var5 = this.dir;
            } else {
                var5 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return false;
        }
        if (-var5 == -1) {
            var22 = targetBarrierCx - pf.left;
        } else {
            var22 = pf.left + pf.wid - 1 - targetBarrierCx;
        }
        return var22 >= 4;
    };
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var var18: Float;
        var var19: Bool;
        var var43: Bool;
        var var52: Float;
        var targetCx: Int = this.getTargetBarrierCx();
        if (targetCx == -1) {
            atk1.interrupt();
            return;
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            if (!Std.is(e, en.Mob) && !Std.is(e, en.Pet)) {
                if (Std.is(e, en.Hero)) {
                    var18 = e.cx - targetCx;
                    var19 = (var18 < 0.0 ? -var18 : var18) <= (cast(inf.props.range, Int) : Float);
                } else {
                    var19 = false;
                }
                var43 = var19 && this.get_pf().walkY >= e.cy;
            } else {
                var43 = true;
            }
            if (var43) {
                var52 = -(targetCx < e.cx ? -1 : 1) * cast(inf.props.bump, Float);
                e.bump(var52, 0.0, true);
            }
        }
        (new en.inter.NecromantForceField(this._level, targetCx, this.get_pf().walkY, this, cast(inf.props.duration, Float), cast(inf.props.delay, Float))).init();
        return;
    };
    }

    public function getTargetBarrierCx(): Int {
        var var26: Int;
        var var32: Int;
        var var45: Int;
        var dist: Int;
        var var52: Float;
        var var54: Float;
        var var60: Float;
        var var73: Float;
        var var79: Int;
        var var82: Int;
        var var84: Int;
        if (this.aTarget == null || super.get_pf() == null) {
            return -1;
        }
        var propsX: Float = cast(super.getOldSkillInfos("placeBarrier").props.x, Float);
        if (propsX >= 0.0) {
            var26 = Std.int(propsX);
        } else {
            var var27: Int = Std.int(propsX);
            var26 = (propsX == var27 ? var27 : var27 - 1);
        }
        var pf: Platform = super.get_pf();
        var cx2: Int = this.cx;
        var aTarget4: Entity = this.aTarget;
        if (aTarget4 == null) {
            var32 = this.dir;
        } else {
            var32 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var32 == -1) {
            var45 = cx2 - pf.left;
        } else {
            var45 = pf.left + pf.wid - 1 - cx2;
        }
        if (var26 < var45) {
            dist = var26;
        } else {
            dist = var45;
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var52 = 99999.0;
        } else {
            if (aTarget2 == null) {
                var54 = 99999.0;
            } else {
                var60 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var73 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var54 = var60 * var60 + var73 * var73;
            }
            var52 = Math.sqrt(var54);
        }
        if (var52 >= 0.0) {
            var79 = Std.int(var52);
        } else {
            var var80: Int = Std.int(var52);
            var79 = (var52 == var80 ? var80 : var80 - 1);
        }
        if (dist < var79) {
            var82 = dist;
        } else {
            var82 = var79;
        }
        dist = var82;
        var aTarget3: Entity = this.aTarget;
        var cx3: Int = this.cx;
        if (aTarget3 == null) {
            var84 = this.dir;
        } else {
            var84 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        return cx3 + var84 * dist;
    }

    public function getReviveTarget(): Entity {
        var item2: Entity;
        var var29: Float;
        var var110: Float;
        var var116: Float;
        var var129: Float;
        var var37: Bool;
        var var153: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: Entity;
        var aTarget2: Entity;
        var var164: Float;
        var var166: Float;
        var var176: Float;
        var var190: Float;
        var var208: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var item4: Entity;
        var var220: Float;
        var var222: Float;
        var var232: Float;
        var var247: Float;
        var var272: tool.DecisionHelper.DecisionElement;
        var all: Array<Entity> = ([] : Array<Entity>);
        var var7: Array<en.NecromancySpot> = ([] : Array<en.NecromancySpot>);
        for (var15 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11059) : Array<en.NecromancySpot>)) {
            if (var15.canStartNecromancy()) {
                var7.push(var15);
            }
        }
        all = cast all.concat(cast var7);
        var var53: Array<en.mob.BootlegSwordsman> = ([] : Array<en.mob.BootlegSwordsman>);
        for (var18 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 25270) : Array<en.mob.BootlegSwordsman>)) {
            if (var18.canStartNecromancy()) {
                var53.push(var18);
            }
        }
        all = cast all.concat(cast var53);
        var var69: Array<en.mob.BootlegBowman> = ([] : Array<en.mob.BootlegBowman>);
        for (var20 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 14634) : Array<en.mob.BootlegBowman>)) {
            if (var20.canStartNecromancy()) {
                var69.push(var20);
            }
        }
        all = cast all.concat(cast var69);
        var var85: Array<en.mob.BootlegShovelman> = ([] : Array<en.mob.BootlegShovelman>);
        for (var21 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 34558) : Array<en.mob.BootlegShovelman>)) {
            if (var21.canStartNecromancy()) {
                var85.push(var21);
            }
        }
        all = cast all.concat(cast var85);
        var chooser: tool.DecisionHelper = new tool.DecisionHelper((cast all : Array<Dynamic>));
        var chooserElementsCount: Int = chooser.elementsCount;
        for (var99 in 0...chooserElementsCount) {
            if (!chooser.all[var99].out) {
                item2 = chooser.all[var99].item;
                if (item2 == null) {
                    var29 = 99999.0;
                } else {
                    if (item2 == null) {
                        var110 = 99999.0;
                    } else {
                        var116 = this.cx + this.xr - (item2.cx + item2.xr);
                        var129 = this.cy + this.yr - 0.020833333333333332 * this.hei - (item2.cy + item2.yr - 0.020833333333333332 * item2.hei);
                        var110 = var116 * var116 + var129 * var129;
                    }
                    var29 = Math.sqrt(var110);
                }
                var37 = var29 > this.reviveSkillInf.radius;
            } else {
                var37 = false;
            }
            if (var37) {
                chooser.all[var99].out = true;
            }
        }
        if (this.aTarget != null) {
            var chooserElementsCount2: Int = chooser.elementsCount;
            for (var144 in 0...chooserElementsCount2) {
                if (!chooser.all[var144].out) {
                    var153 = chooser.all[var144];
                    score2 = var153.score;
                    item3 = chooser.all[var144].item;
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var164 = 99999.0;
                    } else {
                        if (aTarget2 == null) {
                            var166 = 99999.0;
                        } else {
                            var176 = item3.cx + item3.xr - (aTarget2.cx + aTarget2.xr);
                            var190 = item3.cy + item3.yr - 0.020833333333333332 * item3.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                            var166 = var176 * var176 + var190 * var190;
                        }
                        var164 = Math.sqrt(var166);
                    }
                    var153.score = score2 + -var164;
                }
            }
        }
        var chooserElementsCount3: Int = chooser.elementsCount;
        for (var199 in 0...chooserElementsCount3) {
            if (!chooser.all[var199].out) {
                var208 = chooser.all[var199];
                score3 = var208.score;
                item4 = chooser.all[var199].item;
                if (item4 == null) {
                    var220 = 99999.0;
                } else {
                    if (item4 == null) {
                        var222 = 99999.0;
                    } else {
                        var232 = this.cx + this.xr - (item4.cx + item4.xr);
                        var247 = this.cy + this.yr - 0.020833333333333332 * this.hei - (item4.cy + item4.yr - 0.020833333333333332 * item4.hei);
                        var222 = var232 * var232 + var247 * var247;
                    }
                    var220 = Math.sqrt(var222);
                }
                var208.score = score3 + -var220;
            }
        }
        var chooserElementsCount4: Int = chooser.elementsCount;
        for (var256 in 0...chooserElementsCount4) {
            if (!chooser.all[var256].out) {
                chooser.all[var256].item;
                var272 = chooser.all[var256];
                var272.score += Math.random() * 3.0;
            }
        }
        return chooser.getBest();
    }

    public function isInDangerFrom(aTarget: Entity): Bool {
        var var5: Float;
        var var22: Float;
        var var28: Float;
        var var41: Float;
        if (this.isOnScreen && aTarget != null) {
            if (aTarget.get_pf() != super.get_pf()) {
                if (aTarget == null) {
                    var5 = 99999.0;
                } else {
                    if (aTarget == null) {
                        var22 = 99999.0;
                    } else {
                        var28 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                        var41 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                        var22 = var28 * var28 + var41 * var41;
                    }
                    var5 = Math.sqrt(var22);
                }
            } else {
                return true;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return var5 <= cast(this._infos.props.near, Float);
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var var5: LevelMap;
        var var34: LevelMap;
        var cx2: Int;
        var var36: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var60: LevelMap;
        var var62: Int;
        var var63: Int;
        var cx3: Int;
        var pf: Platform;
        var aTarget2: Entity;
        var var83: Int;
        var var97: Int;
        var var24: Bool;
        var move2: tool.AutoMove;
        var pf2: Platform;
        var aTarget3: Entity;
        var var104: Int;
        var var119: Int;
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        this.isFleeing = false;
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            if (this._level != null) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    if (this._level == null) {
                        var34 = null;
                    } else {
                        var34 = this._level.map;
                    }
                    cx2 = this.cx;
                    var36 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var34.wid || var36 < 0 || var36 >= var34.hei || var34.collisions[cx2 + var36 * var34.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var60 = null;
                                } else {
                                    var60 = this._level.map;
                                }
                                var62 = this.cx;
                                var63 = this.cy;
                                var20 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var60 = null;
                            } else {
                                var60 = this._level.map;
                            }
                            var62 = this.cx;
                            var63 = this.cy;
                            var20 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
            if (var20 && this.isInDangerFrom(this.aTarget) && super.get_pf() != null) {
                cx3 = this.cx;
                pf = super.get_pf();
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var83 = this.dir;
                } else {
                    var83 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (-var83 == -1) {
                    var97 = pf.left;
                } else {
                    var97 = pf.left + pf.wid - 1;
                }
                var24 = cx3 != var97;
            } else {
                var24 = false;
            }
            if (var24) {
                move2 = this.move;
                pf2 = super.get_pf();
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var104 = this.dir;
                } else {
                    var104 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (-var104 == -1) {
                    var119 = pf2.left;
                } else {
                    var119 = pf2.left + pf2.wid - 1;
                }
                move2.goto(var119, this.cy);
                this.isFleeing = true;
            } else {
                super.lookAt(this.aTarget);
                this.move.stop();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function fixedUpdate(): Void {
        var var10: Bool;
        var var25: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var41: Bool;
        super.fixedUpdate();
        if (!super.aiLocked() && this.reviveSkill.isReady()) {
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1900019712)) {
                var10 = true;
            } else {
                var25 = Math.ffloor(var21 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1900019712);
                if (get2 == null || var25 >= get2.frames || !false) {
                    if (var25 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var25;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1900019712, var25);
                            cd2.fastCheck.set(1900019712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var41 = !var10;
        } else {
            var41 = false;
        }
        if (var41 && this.getReviveTarget() != null) {
            this.reviveSkill.prepare(null);
        }
    }

    public override function postUpdate(): Void {
        var hasChanged: Bool = false;
        if (this.isFleeing && !super.hasSkillCharging()) {
            var var9: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var9) {
                this.onDirChange(var9);
            }
            this.dir = var9;
            hasChanged = true;
        }
        super.postUpdate();
        if (hasChanged) {
            var var16: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var16) {
                this.onDirChange(var16);
            }
            this.dir = var16;
        }
    }

    public override function onDie(): Void {
        super.onDie();
        for (entity in this.revivedEntities) {
            if (entity.life > 0 && !entity.destroyed) {
                entity.kill();
            }
        }
        this.revivedEntities = ([] : Array<Entity>);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Necromant.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Necromant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var revivedEntities2: Array<Entity> = cast this.revivedEntities;
        if (revivedEntities2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var20: Int = revivedEntities2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in revivedEntities2) {
                __ctx.addKnownRef(var10);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("revivedEntities");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Necromant.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.nbRevive = 0;
        this.isFleeing = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<Entity>;
        var e0: Entity;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var19 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Entity>);
            var var30: Int = var19 - 1;
            for (var11 in 0...var30) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var8[var11] = e0;
            }
        }
        this.revivedEntities = var8;
    }

    public static function __anon_28338(inf: __ClosureCtx_13531): Void {
        var loop2: AnimManager = (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13531.Ctx(__param, _, _): __param; }).chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13531.Ctx(__param, _, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_13531.Ctx(_, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).isFleeing = false;
    }

    public static function __anon_28339(inf: __ClosureCtx_13531): Void {
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13531.Ctx(__param, _, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13531.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_13531.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_28340(inf: __ClosureCtx_13531): Void {
        (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).xr) * 24.0 + (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).dir * (switch (inf) { case __ClosureCtx_13531.Ctx(__param, _, _): __param; }).radius * 24.0, ((switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).hei * 0.5, (switch (inf) { case __ClosureCtx_13531.Ctx(_, _, __param): __param; }).dir, 0.75, (switch (inf) { case __ClosureCtx_13531.Ctx(_, __param, _): __param; }).getCastSpeed(), null);
    }

    public static function __anon_28341(inf: __ClosureCtx_13533, this_: Entity): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (inf) { case __ClosureCtx_13533.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_13533.Ctx(__param, _): __param; }).power, null, this_);
        if (a.isSuccess()) {
            this_.bump((switch (inf) { case __ClosureCtx_13533.Ctx(_, __param): __param; }).dir * cast((switch (inf) { case __ClosureCtx_13533.Ctx(__param, _): __param; }).props.bump, Float), -0.2, null);
        }
    }
}
