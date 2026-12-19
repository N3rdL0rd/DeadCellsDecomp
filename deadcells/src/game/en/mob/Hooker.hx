// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_13202 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Hooker);
}

class Hooker extends en.Mob {
    public static var __eclids: Array<Int> = [6722, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Hooker);

    public var chain: tool.HookChain;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hooker", dmgTier, lifeTier);
        this.radius = 24.0;
        this.hei = 72.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hooker {
        var e: en.mob.Hooker = new en.mob.Hooker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/hooker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/hooker_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var91_src = ["land"];
        var var29: Array<String> = ["idle", "run"];
        for (var91 in var91_src) {
            for (var94 in var29) {
                anim.registerTransition(var91, var94, "rise", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var121_src = ["hookBack"];
        var var117: Array<String> = ["idle", "walk"];
        for (var121 in var121_src) {
            for (var127 in var117) {
                anim2.registerTransition(var121, var127, "hookBackIdle", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "kickLoad", "idleKickLoad", null, null, null);
        this.chain = new tool.HookChain(this, "smallChain", "hookArrow", (cast(super.getOldSkillInfos("hook").props.distance, Float) + 1.0) * 24.0, () -> pr.Level.inlineL41(this._level.entitiesByClass, 60929));
        this.chain.colorize(12160165);
        this.chain.hookRadius = (this.diffLayer >= 1 ? 20.0 : 5.0);
        this.chain.enableOnionTrail = true;
        super.setGlowColor(13521910, null, null, this.chain.grappling);
    }

    public override function dispose(): Void {
        super.dispose();
        this.chain.destroyed = true;
        this.chain = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 42.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("heavy");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 24.0, inf.charge, 14557492);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_28070(__ClosureCtx_13202.Ctx(atk, this), __lam0); };
        atk.dynOnTouchEntity = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        tool.atk.AttackUtils.hit(a, this_);
        if (a.isSuccess()) {
            this_.setAffectS(8, 0.4);
            this_.bump(this.dir * 0.85, -0.1, null);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("kick");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("kickLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("kick", null, null);
        };
        atk1.dynOnExecute = function(_arg): Void { atk1.playReleaseSfx(null, null, false, 0.0, null); };
        atk1.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), -0.1, null);
            inf.setAffectS(8, cast(inf1.props.duration, Float));
            var oldSkill: OldSkill = this.getOldSkill("hook");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "hook";
            }
            var var20: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            var20.coolDownF *= 0.25;
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("hook");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.distance, Float) - 3.0, 3.0, cast 3, null, null);
        atk2.canUseOn = (e) -> Std.is(e, en.Hero);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("hookLoad", null, null).loop(null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 10.0, inf2.charge, 7811024);
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("hook", null, null).stopOnLastFrame();
        };
        atk2.dynOnExecute = (inf) -> {
        var power2: Dynamic = inf2.power;
        var var25: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var25);
        this.chain.launch(a, null);
        this.lockAiS(1.0);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.chain.onUpdateCb = function() {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var arg0Chain2: tool.HookChain;
        var xmin: Float;
        var arg0Chain: tool.HookChain;
        var xmax: Float;
        var ymin: Float;
        var ymax: Float;
        var ratio: Float;
        var yneeded: Float;
        var arg0Chain3: tool.HookChain;
        var var107: Float;
        var shootY: Float;
        var var114: Float;
        var var122: Float;
        var var129: Float;
        var atk: tool.atk.AttackData;
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (Std.is(e1, en.PerfectDodgeCollision) && this.chain.isExtending() && e1.canBeHitBy(this)) {
                if (e1.affects[3].length <= 0) {
                    arg0Chain2 = this.chain;
                    xmin = Math.min((this.cx + this.xr) * 24.0, arg0Chain2.owner.get_shootX() + arg0Chain2.dir * arg0Chain2.maxChainLength * arg0Chain2.ratio);
                    arg0Chain = this.chain;
                    xmax = Math.max((this.cx + this.xr) * 24.0, arg0Chain.owner.get_shootX() + arg0Chain.dir * arg0Chain.maxChainLength * arg0Chain.ratio);
                    ymin = Math.min((this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chain.owner.get_shootY());
                    ymax = Math.min((this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chain.owner.get_shootY());
                    ratio = ((e1.cx + e1.xr) * 24.0 - xmin) / (xmax - xmin);
                    yneeded = (ymax - ymin) * ratio;
                    arg0Chain3 = this.chain;
                    var107 = arg0Chain3.owner.get_shootX() + arg0Chain3.dir * arg0Chain3.maxChainLength * arg0Chain3.ratio;
                    shootY = this.chain.owner.get_shootY();
                    var114 = (e1.cx + e1.xr) * 24.0;
                    var122 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var129 = Math.sqrt((var114 - var107) * (var114 - var107) + (var122 - shootY) * (var122 - shootY));
                    if (!(e1.radius + this.chain.hookRadius >= var129) && (!((e1.cx + e1.xr) * 24.0 >= xmin) || !(xmax >= (e1.cx + e1.xr) * 24.0) || !((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= yneeded - e1.radius) || !(yneeded + e1.radius >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5))) {
                        continue;
                    }
                    atk = tool.atk.AttackUtils.createFromMobAndHit(this, 1, null, e1);
                }
            }
        }
    };
        this.chain.onRetractStart = function() {
        this.unlockAi();
        this.lockAiS(0.5);
        var play2: AnimManager = this.spr.get_anim().play("hookBack", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    };
        this.chain.onRetractComplete = function(hooked: Bool) {
        this.unlockAi();
        this.spr.get_anim().stopWithStateAnims();
        if (hooked && this.aTarget != null) {
            var oldSkill: OldSkill = this.getOldSkill("heavy");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "heavy";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    };
        this.chain.onHook = (inf) -> {
        inf.cancelVelocities();
        inf.bump(this.chain.dir * 0.3, 0.0, null);
        inf.setAffectS(8, cast(inf2.props.duration, Float));
        return;
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.diffLayer >= 1) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var12: Float;
                if (e == null) {
                    var12 = 99999.0;
                } else {
                    var var34: Float;
                    if (e == null) {
                        var34 = 99999.0;
                    } else {
                        var var41: Float;
                        var41 = this.cx + this.xr - (e.cx + e.xr);
                        var var54: Float;
                        var54 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var34 = var41 * var41 + var54 * var54;
                    }
                    var12 = Math.sqrt(var34);
                }
                if (var12 <= 1.0) {
                    if (e.affects[3].length > 0) {
                        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        inf = super.getOldSkillInfos("rollKick");
                        this.spr.get_anim().playOverlap("kick", null);
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e);
                        var var69: Int;
                        if (e == null) {
                            var69 = this.dir;
                        } else {
                            var69 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        e.bump(var69 * cast(inf.props.bump, Float), -0.1, null);
                        e.setAffectS(8, cast(inf.props.duration, Float));
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hooker.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Hooker.__clid;
    }

    public static function __anon_28070(_arg: __ClosureCtx_13202, atk: Float): Void {
        (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; })._level.fx.playEnmAnim("fxHookerExport/fxHookAtk", ((switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).cx + (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).xr) * 24.0 + (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).dir * 18, ((switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).cy + (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).hei * 0.5 + 22.0, (switch (_arg) { case __ClosureCtx_13202.Ctx(_, __param): __param; }).dir, 0.75, (switch (_arg) { case __ClosureCtx_13202.Ctx(__param, _): __param; }).getCastSpeed(), null);
        (switch (_arg) { case __ClosureCtx_13202.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
