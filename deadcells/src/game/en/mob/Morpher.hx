// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13511;
class Morpher extends en.Mob {
    public static var __eclids: Array<Int> = [35982, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Morpher);

    public var mobACount: Int;
    public var mobBCount: Int;
    public var shootCount: Int;
    public var phase: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shootCount = 0;
        this.mobBCount = 0;
        this.mobACount = 0;
        super(lvl, x, y, "Morpher", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.phase = 0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Morpher {
        var e: en.mob.Morpher = new en.mob.Morpher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function willMorph(): Bool {
        var phase2: Int = this.phase;
        switch (phase2) {
            case 0:
                return false;
            case 1, 2, 3:
                return true;
            default:
                return false;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/morpher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/morpher_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("explodeLoad", 21, 2.5, () -> this.phase == 3, true, null);
        this.spr.get_anim().registerStateAnim("explodeLoad", 20, cast 1, () -> this.phase == 2, true, null);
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
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "explodeLoad", "idleExplodeLoad", null, null, null);
        var var115: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var115;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> this.phase == 0;
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = (__anon_28324).bind(__ClosureCtx_13511.Ctx(atk, this));
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("morph");
        var durationS: Null<Float> = inf1.props.duration;
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.dynOnInterrupt = (_arg) -> this.phase = 0;
        s.dynOnChargeStart = () -> this.phase = 2;
        s.dynOnCharging = (inf) -> this._level.fx.morpherAnnounce((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf1.radius * 24.0, inf, 14361636, 16760576);
        s.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().stopWithStateAnims();
        this.lockAiS(99999.0);
        this.phase = 3;
        this.setLocksAround(cast 10);
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(664797184);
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
                    cdInst = new tool.Cooldown.CdInst(664797184, var34);
                    cd2.fastCheck.set(664797184, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var var53: Float = cast(inf2.props.max, Int) / cast(inf2.props.count, Int);
        this.shootCount = Std.int((var53 > 0.0 ? var53 + 0.5 : (var53 < 0.0 ? var53 - 0.5 : 0.0)));
        s = super.createOldSkill(inf2.id, null);
        s.setTimers(0.0, 0.85 * cast(durationS, Float) / this.shootCount, null);
        var baseAng: Array<Float> = [Math.random() * 6.28];
        s.dynOnExecute = (inf) -> {
        var power3: Dynamic;
        var brutalityTier2: Int;
        var var28: en.mob.Morpher;
        var survivalTier2: Int;
        var var29: Int;
        var var30: en.mob.Morpher;
        var tacticTier2: Int;
        var var33: Float;
        var var34: Int;
        var atk: tool.atk.AttackData;
        var var56: Float;
        var var57: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var propsSpeed: Null<Float>;
        var var62: Float;
        var b: en.bu.MagicBall;
        var n: Null<Int> = inf2.props.count;
        for (i in 0...cast(n, Int)) {
            power3 = inf2.power;
            brutalityTier2 = this.brutalityTier;
            var28 = this;
            survivalTier2 = var28.survivalTier;
            var29 = brutalityTier2 + var28.survivalTier;
            var30 = this;
            tacticTier2 = var30.tacticTier;
            var33 = (var29 + var30.tacticTier) / 3.0;
            var34 = Std.int(var33);
            atk = tool.atk.AttackUtils.createFromMob(this, power3, var34);
            var56 = baseAng[0] + 6.28 * i / cast(n, Int) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
            var57 = inf2;
            props2 = var57.props;
            propsSpeed = var57.props.speed;
            var62 = 0.9 + Math.random() * 0.20000000000000007;
            b = new en.bu.MagicBall(this, atk, var56, cast(propsSpeed, Float) * var62, 10771309);
            b.init();
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.ignoreWalls = true;
        }
        var var73: en.mob.Morpher = this;
        var73.shootCount--;
        var var76: Array<Float> = baseAng;
        var76[0] = var76[0] + (0.3 + Math.random() * 0.2);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("mobA");
        this.mobACount = cast(inf3.props.count, Int);
        s = super.createOldSkill(inf3.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf3.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var var19: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, var19);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var var43: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf3.props.mob, h._level, g.cx, g.cy, Std.int(var43));
        e.setNemesisTarget(h);
        return;
        };
        var var35: en.mob.Morpher = this;
        var35.mobACount--;
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("mobB");
        this.mobBCount = cast(inf4.props.count, Int);
        s = super.createOldSkill(inf4.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf4.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var var19: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, var19);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var var43: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf4.props.mob, h._level, g.cx, g.cy, Std.int(var43));
        e.setNemesisTarget(h);
        return;
        };
        var var35: en.mob.Morpher = this;
        var35.mobBCount--;
        return;
    };
        super.getOldSkill("morph").active = false;
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (x == 8) {
            this.setLocksAround();
        }
        super.setAffectS(x, sec, v, ignoreResist);
    }

    public override function behaviourAi(): Void {
        var var8: Float;
        var var20: Float;
        var var27: Float;
        var var40: Float;
        var pf: Platform;
        var var47: Int;
        var tx: Int;
        var h: en.Hero = this._level.game.hero;
        if (h != null && h.life > 0 && !h.destroyed && this.willMorph()) {
            if (h == null) {
                var8 = 99999.0;
            } else {
                if (h == null) {
                    var20 = 99999.0;
                } else {
                    var27 = this.cx + this.xr - (h.cx + h.xr);
                    var40 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var20 = var27 * var27 + var40 * var40;
                }
                var8 = Math.sqrt(var20);
            }
            if (var8 <= 10.0 && super.get_pf() != null) {
                pf = super.get_pf();
                if (h == null) {
                    var47 = this.dir;
                } else {
                    var47 = ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (-var47 == -1) {
                    tx = pf.left;
                } else {
                    tx = pf.left + pf.wid - 1;
                }
                if (this.cx == tx && this.cy == this.cy) {
                    super.lookAtDelayed(h);
                } else {
                    this.move.goto(tx, this.cy);
                }
            }
        } else {
            super.behaviourAi();
        }
    }

    public function setLocksAround(sec: Float = 0.0): Void {
        var eCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var eCd2: tool.Cooldown;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.willMorph()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                if (!e.willMorph()) {
                    if (sec <= 0.0) {
                        eCd = e.cd;
                        get2 = eCd.fastCheck.get(662700032);
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        eCd2 = e.cd;
                        var38 = Math.ffloor(sec * e.cd.baseFps * 1000.0) / 1000.0;
                        get3 = eCd2.fastCheck.get(662700032);
                        if (get3 != null && var38 < get3.frames && false) {
                            continue;
                        }
                        if (var38 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                eCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                eCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var38;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(662700032, var38);
                                eCd2.fastCheck.set(662700032, cdInst);
                                eCd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onDie(): Void {
        this.setLocksAround();
        super.onDie();
    }

    public override function fixedUpdate(): Void {
        var var8: Float;
        var var9: Float;
        var var11: Float;
        var var65: Float;
        var var17: Bool;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var155: Float;
        var var178: Float;
        var var32: Bool;
        var eCd: tool.Cooldown;
        var eCd2: tool.Cooldown;
        var var187: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get4: Dynamic;
        var var194: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var33: LevelMap;
        var var212: LevelMap;
        var cx2: Int;
        var var217: Int;
        var yr2: Float;
        var var35: LevelMap;
        var var260: Bool;
        var var242: LevelMap;
        var var244: Int;
        var var245: Int;
        var var43: Bool;
        var var276: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var296: Bool;
        var var308: LevelMap;
        var var311: LevelMap;
        var cx3: Int;
        var var316: Int;
        var yr3: Float;
        var var336: LevelMap;
        var var370: Bool;
        var var350: LevelMap;
        var var352: Int;
        var var353: Int;
        var eCd3: tool.Cooldown;
        var var450: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (!this.willMorph() && super.getOldSkill("morph").active) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                if (gameHero == null) {
                    var9 = 99999.0;
                } else {
                    var11 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var65 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var9 = var11 * var11 + var65 * var65;
                }
                var8 = Math.sqrt(var9);
            }
            var17 = var8 <= 15.0;
        } else {
            var17 = false;
        }
        if (var17) {
            var viewport2: Viewport = this._level.viewport;
            var var76: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
            var9 = (var76 < 0.0 ? -var76 : var76);
            if ((viewport2.wid >> 1) + -5 >= var9) {
                var9 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
                var20 = (var9 < 0.0 ? -var9 : var9) <= ((viewport2.hei >> 1) + -5 : Float);
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20 && !this.cd.fastCheck.exists(662700032)) {
            var cd2: tool.Cooldown = this.cd;
            var9 = (0.5 + Math.random() * 0.5) * this.cd.baseFps * 1000.0;
            var9 = Math.ffloor(var9);
            var9 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(696254464);
            if (get2 == null || var9 >= get2.frames || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(696254464, var9);
                        cd2.fastCheck.set(696254464, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.phase = 1;
            var cd3: tool.Cooldown = this.cd;
            var9 = (7.0 + Math.random()) * this.cd.baseFps * 1000.0;
            var9 = Math.ffloor(var9);
            var9 /= 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(662700032);
            if (get3 == null || var9 >= get3.frames || !false) {
                if (var9 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var9;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(662700032, var9);
                        cd3.fastCheck.set(662700032, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            super.lookAt(this._level.game.hero);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                if (e != this) {
                    if (e == null) {
                        var9 = 99999.0;
                        var155 = 99999.0;
                    } else {
                        if (e == null) {
                            var9 = 99999.0;
                        } else {
                            var11 = this.cx;
                            var11 += this.xr;
                            var11 -= e.cx + e.xr;
                            var178 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var9 = var11 * var11 + var178 * var178;
                        }
                        var155 = Math.sqrt(var9);
                    }
                    var32 = var155 <= 20.0;
                } else {
                    var32 = false;
                }
                if (var32) {
                    eCd = e.cd;
                    eCd2 = e.cd;
                    var9 = Math.random();
                    var187 = 9.0 + var9;
                    var9 = eCd2.baseFps;
                    var9 = Math.ffloor(var187 * eCd2.baseFps * 1000.0);
                    var9 /= 1000.0;
                    fastCheck2 = eCd.fastCheck;
                    get4 = eCd.fastCheck.get(662700032);
                    var194 = get4;
                    if (var194 != null && var9 < var194.frames && false) {
                        continue;
                    }
                    if (var9 <= 0.0 && var194 != null) {
                        if (var194 != null) {
                            eCd.cdList.remove(var194);
                            var9 = 0.0;
                            var194.frames = 0.0;
                            eCd.fastCheck.remove(var194.k);
                        }
                    } else {
                        if (var194 != null) {
                            var194.frames = var9;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(662700032, var9);
                            eCd.fastCheck.set(662700032, cdInst3);
                            eCd.cdList.push(cdInst3);
                        }
                    }
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var33 = null;
            } else {
                var33 = this._level.map;
            }
            if (var33 != null) {
                if (this._level == null) {
                    var212 = null;
                } else {
                    var212 = this._level.map;
                }
                cx2 = this.cx;
                var217 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var212.wid || var217 < 0 || var217 >= var212.hei || var212.collisions[cx2 + var217 * var212.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var35 = null;
                    } else {
                        var35 = this._level.map;
                    }
                    var9 = var35.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var9 && this.dy == 0.0) {
                        var260 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var242 = null;
                            } else {
                                var242 = this._level.map;
                            }
                            var244 = this.cx;
                            var245 = this.cy;
                            var260 = var244 >= 0 && var244 < var242.wid && var245 >= 0 && var245 < var242.hei && var242.collisions[var244 + var245 * var242.wid] & 512 != 0;
                        } else {
                            var260 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var242 = null;
                        } else {
                            var242 = this._level.map;
                        }
                        var244 = this.cx;
                        var245 = this.cy;
                        var260 = var244 >= 0 && var244 < var242.wid && var245 >= 0 && var245 < var242.hei && var242.collisions[var244 + var245 * var242.wid] & 512 != 0;
                    } else {
                        var260 = false;
                    }
                }
            } else {
                var260 = false;
            }
        } else {
            var260 = false;
        }
        if (var260 && this.cd.fastCheck.exists(696254464)) {
            var cd4: tool.Cooldown = this.cd;
            var var268: Float = 99999.0 * this.cd.baseFps;
            if (cd4.fastCheck.exists(698351616)) {
                var43 = true;
            } else {
                var276 = Math.ffloor(var268 * 1000.0) / 1000.0;
                get5 = cd4.fastCheck.get(698351616);
                if (get5 == null || var276 >= get5.frames || !false) {
                    if (var276 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var276;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(698351616, var276);
                            cd4.fastCheck.set(698351616, cdInst4);
                            cd4.cdList.push(cdInst4);
                        }
                    }
                }
                var43 = false;
            }
            var296 = !var43;
        } else {
            var296 = false;
        }
        if (var296) {
            this._level.fx.warnSpecialSkill(this);
            super.lockAiS(0.6);
            this.move.stop();
        }
        if (this.phase == 1 && !this.cd.fastCheck.exists(696254464)) {
            if (this._level != null) {
                if (this._level == null) {
                    var308 = null;
                } else {
                    var308 = this._level.map;
                }
                if (var308 != null) {
                    if (this._level == null) {
                        var311 = null;
                    } else {
                        var311 = this._level.map;
                    }
                    cx3 = this.cx;
                    var316 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var311.wid || var316 < 0 || var316 >= var311.hei || var311.collisions[cx3 + var316 * var311.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var336 = null;
                        } else {
                            var336 = this._level.map;
                        }
                        var11 = var336.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var11 && this.dy == 0.0) {
                            var370 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var350 = null;
                                } else {
                                    var350 = this._level.map;
                                }
                                var352 = this.cx;
                                var353 = this.cy;
                                var370 = var352 >= 0 && var352 < var350.wid && var353 >= 0 && var353 < var350.hei && var350.collisions[var352 + var353 * var350.wid] & 512 != 0;
                            } else {
                                var370 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var350 = null;
                            } else {
                                var350 = this._level.map;
                            }
                            var352 = this.cx;
                            var353 = this.cy;
                            var370 = var352 >= 0 && var352 < var350.wid && var353 >= 0 && var353 < var350.hei && var350.collisions[var352 + var353 * var350.wid] & 512 != 0;
                        } else {
                            var370 = false;
                        }
                    }
                } else {
                    var370 = false;
                }
            } else {
                var370 = false;
            }
        } else {
            var370 = false;
        }
        if (var370 && !super.hasSkillCharging() && !super.isUnconscious()) {
            super.getOldSkill("morph").prepare(null);
        }
        if (this.phase == 3) {
            this._level.viewport.shakeS(0.2, 0.2, 0.1);
            this.sprScaleX = 0.9 + Math.random() * 0.20000000000000007;
            this.sprScaleY = 0.9 + Math.random() * 0.20000000000000007;
            if (this.mobACount > 0 && super.getOldSkill("mobA").isReady()) {
                super.getOldSkill("mobA").prepare(null);
            }
            if (this.mobBCount > 0 && super.getOldSkill("mobB").isReady()) {
                super.getOldSkill("mobB").prepare(null);
            }
            if (this.shootCount > 0 && super.getOldSkill("shoot").isReady()) {
                super.getOldSkill("shoot").prepare(null);
            }
            if (!this.cd.fastCheck.exists(664797184)) {
                super.kill();
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                    if (e.life > 0 && !e.destroyed) {
                        eCd3 = e.cd;
                        var450 = Math.ffloor((10.0 + Math.random() * 3.0) * e.cd.baseFps * 1000.0) / 1000.0;
                        get6 = eCd3.fastCheck.get(662700032);
                        if (get6 != null && var450 < get6.frames && false) {
                            continue;
                        }
                        if (var450 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                eCd3.cdList.remove(get6);
                                get6.frames = 0.0;
                                eCd3.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var450;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(662700032, var450);
                                eCd3.fastCheck.set(662700032, cdInst5);
                                eCd3.cdList.push(cdInst5);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Morpher.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Morpher.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var mobACount2: Int = this.mobACount;
        if (mobACount2 >= 0 && mobACount2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = mobACount2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), mobACount2);
            @:privateAccess out4.pos += 4;
        }
        var mobBCount2: Int = this.mobBCount;
        if (mobBCount2 >= 0 && mobBCount2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = mobBCount2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), mobBCount2);
            @:privateAccess out7.pos += 4;
        }
        var shootCount2: Int = this.shootCount;
        if (shootCount2 >= 0 && shootCount2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = shootCount2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), shootCount2);
            @:privateAccess out10.pos += 4;
        }
        var phase2: Int = this.phase;
        if (phase2 >= 0 && phase2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = phase2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), phase2);
            @:privateAccess out13.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mobACount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mobBCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("shootCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("phase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Morpher.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.mobACount = 0;
        this.mobBCount = 0;
        this.shootCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobACount = var11;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var20: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var22: Int = input3.get(inPos3);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobBCount = var22;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var31: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var33: Int = input4.get(inPos4);
        if (var33 == 128) {
            var33 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootCount = var33;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var42: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var v0: Int = input5.get(inPos5);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.phase = v0;
    }

    public static function __anon_28324(atk: __ClosureCtx_13511): Void {
        (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13511.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).dir, 0.75, (switch (atk) { case __ClosureCtx_13511.Ctx(__param, _): __param; }).getCastSpeed(), null);
    }
}
