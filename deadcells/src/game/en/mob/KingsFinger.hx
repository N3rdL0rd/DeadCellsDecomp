// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class KingsFinger extends en.Mob {
    public static var __eclids: Array<Int> = [6347, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.KingsFinger);

    public var stompStart: Float;
    public var stompRight: Float;
    public var stompLeft: Float;
    public var stompY: Int;
    public var atkFx: HParticle;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.stompY = -1;
        this.stompLeft = -1.0;
        this.stompRight = -1.0;
        this.stompStart = -1.0;
        super(lvl, x, y, "KingsFinger", dmgTier, lifeTier);
        this.hei = 59.400000000000006;
        this.radius = 16.200000000000003;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.KingsFinger {
        var e: en.mob.KingsFinger = new en.mob.KingsFinger(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/fingerOfTheKing.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/fingerOfTheKing0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("runShield", 12, null, function(): Bool {
        if (this.cd.fastCheck.exists(134217728)) {
            return !this.cd.fastCheck.exists(1845493760);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("runShieldLoad", 2, null, () -> this.cd.fastCheck.exists(1845493760), true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var28: Array<String> = ["idle", "walk"];
        var var92_src = ["stomp"];
        for (var92 in var92_src) {
            for (var95 in var28) {
                anim.registerTransition(var92, var95, "stompIdle", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var118: Array<String> = ["idle", "walk"];
        var var122_src = ["runShield"];
        for (var122 in var122_src) {
            for (var128 in var118) {
                anim2.registerTransition(var122, var128, "runShieldIdle", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var var152: Array<String> = ["idle", "walk"];
        var var156_src = ["jump"];
        for (var156 in var156_src) {
            for (var162 in var152) {
                anim3.registerTransition(var156, var162, "jumpIdle", 1.0, false, null);
            }
        }
        var anim4: AnimManager = this.spr.get_anim();
        var var186: Array<String> = ["idle", "walk"];
        var var190_src = ["stun"];
        for (var190 in var190_src) {
            for (var196 in var186) {
                anim4.registerTransition(var190, var196, "stunIdle", 1.0, false, null);
            }
        }
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        var var49: Null<Float>;
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shieldCharge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var a: tool.Area = new tool.Area(24 * (cast(inf.props.range, Int) : Int), cast 72);
        a.setRelativePos(this, a.widPx * 0.5 + cast(inf.props.distance, Float) * 24.0, 12.0);
        atk.areas.push(a);
        atk.canUse = () -> this.aTarget.get_pf() == this.get_pf();
        atk.dynOnChargeStart = () -> {
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.lookAt(this.aTarget);
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var54: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        this.setAffectS(96, 0.2, var54, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        this.lookAtDelayed(this.aTarget);
        this.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var35: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1851785216)) {
            var17 = true;
        } else {
            var var40: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1851785216);
            if (get2 == null || var40 >= get2.frames || !false) {
                if (var40 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var40;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1851785216, var40);
                        arg0Cd.fastCheck.set(1851785216, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17) {
            this._level.fx.electricCharge((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 15373589, r);
        }
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().stopWithStateAnims();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var75: Float;
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(cast(inf.props.x, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(134217728, var24);
                    cd2.fastCheck.set(134217728, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var48: Float = Math.ffloor(0.9 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1853882368);
        if (get3 == null || var48 >= get3.frames || !false) {
            if (var48 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var48;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1853882368, var48);
                    cd3.fastCheck.set(1853882368, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(134217728);
        var var74: en.mob.KingsFinger = this;
        if (get4 == null) {
            var75 = 0.0;
        } else {
            var75 = get4.frames;
        }
        var74.lockAiS(var75 / this.cd.baseFps);
        this.setAffectResist(8, 1.0);
        this.removeAllAffects(15);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stomp");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var propsRange: Float = cast(inf1.props.range, Int);
        var propsRange2: Null<Int> = inf1.props.range;
        if (propsRange2 != null) {
            var49 = (cast(propsRange2, Int) : Float);
        } else {
            var49 = null;
        }
        atk1.addFrontRect(propsRange, 3.0, var49, null, null);
        atk1.canUse = function(): Bool {
        if (this.aTarget.get_pf() == this.get_pf()) {
            return !this.cd.fastCheck.exists(2067791872);
        }
        return false;
    };
        atk1.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk1.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var var44: Int;
        var var76: Float;
        var var82: Float;
        var var85: Int;
        var pf: Platform;
        var var93: Float;
        var cdInst: tool.Cooldown.CdInst;
        this.setDepth(Const.DP_FOREGROUND);
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var44 = this.dir;
        } else {
            var var48: Float = this.cx + this.xr;
            var44 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var48 * 24.0 ? -1 : 1);
        }
        var propsMove: Float = cast(inf1.props.move, Float);
        var var58: Float = var44 * propsMove;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var63: Int = (var58 > 0.0 ? 1 : -1);
            var var73: Float = 0.5 + (this.dx + this.bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            if (this.get_pf() == null) {
                var76 = 0.0;
            } else {
                var82 = this.cx + this.xr;
                if (var63 == -1) {
                    var85 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var85 = pf.left + pf.wid - 1 + 1;
                }
                var93 = var82 - var85;
                var76 = (var93 < 0.0 ? -var93 : var93);
            }
            if (var73 < var76) {
                this.bump(var58, 0.0, true);
            }
        }
        this.setAffectS(5, inf1.charge * 0.9, 0.0, null);
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.disableRepellingForS(inf1.charge * 0.9, true);
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        var cd2: tool.Cooldown = this.cd;
        var var143: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2069889024);
        if (get2 == null || var143 >= get2.frames || !false) {
            if (var143 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var143;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2069889024, var143);
                    cd2.fastCheck.set(2069889024, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var var27: LevelMap;
        var fx2: Fx = this._level.fx;
        var var30: Float = this.cx + this.xr;
        var var37: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var castSpeed: Float = atk1.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("fxFotkStomp", var30 * 24.0, var37 * 24.0, dir2, cast 1, castSpeed, null);
        this.setDepth(Const.DP_ROOM_MAIN);
        var var45: en.mob.KingsFinger = this;
        var var22: en.mob.KingsFinger = this;
        var var23: en.mob.KingsFinger = this;
        var cx2: Float = this.cx;
        var var51: Float = this.dir * cast(inf1.props.x, Float);
        var45.stompLeft = var22.stompRight = var23.stompStart = cx2 + var51;
        var var53: en.mob.KingsFinger = this;
        if (this._level == null) {
            var27 = null;
        } else {
            var27 = this._level.map;
        }
        var53.stompY = var27.getGroundY(this.cx, this.cy);
        return;
    };
        atk1.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpBack");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.range, Int), 3.0, null, null, null);
        atk2.canUse = () -> this.aTarget.get_pf() == this.get_pf();
        atk2.dynOnChargeStart = () -> {
        var var4: Int;
        var var63: Int;
        var var69: Float;
        var var80: Int;
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = this.dir;
        } else {
            var var40: Float = this.cx + this.xr;
            var4 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var40 * 24.0 ? -1 : 1);
        }
        var var48: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var48) {
            this.onDirChange(var48);
        }
        this.dir = var48;
        if (this.get_pf() != null) {
            var pf: Platform = this.get_pf();
            var cx2: Int = this.cx;
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var63 = this.dir;
            } else {
                var69 = this.cx + this.xr;
                var63 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var69 * 24.0 ? -1 : 1);
            }
            if (-var63 == -1) {
                var80 = cx2 - pf.left;
            } else {
                var80 = pf.left + pf.wid - 1 - cx2;
            }
            var12 = var80 >= 5;
        } else {
            var12 = false;
        }
        if (var12) {
            var cd2: tool.Cooldown = this.cd;
            var var96: Float = Math.ffloor(cast(inf2.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2067791872);
            if (get2 == null || var96 >= get2.frames || !false) {
                if (var96 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var96;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2067791872, var96);
                        cd2.fastCheck.set(2067791872, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.lookAt(this.aTarget);
            var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
        } else {
            atk2.interrupt();
            var oldSkill: OldSkill = this.getOldSkill("shieldCharge");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shieldCharge";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        var var4: Int;
        var var54: Int;
        var var95: Float;
        var var101: Float;
        var var104: Int;
        var pf: Platform;
        var var112: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = this.dir;
        } else {
            var var36: Float = this.cx + this.xr;
            var4 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var36 * 24.0 ? -1 : 1);
        }
        var var44: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var44) {
            this.onDirChange(var44);
        }
        this.dir = var44;
        var aTarget3: Entity = this.aTarget;
        if (aTarget3 == null) {
            var54 = this.dir;
        } else {
            var var60: Float = this.cx + this.xr;
            var54 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var60 * 24.0 ? -1 : 1);
        }
        var propsMove: Float = cast(inf2.props.move, Float);
        var var72: Float = -var54 * propsMove;
        var var77: Float = -cast(inf2.props.height, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var82: Int = (var72 > 0.0 ? 1 : -1);
            var var92: Float = 0.5 + (this.dx + this.bdx + (var72 < 0.0 ? -var72 : var72)) * 5.0;
            if (this.get_pf() == null) {
                var95 = 0.0;
            } else {
                var101 = this.cx + this.xr;
                if (var82 == -1) {
                    var104 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var104 = pf.left + pf.wid - 1 + 1;
                }
                var112 = var101 - var104;
                var95 = (var112 < 0.0 ? -var112 : var112);
            }
            if (var92 < var95) {
                this.bump(var72, var77, true);
            }
        }
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        return;
    };
    }

    public function stompHit(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, scx: Float, scy: Int): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var e1Cd: tool.Cooldown;
        var var109: Float;
        var var36: Bool;
        var var115: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var131: Bool;
        var a: tool.atk.AttackData;
        var var138: Int;
        if (inf.props.distance != null) {
            var var7: Float = scx - this.stompStart;
            1.0 - (var7 < 0.0 ? -var7 : var7) / cast(inf.props.distance, Float);
        }
        this._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, 5840463, 16204843, null, null);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this._level.viewport.shakeS(0.0, 0.3, 1.0);
        if (this._team == null) {
            e = null;
        } else {
            var var74: tool.Team = this._team;
            e = var74.opponentsIterator.reset(var74);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !(e1.cy + e1.yr < scy - (cast(inf.props.height, Float) - 1.0)) && scy >= e1.cy) {
                var var101: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                if ((var101 < 0.0 ? -var101 : var101) <= 48.0) {
                    e1Cd = e1.cd;
                    var109 = cast(inf.props.effectCD, Float) * e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(1386217472)) {
                        var36 = true;
                    } else {
                        var115 = Math.ffloor(var109 * 1000.0) / 1000.0;
                        get2 = e1Cd.fastCheck.get(1386217472);
                        if (get2 == null || var115 >= get2.frames || !false) {
                            if (var115 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var115;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1386217472, var115);
                                    e1Cd.fastCheck.set(1386217472, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var36 = false;
                    }
                    var131 = !var36;
                } else {
                    var131 = false;
                }
                if (var131) {
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    a.addTag(7);
                    a.addTag(9);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        if (e1 == null) {
                            var138 = this.dir;
                        } else {
                            var138 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        e1.bump(var138 * cast(inf.props.bump, Float), 0.3, null);
                    }
                    if (Std.is(e1, en.Hero)) {
                        (cast e1 : en.Hero).cancelMainSkills(null);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var9: LevelMap;
        var var64: Int;
        var var16: Bool;
        var var17: SpotFlags;
        var var69: Int;
        var var14: LevelMap;
        var var83: Int;
        var var22: Bool;
        var var88: SpotFlags;
        var var92: Int;
        var var98: LevelMap;
        var var109: Int;
        var var23: Bool;
        var var114: SpotFlags;
        var var118: Int;
        var var124: LevelMap;
        var var137: Int;
        var var24: Bool;
        var var142: SpotFlags;
        var var146: Int;
        var pf: Platform;
        var cx2: Int;
        var var156: Int;
        var var26: Bool;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var191: tool.Team;
        var e1: Entity;
        var dir2: Int;
        var var200: Int;
        var var223: Float;
        var var227: Bool;
        var e1Cd: tool.Cooldown;
        var var241: Float;
        var var245: Bool;
        var var249: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        var cd3: tool.Cooldown;
        var var303: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var337: Int;
        var cd4: tool.Cooldown;
        var var357: Float;
        var var365: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var435: Bool;
        var var409: Bool;
        var var414: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var455: LevelMap;
        var stompLeft2: Int;
        var stompY2: Int;
        var var474: Bool;
        var var476: LevelMap;
        var stompLeft3: Int;
        var var482: Int;
        var var500: Bool;
        var var516: LevelMap;
        var stompRight2: Int;
        var stompY3: Int;
        var var537: Bool;
        var var539: LevelMap;
        var stompRight3: Int;
        var var545: Int;
        var var563: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
            inf = super.getOldSkillInfos("shieldCharge");
            super.removeAllAffects(15);
            if (this.delayedVolte == null) {
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                var64 = this.cx + this.dir + this.cy * var9.wid;
                if (var64 >= var9.fastSpots.length) {
                    var16 = false;
                } else {
                    var17 = var9.fastSpots[var64];
                    if (var17 != null) {
                        if (31 < 17) {
                            var69 = var17.high;
                        } else {
                            var69 = var17.low;
                        }
                        var16 = var69 & 1 << 17 != 0;
                    } else {
                        var16 = false;
                    }
                }
                if (!var16) {
                    if (this._level == null) {
                        var14 = null;
                    } else {
                        var14 = this._level.map;
                    }
                    var83 = this.cx + this.dir * 2 + this.cy * var14.wid;
                    if (var83 >= var14.fastSpots.length) {
                        var22 = false;
                    } else {
                        var88 = var14.fastSpots[var83];
                        if (var88 != null) {
                            if (31 < 17) {
                                var92 = var88.high;
                            } else {
                                var92 = var88.low;
                            }
                            var22 = var92 & 1 << 17 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = true;
                }
                if (!var22) {
                    if (this._level == null) {
                        var98 = null;
                    } else {
                        var98 = this._level.map;
                    }
                    var109 = this.cx + this.dir + (this.cy - 1) * var98.wid;
                    if (var109 >= var98.fastSpots.length) {
                        var23 = false;
                    } else {
                        var114 = var98.fastSpots[var109];
                        if (var114 != null) {
                            if (31 < 17) {
                                var118 = var114.high;
                            } else {
                                var118 = var114.low;
                            }
                            var23 = var118 & 1 << 17 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = true;
                }
                if (!var23) {
                    if (this._level == null) {
                        var124 = null;
                    } else {
                        var124 = this._level.map;
                    }
                    var137 = this.cx + this.dir * 2 + (this.cy - 1) * var124.wid;
                    if (var137 >= var124.fastSpots.length) {
                        var24 = false;
                    } else {
                        var142 = var124.fastSpots[var137];
                        if (var142 != null) {
                            if (31 < 17) {
                                var146 = var142.high;
                            } else {
                                var146 = var142.low;
                            }
                            var24 = var146 & 1 << 17 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = true;
                }
                if (!var24) {
                    if (super.get_pf() != null) {
                        pf = super.get_pf();
                        cx2 = this.cx;
                        if (this.dir == -1) {
                            var156 = cx2 - pf.left;
                        } else {
                            var156 = pf.left + pf.wid - 1 - cx2;
                        }
                        var26 = var156 <= 1;
                    } else {
                        var26 = false;
                    }
                } else {
                    var26 = true;
                }
                if (var26) {
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(134217728);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    this.dx /= 2.0;
                } else {
                    this.dx += cast(inf.props.speed, Float) * this.dir * super.getMoveSpeedMul();
                }
            }
            super.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
            if (this._team == null) {
                e = null;
            } else {
                var191 = this._team;
                e = var191.opponentsIterator.reset(var191);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    dir2 = this.dir;
                    if (e1 == null) {
                        var200 = this.dir;
                    } else {
                        var200 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (dir2 == var200) {
                        var223 = (this.cx + this.xr) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        var227 = (var223 < 0.0 ? -var223 : var223) <= 86.4;
                    } else {
                        var227 = false;
                    }
                } else {
                    var227 = false;
                }
                if (var227 && e1.cy >= this.cy - 2 && this.cy + 1 >= e1.cy) {
                    e1Cd = e1.cd;
                    var241 = cast(inf.props.effectCD, Float) * e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(1887436800)) {
                        var245 = true;
                    } else {
                        var249 = Math.ffloor(var241 * 1000.0) / 1000.0;
                        get3 = e1Cd.fastCheck.get(1887436800);
                        if (get3 == null || var249 >= get3.frames || !false) {
                            if (var249 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    e1Cd.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    e1Cd.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var249;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1887436800, var249);
                                    e1Cd.fastCheck.set(1887436800, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var245 = false;
                    }
                    if (!var245) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            e1.setAffectS(8, cast(inf.props.duration, Float), 0.0, null);
                            e1.bump(this.dir * 1.2, 0.0, null);
                        } else {
                            if (a.hitResult == HitResult.Block) {
                                e1.bump(this.dir * 0.6, 0.3, null);
                                super.cancelVelocities();
                                super.bump(-this.dir * 0.3, 0.0, null);
                                cd3 = this.cd;
                                var303 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                                get4 = cd3.fastCheck.get(1845493760);
                                if (get4 != null && var303 < get4.frames && false) {
                                    continue;
                                }
                                if (var303 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd3.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd3.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var303;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(1845493760, var303);
                                        cd3.fastCheck.set(1845493760, cdInst2);
                                        cd3.cdList.push(cdInst2);
                                    }
                                }
                            }
                        }
                    } else {
                        if (e1.affects[3].length <= 0) {
                            e1.bump(this.dir * 0.4, 0.0, null);
                        }
                    }
                }
            }
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var337 = this.dir;
            } else {
                var337 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var337 != this.dir) {
                cd4 = this.cd;
                var357 = cast(inf.props.stayDuration, Float) * this.cd.baseFps;
                if (!cd4.fastCheck.exists(2071986176)) {
                    var365 = Math.ffloor(var357 * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(2071986176);
                    if (get5 == null || var365 >= get5.frames || !false) {
                        if (var365 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var365;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(2071986176, var365);
                                cd4.fastCheck.set(2071986176, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(134217728)) {
                super.setAffectResist(8, 0.0);
            }
        }
        if (!super.aiLocked() && this.spr.groupName == "stomp") {
            this.spr.get_anim().stopWithStateAnims();
        }
        inf = super.getOldSkillInfos("stomp");
        if (this.stompLeft == -1.0 && this.stompRight == -1.0) {
            var435 = false;
        } else {
            var cd5: tool.Cooldown = this.cd;
            var var405: Float = cast(inf.props.tick, Float) * this.cd.baseFps;
            if (cd5.fastCheck.exists(1384120320)) {
                var409 = true;
            } else {
                var414 = Math.ffloor(var405 * 1000.0) / 1000.0;
                get6 = cd5.fastCheck.get(1384120320);
                if (get6 == null || var414 >= get6.frames || !false) {
                    if (var414 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd5.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd5.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var414;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(1384120320, var414);
                            cd5.fastCheck.set(1384120320, cdInst4);
                            cd5.cdList.push(cdInst4);
                        }
                    }
                }
                var409 = false;
            }
            var435 = !var409;
        }
        if (var435) {
            this.stompHit(inf, this.stompLeft, this.stompY);
            this.stompHit(inf, this.stompRight, this.stompY);
            if (this.stompLeft != -1.0) {
                this.stompLeft -= cast(inf.props.speed, Float);
                if (!(this.stompStart - cast(inf.props.distance, Float) >= this.stompLeft)) {
                    if (this._level == null) {
                        var455 = null;
                    } else {
                        var455 = this._level.map;
                    }
                    stompLeft2 = Std.int(this.stompLeft);
                    stompY2 = this.stompY;
                    var474 = stompLeft2 < 0 || stompLeft2 >= var455.wid || stompY2 < 0 || stompY2 >= var455.hei || var455.collisions[stompLeft2 + stompY2 * var455.wid] & 1 != 0;
                } else {
                    var474 = true;
                }
                if (!var474) {
                    if (this._level == null) {
                        var476 = null;
                    } else {
                        var476 = this._level.map;
                    }
                    stompLeft3 = Std.int(this.stompLeft);
                    var482 = this.stompY + 1;
                    var500 = !(stompLeft3 < 0 || stompLeft3 >= var476.wid || var482 < 0 || var482 >= var476.hei || var476.collisions[stompLeft3 + var482 * var476.wid] & 1 != 0);
                } else {
                    var500 = true;
                }
                if (var500) {
                    this.stompLeft = -1.0;
                }
            }
            if (this.stompRight != -1.0) {
                this.stompRight += cast(inf.props.speed, Float);
                if (!(this.stompRight >= this.stompStart + cast(inf.props.distance, Float))) {
                    if (this._level == null) {
                        var516 = null;
                    } else {
                        var516 = this._level.map;
                    }
                    stompRight2 = Std.int(this.stompRight);
                    stompY3 = this.stompY;
                    var537 = stompRight2 < 0 || stompRight2 >= var516.wid || stompY3 < 0 || stompY3 >= var516.hei || var516.collisions[stompRight2 + stompY3 * var516.wid] & 1 != 0;
                } else {
                    var537 = true;
                }
                if (!var537) {
                    if (this._level == null) {
                        var539 = null;
                    } else {
                        var539 = this._level.map;
                    }
                    stompRight3 = Std.int(this.stompRight);
                    var545 = this.stompY + 1;
                    var563 = !(stompRight3 < 0 || stompRight3 >= var539.wid || var545 < 0 || var545 >= var539.hei || var539.collisions[stompRight3 + var545 * var539.wid] & 1 != 0);
                } else {
                    var563 = true;
                }
                if (var563) {
                    this.stompRight = -1.0;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        switch (k) {
            case "dodgedCharge":
                var cd2: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            case "toIdle":
                this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        var var16: Bool;
        var var53: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var71: Bool;
        super.postUpdate();
        if (this.affects[96].length > 0) {
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                this._level.fx.khFrontShieldCharge(this, 24.0, 16767232, 14104348);
            } else {
                this._level.fx.khFrontShield(this, 12.0, (super.isChargingSkill("shieldCharge") ? 16089098 : 3115216));
            }
        }
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
            var cd2: tool.Cooldown = this.cd;
            var var47: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1876951040)) {
                var16 = true;
            } else {
                var53 = Math.ffloor(var47 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1876951040);
                if (get2 == null || var53 >= get2.frames || !false) {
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
                            cdInst = new tool.Cooldown.CdInst(1876951040, var53);
                            cd2.fastCheck.set(1876951040, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var16 = false;
            }
            var71 = !var16;
        } else {
            var71 = false;
        }
        if (var71) {
            this._level.fx.khSparkTrail(this);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.KingsFinger.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.KingsFinger.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var stompStart2: Float = this.stompStart;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), stompStart2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, stompStart2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var stompRight2: Float = this.stompRight;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), stompRight2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, stompRight2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var stompLeft2: Float = this.stompLeft;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), stompLeft2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, stompLeft2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var stompY2: Int = this.stompY;
        if (stompY2 >= 0 && stompY2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = stompY2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), stompY2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("stompStart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.KingsFinger.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.stompStart = -1.0;
        this.stompRight = -1.0;
        this.stompLeft = -1.0;
        this.stompY = -1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompStart = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompRight = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompLeft = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var24: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var26: Int = input2.get(inPos2);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompY = var26;
    }
}
