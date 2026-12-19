// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

class Harpy extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Harpy {
        var e: en.mob.Harpy = new en.mob.Harpy(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35335, 32068, 38538];
    public var attach: tool.FPoint;
    public var wander: tool.FPoint;
    public var flee: OldSkill;
    public var side: Int;
    public var remainingDist: Float;
    public var chargeAng: Float;
    public var chargeSpeed: Float;
    public var charging: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.charging = false;
        this.remainingDist = 0.0;
        super(lvl, x, y, "Harpy", dmgTier, lifeTier);
        this.radius = 24.0;
        this.hei = 84.0;
        this.resetPhysicData();
        this.wander = new tool.FPoint(0.0, 0.0);
        this.side = 0;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Harpy);

    public override function canHaveRepellingWith(e: Entity): Bool {
        return Std.is(e, en.mob.Harpy);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Harpy.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Harpy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var loader: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        loader = null;
                    } else {
                        loader = this._level.map;
                    }
                    groundYr = loader.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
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
            return this.isUnconscious();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 10, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var loader: LevelMap;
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
                        loader = null;
                    } else {
                        loader = this._level.map;
                    }
                    groundYr = loader.getGroundYr(this.cx, this.cy, this.xr, this.yr);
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
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.get_mvFly() != null && this.get_mvFly().speed > 0.1);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("idle", "stun", "idleToStun", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "idleToWalk", null, null, null);
        this.spr.get_anim().registerTransition("walk", "idle", "walkToIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "*", "stunToWalk", null, null, null);
        this.spr.get_anim().registerTransition("hit", "fall", "hitToFall", null, null, null);
        this.spr.get_anim().registerTransition("atkMelee", "walk", "meleeToWalk", null, null, null);
    }

    public function resetPhysicData(): Void {
        super.disableAllPhysics(true);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.baseWeight = cast(this._infos.weight, Float);
        this.frict = 0.92;
        this.circularRepel = 0.02;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        this.chargeSpeed = cast(inf.props.speed, Float);
        atk.addFrontRect(inf.radius, 1.0, cast 1, null, null);
        atk.canUseOn = function(e: Entity): Bool {
        var var6: LevelMap;
        if (!this.charging && !this.cd.fastCheck.exists(1711276032)) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
        } else {
            return false;
        }
        var arg0Cx: Int = this.cx;
        var arg0Cy: Int = this.cy;
        return !(arg0Cx < 0 || arg0Cx >= var6.wid || arg0Cy < 0 || arg0Cy >= var6.hei || var6.collisions[arg0Cx + arg0Cy * var6.wid] & 1 != 0);
    };
        atk.dynOnChargeStart = () -> {
        if (this.get_mvFly() != null) {
            var speed2: Float = this.get_mvFly().speed;
            if (speed2 > 0.1) {
                this.spr.get_anim().play("walkToLoad", null, null);
            } else {
                this.spr.get_anim().play("idletoDash", null, null);
            }
        } else {
            this.spr.get_anim().play("idletoDash", null, null);
        }
        this.cancelVelocities();
        this.move.stop();
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var var23: Float;
        var aTarget2: Entity;
        var var27: Int;
        var var33: Float;
        var var41: Int;
        this._level.fx.chargeCaster(this, this_, 16711680);
        if (this.shouldDecideAttackAngle(atk)) {
            this.decideChargeAng();
        } else {
            var chargeF2: Float = atk.chargeF;
            if (chargeF2 > 0.0) {
                var23 = atk.framesToSec(atk.chargeF);
            } else {
                var23 = 0.0;
            }
            if (var23 > 0.35) {
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var27 = this.dir;
                } else {
                    var33 = this.cx + this.xr;
                    var27 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var33 * 24.0 ? -1 : 1);
                }
                var41 = (var27 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var41) {
                    this.onDirChange(var41);
                }
                this.dir = var41;
            }
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var var15: Int;
        this.spr.get_anim().play("atkDash", null, null).loop(null);
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf.props.distance, Float);
        var aTarget2: Entity = this.aTarget;
        var var31: en.mob.Harpy = this;
        if (aTarget2 == null) {
            var15 = this.dir;
        } else {
            var var37: Float = this.cx + this.xr;
            var15 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var37 * 24.0 ? -1 : 1);
        }
        var31.side = var15;
        this.move.stop();
        this.cancelVelocities();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.canUse = () -> !this.cd.fastCheck.exists(559939584);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
        this.move.stop();
        var var26: en.mob.Harpy = this;
        var26.dx *= 0.03;
        var var28: en.mob.Harpy = this;
        var28.dy *= 0.03;
        atk1.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play("walkToLoadMelee", null, null);
        play2.play("loadMeleeLoop", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnimTop("FxHarpy/fxAtkMelee", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        this.spr.get_anim().play("atkMelee", null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf2.id, this, this.onFlee);
        this.flee.setTimers(inf2.charge, inf2.coolDown, null);
    }

    public function decideChargeAng(): Void {
        var var25: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var25 = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            var25 = true;
        }
        if (var25) {
            super.interruptSkills();
            return;
        }
        var angRange: Float = 1.2;
        var aTarget4: Entity = this.aTarget;
        var var27: Int;
        if (aTarget4 == null) {
            var27 = this.dir;
        } else {
            var27 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var27 == 1) {
            var aTarget2: Entity = this.aTarget;
            var var38: Float;
            if (aTarget2 == null) {
                var38 = 0.0;
            } else {
                var38 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var var73: Float = var38;
            while (var73 < -3.141592653589793) {
                var73 += 6.283185307179586;
            }
            while (var73 > 3.141592653589793) {
                var73 -= 6.283185307179586;
            }
            var var80: Float = 0.0;
            while (var80 < -3.141592653589793) {
                var80 += 6.283185307179586;
            }
            while (var80 > 3.141592653589793) {
                var80 -= 6.283185307179586;
            }
            var var86: Float = var73 - var80;
            while (var86 < -3.141592653589793) {
                var86 += 6.283185307179586;
            }
            while (var86 > 3.141592653589793) {
                var86 -= 6.283185307179586;
            }
            var var93: Float = -angRange * 0.5;
            var var94: Float = angRange * 0.5;
            var var95: Float;
            if (var86 < var93) {
                var95 = var93;
            } else {
                if (var94 < var86) {
                    var95 = var94;
                } else {
                    var95 = var86;
                }
            }
            this.chargeAng = var95;
        } else {
            var aTarget5: Entity = this.aTarget;
            var var97: Float;
            if (aTarget5 == null) {
                var97 = 0.0;
            } else {
                var97 = Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var var133: Float = var97;
            while (var133 < -3.141592653589793) {
                var133 += 6.283185307179586;
            }
            while (var133 > 3.141592653589793) {
                var133 -= 6.283185307179586;
            }
            var var141: Float = 3.14;
            while (var141 < -3.141592653589793) {
                var141 += 6.283185307179586;
            }
            while (var141 > 3.141592653589793) {
                var141 -= 6.283185307179586;
            }
            var var148: Float = var133 - var141;
            while (var148 < -3.141592653589793) {
                var148 += 6.283185307179586;
            }
            while (var148 > 3.141592653589793) {
                var148 -= 6.283185307179586;
            }
            var var157: Float = -angRange * 0.5;
            var var159: Float = angRange * 0.5;
            var var17: Float;
            if (var148 < var157) {
                var17 = var157;
            } else {
                if (var159 < var148) {
                    var17 = var159;
                } else {
                    var17 = var148;
                }
            }
            this.chargeAng = 3.14 + var17;
        }
        var aTarget6: Entity = this.aTarget;
        var var163: Int;
        if (aTarget6 == null) {
            var163 = this.dir;
        } else {
            var163 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var177: Int = (var163 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var177) {
            this.onDirChange(var177);
        }
        this.dir = var177;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chargeAng, 240.0, 0.3, 12877850, null);
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.1;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(559939584, (1.2 + Math.random() * 1.0000000000000002) * this.cd.baseFps, false);
        super.cancelVelocities();
        var aTarget2: Entity = this.aTarget;
        var var42: Float;
        if (aTarget2 == null) {
            var42 = 0.0;
        } else {
            var42 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var a: Float = 3.14 + var42 + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        var s: Float = 0.25 + Math.random() * 0.15000000000000002;
        super.bump(Math.cos(a) * s, Math.sin(a) * s, null);
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var12: Bool;
        var var13: Null<Int>;
        var var2: Entity;
        var var20: Bool;
        if (var3 < (cast 15) * 0.7) {
            var12 = false;
            var13 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var20 = false;
            } else {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var20 = eCx < 0 || eCx >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[eCx + eCy * var17.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var20) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var125: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var138: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var147: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var160: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var13 != null) {
            var var161: Int = var125;
            var var30: Int = var138;
            var var31: Int = var147;
            var var32: Int = var160;
            var var163: LevelMap;
            if (this._level == null) {
                var163 = null;
            } else {
                var163 = this._level.map;
            }
            var var23: LevelMap;
            var var38: Bool;
            if (var125 >= 0 && var125 < var163.wid && var138 >= 0 && var138 < var163.hei) {
                if (var125 < 0 || var125 >= var163.wid || var138 < 0 || var138 >= var163.hei || var163.collisions[var125 + var138 * var163.wid] & 1 != 0 && var163.collisions[var125 + var138 * var163.wid] & 4 == 0) {
                    if (var12) {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                            if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                                if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
                if (var12) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                        if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                            if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
                var var249: LevelMap;
                if (this._level == null) {
                    var249 = null;
                } else {
                    var249 = this._level.map;
                }
                var var251: Int;
                var251 = cast(var13, Int);
                var var254: Int;
                var254 = var125 + var138 * var249.wid;
                if (var254 >= var249.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var249.fastSpots[var254];
                    if (var42 != null) {
                        var var259: Int;
                        if (var251 > 31) {
                            var259 = var42.high;
                        } else {
                            var259 = var42.low;
                        }
                        var41 = var259 & 1 << var251 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = true;
            }
            var var375: Bool;
            if (var41) {
                var var265: LevelMap;
                if (this._level == null) {
                    var265 = null;
                } else {
                    var265 = this._level.map;
                }
                var var36: LevelMap;
                var var44: Bool;
                if (var147 >= 0 && var147 < var265.wid && var160 >= 0 && var160 < var265.hei) {
                    if (var147 < 0 || var147 >= var265.wid || var160 < 0 || var160 >= var265.hei || var265.collisions[var147 + var160 * var265.wid] & 1 != 0 && var265.collisions[var147 + var160 * var265.wid] & 4 == 0) {
                        if (var12) {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                                if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                    if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                        var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                    if (var12) {
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                            if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                    var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                var var45: Bool;
                if (!var44) {
                    var var356: LevelMap;
                    if (this._level == null) {
                        var356 = null;
                    } else {
                        var356 = this._level.map;
                    }
                    var var358: Int;
                    var358 = cast(var13, Int);
                    var var361: Int;
                    var361 = var147 + var160 * var356.wid;
                    if (var361 >= var356.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var366: SpotFlags;
                        var366 = var356.fastSpots[var361];
                        if (var366 != null) {
                            var var370: Int;
                            if (var358 > 31) {
                                var370 = var366.high;
                            } else {
                                var370 = var366.low;
                            }
                            var45 = var370 & 1 << var358 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var375 = !var45;
            } else {
                var375 = true;
            }
            if (var375) {
                return false;
            }
            var var378: Int = var160 - var138;
            var var379: Int = var147 - var125;
            var var381: Int = (var378 < 0 ? -var378 : var378);
            var var383: Int = (var379 < 0 ? -var379 : var379);
            var var384: Bool = var381 > var383;
            if (var381 > var383) {
                var161 = var138;
                var30 = var125;
                var31 = var160;
                var32 = var147;
            }
            if (var31 < var161) {
                var var385: Int;
                var385 = var161;
                var161 = var31;
                var31 = var385;
                var var386: Int;
                var386 = var30;
                var30 = var32;
                var32 = var386;
            }
            var var387: Int = var31 - var161;
            var var388: Int = var32 - var30;
            var var390: Int = Math.floor((var32 - var30 < 0 ? -var388 : var388));
            var var394: Int = Math.floor(var387 / 2.0);
            var var49: Int = var30;
            var var50: Int = (var30 < var32 ? 1 : -1);
            var var395: Bool = true;
            if (var384) {
                var var52: Int;
                var52 = var31 + 1;
                for (var396 in var161...var52) {
                    var var398: LevelMap;
                    if (var2._level == null) {
                        var398 = null;
                    } else {
                        var398 = var2._level.map;
                    }
                    var var431: LevelMap;
                    var var58: Bool;
                    if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                        var var417: Bool;
                        if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                            var wid2: Int;
                            wid2 = var398.wid;
                            var417 = var398.collisions[var49 + var396 * var398.wid] & 1 != 0;
                        } else {
                            var417 = true;
                        }
                        if (var417) {
                            var wid3: Int;
                            wid3 = var398.wid;
                            if (var398.collisions[var49 + var396 * var398.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var431 = null;
                                    } else {
                                        var431 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                        if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                        if (var12) {
                            if (var2._level == null) {
                                var431 = null;
                            } else {
                                var431 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                    var var60: Bool;
                    if (!var58) {
                        var var485: LevelMap;
                        if (var2._level == null) {
                            var485 = null;
                        } else {
                            var485 = var2._level.map;
                        }
                        var var487: Int;
                        var487 = cast(var13, Int);
                        var wid4: Int;
                        wid4 = var485.wid;
                        var var490: Int;
                        var490 = var49 + var396 * var485.wid;
                        if (var490 >= var485.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var495: SpotFlags;
                            var495 = var485.fastSpots[var490];
                            if (var495 != null) {
                                var var499: Int;
                                if (var487 > 31) {
                                    var499 = var495.high;
                                } else {
                                    var499 = var495.low;
                                }
                                var60 = var499 & 1 << var487 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var395 = false;
                        break;
                    }
                    var var505: Int;
                    var505 = var394 - var390;
                    var394 = var505;
                    if (var505 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            } else {
                var var511: Int;
                var511 = var31 + 1;
                for (var512 in var161...var511) {
                    var var514: LevelMap;
                    if (var2._level == null) {
                        var514 = null;
                    } else {
                        var514 = var2._level.map;
                    }
                    var var550: LevelMap;
                    var var605: Bool;
                    if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                        var var536: Bool;
                        if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                            var wid5: Int;
                            wid5 = var514.wid;
                            var536 = var514.collisions[var512 + var49 * var514.wid] & 1 != 0;
                        } else {
                            var536 = true;
                        }
                        if (var536) {
                            var wid6: Int;
                            wid6 = var514.wid;
                            if (var514.collisions[var512 + var49 * var514.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var550 = null;
                                    } else {
                                        var550 = var2._level.map;
                                    }
                                    if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                        if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                            if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                                var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                            } else {
                                                var605 = true;
                                            }
                                        } else {
                                            var605 = false;
                                        }
                                    } else {
                                        var605 = false;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = true;
                            }
                        } else {
                            var605 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var550 = null;
                            } else {
                                var550 = var2._level.map;
                            }
                            if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                    if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                        var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                    } else {
                                        var605 = true;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = false;
                            }
                        } else {
                            var605 = false;
                        }
                    }
                    var var615: Bool;
                    if (!var605) {
                        var var607: LevelMap;
                        if (var2._level == null) {
                            var607 = null;
                        } else {
                            var607 = var2._level.map;
                        }
                        var var609: Int;
                        var609 = cast(var13, Int);
                        var wid7: Int;
                        wid7 = var607.wid;
                        var var612: Int;
                        var612 = var512 + var49 * var607.wid;
                        if (var612 >= var607.fastSpots.length) {
                            var615 = false;
                        } else {
                            var var618: SpotFlags;
                            var618 = var607.fastSpots[var612];
                            if (var618 != null) {
                                var var622: Int;
                                if (var609 > 31) {
                                    var622 = var618.high;
                                } else {
                                    var622 = var618.low;
                                }
                                var615 = var622 & 1 << var609 != 0;
                            } else {
                                var615 = false;
                            }
                        }
                    } else {
                        var615 = true;
                    }
                    if (!var615) {
                        var395 = false;
                        break;
                    }
                    var var628: Int;
                    var628 = var394 - var390;
                    var394 = var628;
                    if (var628 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            }
            return var395;
        }
        var var632: Int = var125;
        var var633: Int = var138;
        var var634: Int = var147;
        var var635: Int = var160;
        var var61: ((Int, Int) -> Bool);
        if (var12) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var640: Int;
        var var642: Int;
        if (var61(var125, var138) && var61(var147, var160)) {
            var var639: Int = var160 - var138;
            var640 = var147 - var125;
            var642 = (var639 < 0 ? -var639 : var639);
        } else {
            return false;
        }
        var var644: Int = (var640 < 0 ? -var640 : var640);
        var var645: Bool = var642 > var644;
        if (var642 > var644) {
            var632 = var138;
            var633 = var125;
            var634 = var160;
            var635 = var147;
        }
        if (var634 < var632) {
            var var646: Int = var632;
            var632 = var634;
            var634 = var646;
            var var647: Int = var633;
            var633 = var635;
            var635 = var647;
        }
        var var648: Int = var634 - var632;
        var var649: Int = var635 - var633;
        var var653: Int = Math.floor((var635 - var633 < 0 ? -var649 : var649));
        var var657: Int = Math.floor(var648 / 2.0);
        var var658: Int = var633;
        var var659: Int = (var633 < var635 ? 1 : -1);
        var var660: Bool = true;
        if (var645) {
            var var663: Int = var634 + 1;
            for (var664 in var632...var663) {
                if (!var61(var658, var664)) {
                    var660 = false;
                    break;
                }
                var var667: Int;
                var667 = var657 - var653;
                var657 = var667;
                if (var667 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        } else {
            var var673: Int = var634 + 1;
            for (var674 in var632...var673) {
                if (!var61(var674, var658)) {
                    var660 = false;
                    break;
                }
                var var677: Int;
                var677 = var657 - var653;
                var657 = var677;
                if (var677 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        }
        return var660;
    }

    public override function onAttackTargetChange(old: Entity): Void {
        var var14: Float;
        var var39: Float;
        var var52: Float;
        var var21: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    if (e == null) {
                        var14 = 99999.0;
                    } else {
                        var39 = this.cx + this.xr - (e.cx + e.xr);
                        var52 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var14 = var39 * var39 + var52 * var52;
                    }
                    var21 = var14 <= 4.0;
                } else {
                    var21 = false;
                }
                if (var21) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_Harpy_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function tryToFlee(): Bool {
        if (this.flee.isReady() && !super.isUnconscious() && !super.moveBlocked() && Math.random() < cast(super.getOldSkillInfos("flee").props.chance, Float)) {
            super.interruptSkills();
            super.unlockAi();
            this.flee.prepare(null);
            return true;
        }
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null) {
                (cast e : en.mob.Harpy).tryToFlee();
            }
        }
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        return true;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.Poison && a.dmgType != DamageType.Electricity && !this.cd._hasSetF(1715470336, 0.3 * this.cd.baseFps, false)) {
            this._level.fx.harpyHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        }
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null && Std.random(100) < 25) {
                (cast e : en.mob.Harpy).tryToFlee();
            }
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function behaviourAi(): Void {
        if (!super.isUnconscious() && !this.cd.fastCheck.exists(1717567488)) {
            if (super.hasSkillCharging()) {
                this.dx *= 0.2;
                this.dy *= 0.2;
                return;
            }
            var var18: Bool;
            if (this.aTarget != null && Std.is(this.aTarget, en.Hero)) {
                var aTarget2: en.Hero;
                aTarget2 = (cast this.aTarget : en.Hero);
                if (en.Hero.MAX_NEARBY_DIST < 5) {
                    throw 'Cannot count nearby mobs at dist ${5} (max=${en.Hero.MAX_NEARBY_DIST})';
                }
                var18 = aTarget2.nearbyMobCounts[5] > 2;
            } else {
                var18 = false;
            }
            if (var18 && !this.cd.fastCheck.exists(648019968)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(648019968, (1.0 + Math.random() * 0.5) * this.cd.baseFps, false);
                if (Std.random(100) < 40) {
                    this.tryToFlee();
                }
            }
            if (this.aTarget != null) {
                if (super.lookAtDelayed(this.aTarget)) {
                    if (this.cd.fastCheck.exists(559939584)) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        var var141: Float;
                        if (aTarget5 == null) {
                            var141 = 0.0;
                        } else {
                            var141 = Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                        }
                        var a: Float;
                        a = 3.14 + var141 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                        var d: Float;
                        d = (4.0 + Math.random() * 2.0) * 24.0;
                        var moveSpeedMul: Float;
                        moveSpeedMul = super.getMoveSpeedMul();
                        super.get_mvFly().speed = 0.6 * moveSpeedMul;
                        var move2: tool.AutoMove;
                        move2 = this.move;
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var var203: Float;
                        var203 = (aTarget3.cx + aTarget3.xr) * 24.0 + Math.cos(a) * d;
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        move2.gotoPixel(var203, (aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5 + Math.sin(a) * d);
                    } else {
                        if (!this.cd.fastCheck.exists(650117120)) {
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._setF(650117120, (2.0 + Math.random()) * this.cd.baseFps, false);
                            this.side = Std.random(2) * 2 - 1;
                        }
                        super.get_mvFly().speed = super.getMoveSpeedMul();
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        this.move.gotoPixel((aTarget6.cx + aTarget6.xr) * 24.0 + this.side * 25, (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - (20.0 + Math.random() * 10.0));
                    }
                }
            } else {
                if (this.attach == null) {
                    this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._unsetK(645922816);
                }
                if (!this.cd.fastCheck.exists(645922816)) {
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._setF(645922816, (1.2 + Math.random() * 1.3) * this.cd.baseFps, false);
                    var var359: Int;
                    var359 = Std.int(this.attach.x / 24.0);
                    var var363: Float;
                    var363 = this.attach.y / 24.0;
                    var cs: Array<h2d.col.IPoint>;
                    cs = ([] : Array<h2d.col.IPoint>);
                    for (var43 in Bresenham.getDisc(var359, Std.int(var363), 4)) {
                        var var44: LevelMap;
                        if (this._level == null) {
                            var44 = null;
                        } else {
                            var44 = this._level.map;
                        }
                        var x2: Int;
                        x2 = var43.x;
                        var y2: Int;
                        y2 = var43.y;
                        var var407: Bool;
                        if (!(x2 < 0 || x2 >= var44.wid || y2 < 0 || y2 >= var44.hei || var44.collisions[x2 + y2 * var44.wid] & 1 != 0)) {
                            var var48: LevelMap;
                            if (this._level == null) {
                                var48 = null;
                            } else {
                                var48 = this._level.map;
                            }
                            var x3: Int;
                            x3 = var43.x;
                            var var392: Int;
                            var392 = var43.y + 1;
                            var407 = !(x3 < 0 || x3 >= var48.wid || var392 < 0 || var392 >= var48.hei || var48.collisions[x3 + var392 * var48.wid] & 1 != 0);
                        } else {
                            var407 = false;
                        }
                        var var431: Bool;
                        if (var407) {
                            var var409: LevelMap;
                            if (this._level == null) {
                                var409 = null;
                            } else {
                                var409 = this._level.map;
                            }
                            var var413: Int;
                            var413 = var43.x - 1;
                            var y3: Int;
                            y3 = var43.y;
                            var431 = !(var413 < 0 || var413 >= var409.wid || y3 < 0 || y3 >= var409.hei || var409.collisions[var413 + y3 * var409.wid] & 1 != 0);
                        } else {
                            var431 = false;
                        }
                        var var455: Bool;
                        if (var431) {
                            var var433: LevelMap;
                            if (this._level == null) {
                                var433 = null;
                            } else {
                                var433 = this._level.map;
                            }
                            var var437: Int;
                            var437 = var43.x + 1;
                            var y4: Int;
                            y4 = var43.y;
                            var455 = !(var437 < 0 || var437 >= var433.wid || y4 < 0 || y4 >= var433.hei || var433.collisions[var437 + y4 * var433.wid] & 1 != 0);
                        } else {
                            var455 = false;
                        }
                        var var476: Bool;
                        if (var455) {
                            var var457: LevelMap;
                            if (this._level == null) {
                                var457 = null;
                            } else {
                                var457 = this._level.map;
                            }
                            var var464: Int;
                            var464 = var43.x + var43.y * var457.wid;
                            var var55: Bool;
                            if (var464 >= var457.fastSpots.length) {
                                var55 = false;
                            } else {
                                var var56: SpotFlags;
                                var56 = var457.fastSpots[var464];
                                if (var56 != null) {
                                    var var471: Int;
                                    if (31 < 17) {
                                        var471 = var56.high;
                                    } else {
                                        var471 = var56.low;
                                    }
                                    var55 = var471 & 1 << 17 != 0;
                                } else {
                                    var55 = false;
                                }
                            }
                            var476 = !var55;
                        } else {
                            var476 = false;
                        }
                        if (var476) {
                            cs.push(var43);
                        }
                    }
                    var h: tool.DecisionHelper;
                    h = new tool.DecisionHelper((cast cs : Array<Dynamic>));
                    var hElementsCount: Int;
                    hElementsCount = h.elementsCount;
                    for (var481 in 0...hElementsCount) {
                        if (!h.all[var481].out) {
                            h.all[var481].item;
                            var var496: tool.DecisionHelper.DecisionElement;
                            var496 = h.all[var481];
                            var496.score += Std.random(51) * (Std.random(2) * 2 - 1);
                        }
                    }
                    for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35335) : Array<en.mob.Harpy>)) {
                        if (e != this && !e.destroyed && !e.isOutOfGame) {
                            var hElementsCount2: Int;
                            hElementsCount2 = h.elementsCount;
                            for (var525 in 0...hElementsCount2) {
                                if (!h.all[var525].out) {
                                    var var533: tool.DecisionHelper.DecisionElement;
                                    var533 = h.all[var525];
                                    var score2: Float;
                                    score2 = var533.score;
                                    h.all[var525].item;
                                    var var544: Float;
                                    if (e == null) {
                                        var544 = 99999.0;
                                    } else {
                                        var var546: Float;
                                        if (e == null) {
                                            var546 = 99999.0;
                                        } else {
                                            var var555: Float;
                                            var555 = this.cx + this.xr - (e.cx + e.xr);
                                            var var568: Float;
                                            var568 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                            var546 = var555 * var555 + var568 * var568;
                                        }
                                        var544 = Math.sqrt(var546);
                                    }
                                    var533.score = score2 + -var544 / 2.0;
                                }
                            }
                        }
                    }
                    var best: h2d.col.IPoint;
                    best = h.getBest();
                    if (best != null) {
                        var wander2: tool.FPoint;
                        wander2 = this.wander;
                        var attachX: Float;
                        attachX = this.attach.x;
                        var var582: Int;
                        var582 = best.x * 24;
                        var attachX2: Float;
                        attachX2 = this.attach.x;
                        wander2.x = attachX + (var582 - attachX2);
                        var attachY: Float;
                        attachY = this.attach.y;
                        var var592: Int;
                        var592 = best.y * 24;
                        var attachY2: Float;
                        attachY2 = this.attach.y;
                        wander2.y = attachY + (var592 - attachY2);
                        super.setDirDelayed(((this.cx + this.xr) * 24.0 < this.wander.x ? 1 : -1));
                    }
                }
                var moveSpeedMul2: Float;
                moveSpeedMul2 = super.getMoveSpeedMul();
                super.get_mvFly().speed = 0.3 * moveSpeedMul2;
                this.move.gotoPixel(this.wander.x, this.wander.y);
                this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            }
            return;
        }
    }

    public function stopCharge(): Void {
        if (!this.charging) {
            return;
        }
        this.spr.get_anim().stopWithStateAnims();
        this.charging = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1719664640, 0.3 * this.cd.baseFps, false);
        this.dx *= 0.7;
        this.dy *= 0.7;
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.charging) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var42: tool.Team = this._team;
            e = var42.opponentsIterator.reset(var42);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var8: Bool;
            if (e1 == null) {
                var8 = false;
            } else {
                var var9: Float;
                if (e1 == null) {
                    var9 = 99999.0;
                } else {
                    var var49: Float;
                    var49 = (this.cx + this.xr) * 24.0;
                    var var57: Float;
                    var57 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var63: Float;
                    var63 = (e1.cx + e1.xr) * 24.0;
                    var var71: Float;
                    var71 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var9 = (var49 - var63) * (var49 - var63) + (var57 - var71) * (var57 - var71);
                }
                var8 = var9 <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            var var109: Bool;
            if (var8) {
                var cd2: tool.Cooldown = this.cd;
                var var87: Int = 1721761792 | (e1.__uid & 2097151);
                var var90: Float = 0.35 * this.cd.baseFps;
                var var23: Bool;
                if (cd2.fastCheck.exists(var87)) {
                    var23 = true;
                } else {
                    cd2._setF(var87, var90, false);
                    var23 = false;
                }
                var109 = !var23;
            } else {
                var109 = false;
            }
            if (var109) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1);
                var p: HParticle = this._level.fx.playEnmAnimTop("FxHarpy/fxAtkDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                p.userData = this;
                p.onUpdate = this._level.fx._trackEntity;
                if (a.hitResult == HitResult.Block) {
                    this.stopCharge();
                    this.dx *= -0.5;
                    this.dy *= -0.5;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                var var54: LevelMap;
                if (this._level == null) {
                    var54 = null;
                } else {
                    var54 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var56: Int;
                var56 = this.cy + 1;
                var var78: LevelMap;
                var var80: Int;
                var var81: Int;
                if (cx2 < 0 || cx2 >= var54.wid || var56 < 0 || var56 >= var54.hei || var54.collisions[cx2 + var56 * var54.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var78 = null;
                            } else {
                                var78 = this._level.map;
                            }
                            var80 = this.cx;
                            var81 = this.cy;
                            var19 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var78 = null;
                        } else {
                            var78 = this._level.map;
                        }
                        var80 = this.cx;
                        var81 = this.cy;
                        var19 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19 && super.isUnconscious() && this.collisionMode == CollisionMode.None && !this.cd.fastCheck.exists(1717567488)) {
            super.setAffectS(63, 4.0);
            super.enableAllPhysics();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.baseWeight = cast(this._infos.weight, Float);
            var var106: LevelMap;
            if (this._level == null) {
                var106 = null;
            } else {
                var106 = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            var var150: Bool;
            if (cx3 < 0 || cx3 >= var106.wid || cy2 < 0 || cy2 >= var106.hei || var106.collisions[cx3 + cy2 * var106.wid] & 1 != 0) {
                var var128: LevelMap;
                if (this._level == null) {
                    var128 = null;
                } else {
                    var128 = this._level.map;
                }
                var cx4: Int;
                cx4 = this.cx;
                var var133: Int;
                var133 = this.cy - 1;
                var150 = !(cx4 < 0 || cx4 >= var128.wid || var133 < 0 || var133 >= var128.hei || var128.collisions[cx4 + var133 * var128.wid] & 1 != 0);
            } else {
                var150 = false;
            }
            if (var150) {
                super.setPosCase(this.cx, this.cy - 1, null, null);
            }
        } else {
            var var218: Bool;
            if (this._level != null) {
                var var158: LevelMap;
                if (this._level == null) {
                    var158 = null;
                } else {
                    var158 = this._level.map;
                }
                if (var158 != null) {
                    var var161: LevelMap;
                    if (this._level == null) {
                        var161 = null;
                    } else {
                        var161 = this._level.map;
                    }
                    var cx5: Int;
                    cx5 = this.cx;
                    var var166: Int;
                    var166 = this.cy + 1;
                    var var198: LevelMap;
                    var var200: Int;
                    var var201: Int;
                    if (cx5 < 0 || cx5 >= var161.wid || var166 < 0 || var166 >= var161.hei || var161.collisions[cx5 + var166 * var161.wid] & 1 != 0) {
                        var yr3: Float;
                        yr3 = this.yr;
                        var var186: LevelMap;
                        if (this._level == null) {
                            var186 = null;
                        } else {
                            var186 = this._level.map;
                        }
                        var groundYr2: Float;
                        groundYr2 = var186.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= groundYr2 && this.dy == 0.0) {
                            var218 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var198 = null;
                                } else {
                                    var198 = this._level.map;
                                }
                                var200 = this.cx;
                                var201 = this.cy;
                                var218 = var200 >= 0 && var200 < var198.wid && var201 >= 0 && var201 < var198.hei && var198.collisions[var200 + var201 * var198.wid] & 512 != 0;
                            } else {
                                var218 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var198 = null;
                            } else {
                                var198 = this._level.map;
                            }
                            var200 = this.cx;
                            var201 = this.cy;
                            var218 = var200 >= 0 && var200 < var198.wid && var201 >= 0 && var201 < var198.hei && var198.collisions[var200 + var201 * var198.wid] & 512 != 0;
                        } else {
                            var218 = false;
                        }
                    }
                } else {
                    var218 = false;
                }
            } else {
                var218 = false;
            }
            if ((var218 || !super.isUnconscious()) && this.collisionMode != CollisionMode.None) {
                this.resetPhysicData();
            }
        }
        var var250: Bool;
        if (super.isUnconscious() && !this.cd.fastCheck.exists(1717567488)) {
            var var228: LevelMap;
            if (this._level == null) {
                var228 = null;
            } else {
                var228 = this._level.map;
            }
            var cx6: Int = this.cx;
            var var233: Int = this.cy + 1;
            var250 = cx6 < 0 || cx6 >= var228.wid || var233 < 0 || var233 >= var228.hei || var228.collisions[cx6 + var233 * var228.wid] & 1 != 0;
        } else {
            var250 = false;
        }
        var var39: Bool;
        if (var250) {
            var var252: LevelMap;
            if (this._level == null) {
                var252 = null;
            } else {
                var252 = this._level.map;
            }
            var cx7: Int = this.cx;
            var var257: Int = this.cy - 1;
            var39 = cx7 < 0 || cx7 >= var252.wid || var257 < 0 || var257 >= var252.hei || var252.collisions[cx7 + var257 * var252.wid] & 1 != 0;
        } else {
            var39 = false;
        }
        var var40: Bool;
        if (var39) {
            var var275: LevelMap;
            if (this._level == null) {
                var275 = null;
            } else {
                var275 = this._level.map;
            }
            var cx8: Int = this.cx;
            var cy3: Int = this.cy;
            var40 = cx8 < 0 || cx8 >= var275.wid || cy3 < 0 || cy3 >= var275.hei || var275.collisions[cx8 + cy3 * var275.wid] & 1 != 0;
        } else {
            var40 = false;
        }
        if (var40) {
            super.removeAllAffects(8);
            super.removeAllAffects(46);
        }
        var flyRadius: Int = 24;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35335) : Array<en.mob.Harpy>)) {
            var var49: Bool;
            if (e != this && !e.destroyed) {
                var var307: Float;
                if (e == null) {
                    var307 = 99999.0;
                } else {
                    var var314: Float;
                    var314 = this.cx + this.xr - (e.cx + e.xr);
                    var var327: Float;
                    var327 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var307 = var314 * var314 + var327 * var327;
                }
                var49 = var307 <= 36.0;
            } else {
                var49 = false;
            }
            if (var49) {
                var d: Float;
                if (e == null) {
                    d = 99999.0;
                } else {
                    var var338: Float;
                    var338 = (this.cx + this.xr) * 24.0;
                    var var348: Float;
                    var348 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var354: Float;
                    var354 = (e.cx + e.xr) * 24.0;
                    var var364: Float;
                    var364 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (var338 - var354) * (var338 - var354) + (var348 - var364) * (var348 - var364);
                }
                var r: Int;
                r = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float;
                    a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float;
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
        var var431: Float = (this.cx + this.xr) * 24.0;
        var var441: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        super.fixedUpdate();
        if (this.charging && (super.isUnconscious() || super.moveBlocked())) {
            this.stopCharge();
        }
        if (this.charging) {
            var var451: Float = (this.cx + this.xr) * 24.0;
            var var461: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            this.remainingDist -= Math.sqrt((var451 - var431) * (var451 - var431) + (var461 - var441) * (var461 - var441));
            if (this.remainingDist <= 0.0) {
                this.stopCharge();
            } else {
                var s: Float;
                s = this.chargeSpeed;
                if (this.affects[133].length > 0) {
                    s *= super.get_slowFactor();
                }
                this.dx = Math.cos(this.chargeAng) * s;
                this.dy = Math.sin(this.chargeAng) * s;
            }
        }
        if (this.cd.fastCheck.exists(1719664640)) {
            this.dx *= 0.7;
            this.dy *= 0.7;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Harpy.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Harpy.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.attach);
        __ctx.addKnownRef(this.wander);
        var remainingDist2: Float = this.remainingDist;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), remainingDist2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, remainingDist2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var chargeAng2: Float = this.chargeAng;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), chargeAng2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, chargeAng2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var chargeSpeed2: Float = this.chargeSpeed;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), chargeSpeed2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, chargeSpeed2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var var89: Int = (this.charging ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out5.b);
        var pos2: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos2 + 1;
        b2[pos2] = var89;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("attach");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("wander");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("remainingDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("chargeAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("chargeSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("charging");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Harpy.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.remainingDist = 0.0;
        this.charging = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.attach = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        this.wander = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.remainingDist = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chargeAng = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chargeSpeed = float3;
        this.charging = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
