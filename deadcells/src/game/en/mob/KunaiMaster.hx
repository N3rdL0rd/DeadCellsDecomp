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
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13299;
import tool.Cooldown.__ClosureCtx_13301;
import tool.Cooldown.__ClosureCtx_13308;
import tool.Cooldown.__ClosureCtx_13310;
import tool.Cooldown.__ClosureCtx_13317;
class KunaiMaster extends en.Mob {
    public static var __eclids: Array<Int> = [46303, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.KunaiMaster);

    public var swapSkill: OldSkill;
    public var fleeRange: Int;
    public var fleeSkill: OldSkill;
    public var count: Int;
    public var flewOnce: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "KunaiMaster", dmgTier, lifeTier);
        this.hei = 66.0;
        this.radius = 24.0;
        this.count = 0;
        this.flewOnce = false;
        super.setAffectS(48, 99999.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.KunaiMaster {
        var e: en.mob.KunaiMaster = new en.mob.KunaiMaster(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 40.8;
    }

    public override function onBreach(attackData: tool.atk.AttackData): Void {
        super.onBreach(attackData);
        this.cancelChain();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/kunai.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/kunai0_n.png", hxd.res.Image) : hxd.res.Image)));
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
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.25);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280));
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
    });
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        anim = this.spr.get_anim();
        anim.registerStateAnim("idle", 0, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atk", "*", "atkIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atkUp", "*", "atkUpIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atkDown", "*", "atkDownIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("*", "atkLoad", "idleAtkLoad", null, null, null);
        var animLoop: AnimManager = this.spr.get_anim();
        var var130_src = ["land"];
        var var36: Array<String> = ["idle"];
        for (var130 in var130_src) {
            for (var134 in var36) {
                animLoop.registerTransition(var130, var134, "rise", 1.0, false, null);
            }
        }
        var animLoop2: AnimManager = this.spr.get_anim();
        var var165_src = ["stun"];
        var var157: Array<String> = ["idle", "walk"];
        var var159: Null<Float> = 1.75;
        if (var159 == null) {
            var159 = 1.0;
        }
        for (var165 in var165_src) {
            for (var171 in var157) {
                animLoop2.registerTransition(var165, var171, "rise", var159, false, null);
            }
        }
        this.sprScaleX = this.sprScaleY = 0.66;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("first");
        var lastShootAng: Array<Float> = [0.0];
        var ang: Array<Float> = [0.0];
        var aiming: Array<Bool> = [true];
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.canUse = function(): Bool {
        var arg0ATarget: Entity;
        var var8: Float;
        var var22: Float;
        var var29: Float;
        var var42: Float;
        var var16: Bool;
        var pf: Platform;
        var arg0Cx: Int;
        var arg0ATarget2: Entity;
        var var18: Int;
        var var65: Int;
        if (this.flewOnce && !this.cd.fastCheck.exists(557842432)) {
            if (this.getOldSkill("flee").isReady()) {
                arg0ATarget = this.aTarget;
                if (arg0ATarget == null) {
                    var8 = 99999.0;
                } else {
                    if (arg0ATarget == null) {
                        var22 = 99999.0;
                    } else {
                        var29 = this.cx + this.xr - (arg0ATarget.cx + arg0ATarget.xr);
                        var42 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0ATarget.cy + arg0ATarget.yr - 0.020833333333333332 * arg0ATarget.hei);
                        var22 = var29 * var29 + var42 * var42;
                    }
                    var8 = Math.sqrt(var22);
                }
                var16 = var8 >= 4.0;
            } else {
                var16 = true;
            }
        } else {
            return false;
        }
        if (!var16) {
            if (this.get_pf() != null) {
                pf = this.get_pf();
                arg0Cx = this.cx;
                arg0ATarget2 = this.aTarget;
                if (arg0ATarget2 == null) {
                    var18 = this.dir;
                } else {
                    var18 = ((arg0ATarget2.cx + arg0ATarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
            } else {
                return false;
            }
            if (-var18 == -1) {
                var65 = arg0Cx - pf.left;
            } else {
                var65 = pf.left + pf.wid - 1 - arg0Cx;
            }
            return var65 <= 3;
        }
        return true;
    };
        a.addSurroundingCircle((cast 11) * 0.8);
        a.dynOnChargeStart = () -> {
        var eCd: tool.Cooldown;
        var var90: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var1: Array<Dynamic> = aiming;
        var1[0] = true;
        var var8: en.mob.KunaiMaster = this;
        var propsCount: Null<Int> = inf.props.count;
        var8.count = cast(propsCount, Int);
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this._level.fx.chargeStarFree(this.get_shootX() - this.dir * 24, this.get_shootY(), inf.charge, 16580608);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 46303) : Array<en.mob.KunaiMaster>)) {
            if (e.life > 0 && !e.destroyed && e != this) {
                eCd = e.cd;
                var90 = Math.ffloor(cast(inf.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(557842432);
                if (get2 != null && var90 < get2.frames && false) {
                    continue;
                }
                if (var90 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var90;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(557842432, var90);
                        eCd.fastCheck.set(557842432, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        a.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        var var1: Array<Dynamic> = aiming;
        var1[0] = false;
        var play2: AnimManager = this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        a.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a.dynOnCharging = function(__lam0: Float): Void { __anon_28158(__ClosureCtx_13299.Ctx(inf, ang, aiming, this), __lam0); };
        a.dynOnExecute = function(__lam0: Float): Void { __anon_28159(__ClosureCtx_13301.Ctx(inf, lastShootAng, ang, this), __lam0); };
        a.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("chain");
        var a1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        a1.dynOnChargeStart = () -> {
        var count2: Int = this.count;
        if (count2 <= 0) {
            a1.interrupt();
        }
        var var6: Array<Dynamic> = aiming;
        var6[0] = true;
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        this._level.fx.chargeStar(this, inf1.charge, 16580608, null);
        a1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a1.dynOnAttackAnim = () -> {
        var var1: Array<Dynamic> = aiming;
        var1[0] = false;
        var play2: AnimManager = this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        a1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a1.dynOnCharging = function(__lam0: Float): Void { __anon_28163(__ClosureCtx_13308.Ctx(lastShootAng, ang, aiming, this, inf1), __lam0); };
        a1.dynOnExecute = function(__lam0: Float): Void { __anon_28164(__ClosureCtx_13310.Ctx(lastShootAng, ang, this, inf1), __lam0); };
        a1.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
        this.swapSkill = new OldSkill(inf2.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swapSkill.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swapSkill.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swapSkill.data, Int) * 0.4, 0.0, null);
        this.swapSkill.playReleaseSfx(null, null, false, 0.0, null);
        this.flewOnce = true;
    });
        this.swapSkill.useSoundsFromMob(inf2);
        this.swapSkill.setTimers(inf2.charge, inf2.coolDown, null);
        this.swapSkill.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("flee");
        this.fleeSkill = super.createOldSkill(inf3.id, null);
        this.fleeSkill.setTimers(inf3.charge, inf3.coolDown, null);
        this.fleeSkill.useSoundsFromMob(inf3);
        this.fleeRange = cast(inf3.props.range, Int);
        this.fleeSkill.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var var50: Int;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = Math.ffloor(cast(inf3.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(559939584);
        if (get2 == null || !(var34 < get2.frames) || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(559939584, var34);
                    cd2.fastCheck.set(559939584, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var50 = this.dir;
        } else {
            var var56: Float = this.cx + this.xr;
            var50 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var56 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast(inf3.props.distance, Float);
        mvWalk.hJump(-var50 * propsDistance, 0.5, cast(inf3.props.speed, Float), false);
        var cd3: tool.Cooldown = this.cd;
        var var90: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(562036736);
        if (get3 == null || !(var90 < get3.frames) || !false) {
            if (var90 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var90;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(562036736, var90);
                    cd3.fastCheck.set(562036736, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        this.fleeSkill.playReleaseSfx(null, null, false, 0.0, null);
        this.flewOnce = true;
        return;
    };
    }

    public function cancelChain(): Void {
        super.resetQueuedOldSkill();
        this.count = 0;
    }

    public function getAnimIdFromShootAng(a: Float): String {
        var d: Float = 0.1;
        while (a < -3.141592653589793) {
            a += 6.283185307179586;
        }
        while (a > 3.141592653589793) {
            a -= 6.283185307179586;
        }
        if (-d >= a && a >= -3.14 + d) {
            return "atkUp";
        }
        return (a >= d && 3.14 - d >= a ? "atkDown" : "atk");
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var62: Float;
        var var68: Float;
        var var81: Float;
        var var16: LevelMap;
        var var108: Bool;
        var var109: Bool;
        var var25: Null<Int>;
        var var2: Entity;
        var var29: Bool;
        var var112: LevelMap;
        var eCx2: Int;
        var eCy2: Int;
        var var191: LevelMap;
        var var21: LevelMap;
        var var40: Bool;
        var var277: LevelMap;
        var var279: Int;
        var var282: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var290: Int;
        var var296: LevelMap;
        var var38: LevelMap;
        var var44: Bool;
        var var387: LevelMap;
        var var389: Int;
        var var392: Int;
        var var45: Bool;
        var var397: SpotFlags;
        var var401: Int;
        var var406: Bool;
        var var416: Int;
        var var417: Int;
        var var52: Int;
        var var429: LevelMap;
        var wid2: Int;
        var var448: Bool;
        var wid3: Int;
        var var462: LevelMap;
        var var58: Bool;
        var var516: LevelMap;
        var var518: Int;
        var wid4: Int;
        var var521: Int;
        var var60: Bool;
        var var526: SpotFlags;
        var var530: Int;
        var var536: Int;
        var var542: Int;
        var var545: LevelMap;
        var wid5: Int;
        var var567: Bool;
        var wid6: Int;
        var var581: LevelMap;
        var var636: Bool;
        var var638: LevelMap;
        var var640: Int;
        var wid7: Int;
        var var643: Int;
        var var646: Bool;
        var var649: SpotFlags;
        var var653: Int;
        var var659: Int;
        var var61: ((Int, Int) -> Bool);
        var var671: Int;
        var var673: Int;
        var var698: Int;
        var var708: Int;
        if (e == null) {
            var3 = 99999.0;
        } else {
            if (e == null) {
                var62 = 99999.0;
            } else {
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var108 = !(eCx < 0 || eCx >= var16.wid || eCy < 0 || eCy >= var16.hei || var16.collisions[eCx + eCy * var16.wid] & 1 != 0);
        } else {
            var108 = false;
        }
        if (var108) {
            var109 = false;
            var25 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var29 = false;
            } else {
                if (this._level == null) {
                    var112 = null;
                } else {
                    var112 = this._level.map;
                }
                eCx2 = e.cx;
                eCy2 = e.cy;
                var29 = eCx2 < 0 || eCx2 >= var112.wid || eCy2 < 0 || eCy2 >= var112.hei || var112.collisions[eCx2 + eCy2 * var112.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var29) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var153: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var166: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var175: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var188: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var189: Int = var153;
            var var32: Int = var166;
            var var33: Int = var175;
            var var34: Int = var188;
            if (this._level == null) {
                var191 = null;
            } else {
                var191 = this._level.map;
            }
            if (var153 >= 0 && var153 < var191.wid && var166 >= 0 && var166 < var191.hei) {
                if (var153 < 0 || var153 >= var191.wid || var166 < 0 || var166 >= var191.hei || var191.collisions[var153 + var166 * var191.wid] & 1 != 0 && var191.collisions[var153 + var166 * var191.wid] & 4 == 0) {
                    if (var109) {
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                            if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                                if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                    var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = true;
                }
            } else {
                if (var109) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                        if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                            if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                            } else {
                                var40 = true;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = false;
                }
            }
            if (!var40) {
                if (this._level == null) {
                    var277 = null;
                } else {
                    var277 = this._level.map;
                }
                var279 = cast(var25, Int);
                var282 = var153 + var166 * var277.wid;
                if (var282 >= var277.fastSpots.length) {
                    var42 = false;
                } else {
                    var43 = var277.fastSpots[var282];
                    if (var43 != null) {
                        if (var279 > 31) {
                            var290 = var43.high;
                        } else {
                            var290 = var43.low;
                        }
                        var42 = var290 & 1 << var279 != 0;
                    } else {
                        var42 = false;
                    }
                }
            } else {
                var42 = true;
            }
            if (var42) {
                if (this._level == null) {
                    var296 = null;
                } else {
                    var296 = this._level.map;
                }
                if (var175 >= 0 && var175 < var296.wid && var188 >= 0 && var188 < var296.hei) {
                    if (var175 < 0 || var175 >= var296.wid || var188 < 0 || var188 >= var296.hei || var296.collisions[var175 + var188 * var296.wid] & 1 != 0 && var296.collisions[var175 + var188 * var296.wid] & 4 == 0) {
                        if (var109) {
                            if (this._level == null) {
                                var38 = null;
                            } else {
                                var38 = this._level.map;
                            }
                            if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                                if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                    if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                        var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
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
                    if (var109) {
                        if (this._level == null) {
                            var38 = null;
                        } else {
                            var38 = this._level.map;
                        }
                        if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                            if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                    var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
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
                    if (this._level == null) {
                        var387 = null;
                    } else {
                        var387 = this._level.map;
                    }
                    var389 = cast(var25, Int);
                    var392 = var175 + var188 * var387.wid;
                    if (var392 >= var387.fastSpots.length) {
                        var45 = false;
                    } else {
                        var397 = var387.fastSpots[var392];
                        if (var397 != null) {
                            if (var389 > 31) {
                                var401 = var397.high;
                            } else {
                                var401 = var397.low;
                            }
                            var45 = var401 & 1 << var389 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var406 = !var45;
            } else {
                var406 = true;
            }
            if (var406) {
                return false;
            }
            var var409: Int = var188 - var166;
            var var410: Int = var175 - var153;
            var var412: Int = (var409 < 0 ? -var409 : var409);
            var var414: Int = (var410 < 0 ? -var410 : var410);
            var var415: Bool = var412 > var414;
            if (var412 > var414) {
                var189 = var166;
                var32 = var153;
                var33 = var188;
                var34 = var175;
            }
            if (var33 < var189) {
                var416 = var189;
                var189 = var33;
                var33 = var416;
                var417 = var32;
                var32 = var34;
                var34 = var417;
            }
            var var418: Int = var33 - var189;
            var var419: Int = var34 - var32;
            var var421: Int = Math.floor((var34 - var32 < 0 ? -var419 : var419));
            var var425: Int = Math.floor(var418 / 2.0);
            var var49: Int = var32;
            var var50: Int = (var32 < var34 ? 1 : -1);
            var var426: Bool = true;
            if (var415) {
                var52 = var33 + 1;
                for (var427 in var189...var52) {
                    if (var2._level == null) {
                        var429 = null;
                    } else {
                        var429 = var2._level.map;
                    }
                    if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                        if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                            wid2 = var429.wid;
                            var448 = var429.collisions[var49 + var427 * var429.wid] & 1 != 0;
                        } else {
                            var448 = true;
                        }
                        if (var448) {
                            wid3 = var429.wid;
                            if (var429.collisions[var49 + var427 * var429.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var462 = null;
                                    } else {
                                        var462 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                        if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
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
                        if (var109) {
                            if (var2._level == null) {
                                var462 = null;
                            } else {
                                var462 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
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
                        if (var2._level == null) {
                            var516 = null;
                        } else {
                            var516 = var2._level.map;
                        }
                        var518 = cast(var25, Int);
                        wid4 = var516.wid;
                        var521 = var49 + var427 * var516.wid;
                        if (var521 >= var516.fastSpots.length) {
                            var60 = false;
                        } else {
                            var526 = var516.fastSpots[var521];
                            if (var526 != null) {
                                if (var518 > 31) {
                                    var530 = var526.high;
                                } else {
                                    var530 = var526.low;
                                }
                                var60 = var530 & 1 << var518 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var426 = false;
                        break;
                    }
                    var536 = var425 - var421;
                    var425 = var536;
                    if (var536 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            } else {
                var542 = var33 + 1;
                for (var543 in var189...var542) {
                    if (var2._level == null) {
                        var545 = null;
                    } else {
                        var545 = var2._level.map;
                    }
                    if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                        if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                            wid5 = var545.wid;
                            var567 = var545.collisions[var543 + var49 * var545.wid] & 1 != 0;
                        } else {
                            var567 = true;
                        }
                        if (var567) {
                            wid6 = var545.wid;
                            if (var545.collisions[var543 + var49 * var545.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = var2._level.map;
                                    }
                                    if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                        if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                            if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                                var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                            } else {
                                                var636 = true;
                                            }
                                        } else {
                                            var636 = false;
                                        }
                                    } else {
                                        var636 = false;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = true;
                            }
                        } else {
                            var636 = true;
                        }
                    } else {
                        if (var109) {
                            if (var2._level == null) {
                                var581 = null;
                            } else {
                                var581 = var2._level.map;
                            }
                            if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                    if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                        var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                    } else {
                                        var636 = true;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = false;
                            }
                        } else {
                            var636 = false;
                        }
                    }
                    if (!var636) {
                        if (var2._level == null) {
                            var638 = null;
                        } else {
                            var638 = var2._level.map;
                        }
                        var640 = cast(var25, Int);
                        wid7 = var638.wid;
                        var643 = var543 + var49 * var638.wid;
                        if (var643 >= var638.fastSpots.length) {
                            var646 = false;
                        } else {
                            var649 = var638.fastSpots[var643];
                            if (var649 != null) {
                                if (var640 > 31) {
                                    var653 = var649.high;
                                } else {
                                    var653 = var649.low;
                                }
                                var646 = var653 & 1 << var640 != 0;
                            } else {
                                var646 = false;
                            }
                        }
                    } else {
                        var646 = true;
                    }
                    if (!var646) {
                        var426 = false;
                        break;
                    }
                    var659 = var425 - var421;
                    var425 = var659;
                    if (var659 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            }
            return var426;
        }
        var var663: Int = var153;
        var var664: Int = var166;
        var var665: Int = var175;
        var var666: Int = var188;
        if (var109) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        if (var61(var153, var166) && var61(var175, var188)) {
            var var670: Int = var188 - var166;
            var671 = var175 - var153;
            var673 = (var670 < 0 ? -var670 : var670);
        } else {
            return false;
        }
        var var675: Int = (var671 < 0 ? -var671 : var671);
        var var676: Bool = var673 > var675;
        if (var673 > var675) {
            var663 = var166;
            var664 = var153;
            var665 = var188;
            var666 = var175;
        }
        if (var665 < var663) {
            var var677: Int = var663;
            var663 = var665;
            var665 = var677;
            var var678: Int = var664;
            var664 = var666;
            var666 = var678;
        }
        var var679: Int = var665 - var663;
        var var680: Int = var666 - var664;
        var var684: Int = Math.floor((var666 - var664 < 0 ? -var680 : var680));
        var var688: Int = Math.floor(var679 / 2.0);
        var var689: Int = var664;
        var var690: Int = (var664 < var666 ? 1 : -1);
        var var691: Bool = true;
        if (var676) {
            var var694: Int = var665 + 1;
            for (var695 in var663...var694) {
                if (!var61(var689, var695)) {
                    var691 = false;
                    break;
                }
                var698 = var688 - var684;
                var688 = var698;
                if (var698 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        } else {
            var var704: Int = var665 + 1;
            for (var705 in var663...var704) {
                if (!var61(var705, var689)) {
                    var691 = false;
                    break;
                }
                var708 = var688 - var684;
                var688 = var708;
                if (var708 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        }
        return var691;
    }

    public function getClampedShootAng(e: Entity, baseAng: Float, maxAngDelta: Float): Float {
        var var5: Int;
        var var26: Float;
        var var28: Float;
        var var35: Float;
        var var48: Float;
        var var14: Bool;
        var var69: Float;
        var dir2: Int = this.dir;
        if (e == null) {
            var5 = this.dir;
        } else {
            var5 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (dir2 == var5) {
            if (e == null) {
                var26 = 99999.0;
            } else {
                if (e == null) {
                    var28 = 99999.0;
                } else {
                    var35 = this.cx + this.xr - (e.cx + e.xr);
                    var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var28 = var35 * var35 + var48 * var48;
                }
                var26 = Math.sqrt(var28);
            }
            var14 = var26 <= 3.0;
        } else {
            var14 = true;
        }
        if (var14) {
            return (this.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        }
        if (e == null) {
            var69 = 0.0;
        } else {
            var69 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - super.get_shootX());
        }
        var a: Float = var69 + Math.random() * 0.06 * (Std.random(2) * 2 - 1);
        var var102: Float = a;
        while (var102 < -3.141592653589793) {
            var102 += 6.283185307179586;
        }
        while (var102 > 3.141592653589793) {
            var102 -= 6.283185307179586;
        }
        var var110: Float = baseAng;
        while (var110 < -3.141592653589793) {
            var110 += 6.283185307179586;
        }
        while (var110 > 3.141592653589793) {
            var110 -= 6.283185307179586;
        }
        var da: Float = var102 - var110;
        while (da < -3.141592653589793) {
            da += 6.283185307179586;
        }
        while (da > 3.141592653589793) {
            da -= 6.283185307179586;
        }
        if (da < -maxAngDelta) {
            a = baseAng - maxAngDelta;
        } else {
            if (maxAngDelta < da) {
                a = baseAng + maxAngDelta;
            }
        }
        return a;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var f: Float = super.getDiminishingFactor(60, 3, 10, null);
            super.setAffectS(8, 0.45 * f);
            this.cancelChain();
        }
        super.setAffectS(49, 3.5);
    }

    public function shoot(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, ang: Float): Void {
        var pivot2: SpritePivot;
        var var34: LibGroup;
        var var91: LibGroup;
        var var39: FrameData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var var7: Null<Float> = inf.props.speed;
        if (var7 == null) {
            var7 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this, atk, ang, var7, "smallArrow");
        b.init();
        var p: HParticle = this._level.fx.playAnimOld("shot", super.get_shootX() + Math.cos(ang) * 30.0, this.get_shootY() + Math.sin(ang) * 30.0, this.dir, null, null, null);
        p.scaleX = 1.0;
        p.rotation = ang;
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(310637, 1.0, null);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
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
        if (bSpr.groupName != "kunai") {
            bSpr.groupName = "kunai";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var34 = lib3.currentGroup;
            } else {
                var34 = lib3.groups.get(groupName2);
            }
            bSpr.group = var34;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var91 = lib2.currentGroup;
            } else {
                var91 = lib2.groups.get(groupName3);
            }
            if (var91 == null) {
                var39 = null;
            } else {
                var39 = var91.frames[0];
            }
            bSpr.frameData = var39;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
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
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        b.sprScaleX = b.sprScaleY = 2.0;
        atk.onHit = (__lam0: Entity, __lam1: Entity) -> __anon_28169(__ClosureCtx_13317.Ctx(inf, atk, this), __lam0, __lam1);
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var44: LevelMap;
        var cx2: Int;
        var var46: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var69: LevelMap;
        var var71: Int;
        var var72: Int;
        var var87: Bool;
        var aTarget4: Entity;
        var distToTarget: Float;
        var var94: Float;
        var var101: Float;
        var var114: Float;
        var aTarget2: Entity;
        var var119: Int;
        var var134: Float;
        var var138: Float;
        var var142: Int;
        var pf: Platform;
        var var151: Float;
        var hasSpaceToJumpBack: Bool;
        var aTarget3: Entity;
        var swapSkill2: OldSkill;
        var var161: Int;
        var aTarget5: Entity;
        var var197: Int;
        var var212: Float;
        var var216: Float;
        var var219: Int;
        var pf2: Platform;
        var var228: Float;
        var var242: Float;
        var aTarget6: Entity;
        var var250: Int;
        var var265: Float;
        var var269: Float;
        var var272: Int;
        var pf3: Platform;
        var var281: Float;
        var move2: tool.AutoMove;
        var pf4: Platform;
        var aTarget7: Entity;
        var var288: Int;
        var var302: Int;
        var pf5: Platform;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var44 = null;
                } else {
                    var44 = this._level.map;
                }
                cx2 = this.cx;
                var46 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var44.wid || var46 < 0 || var46 >= var44.hei || var44.collisions[cx2 + var46 * var44.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var69 = null;
                            } else {
                                var69 = this._level.map;
                            }
                            var71 = this.cx;
                            var72 = this.cy;
                            var19 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var69 = null;
                        } else {
                            var69 = this._level.map;
                        }
                        var71 = this.cx;
                        var72 = this.cy;
                        var19 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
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
        if (!var19 || super.get_pf() == null) {
            return;
        }
        if (this.queuedOldSkill == null) {
            var87 = false;
        } else {
            var87 = null == null || this.queuedOldSkill.a == null;
        }
        if (var87 || super.hasSkillCharging()) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.aTarget.get_pf() == super.get_pf()) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    distToTarget = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var94 = 99999.0;
                    } else {
                        var101 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var114 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var94 = var101 * var101 + var114 * var114;
                    }
                    distToTarget = Math.sqrt(var94);
                }
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var119 = this.dir;
                } else {
                    var119 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var134 = 0.0;
                } else {
                    var138 = this.cx + this.xr;
                    if (-var119 == -1) {
                        var142 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var142 = pf.left + pf.wid - 1 + 1;
                    }
                    var151 = var138 - var142;
                    var134 = (var151 < 0.0 ? -var151 : var151);
                }
                hasSpaceToJumpBack = var134 > 3.0;
                if (distToTarget <= 3.0 && this.swapSkill.isReady() && super.get_pf().wid >= 4 && !hasSpaceToJumpBack && !super.moveBlocked()) {
                    aTarget3 = this.aTarget;
                    swapSkill2 = this.swapSkill;
                    if (aTarget3 == null) {
                        var161 = this.dir;
                    } else {
                        var161 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    swapSkill2.prepare(var161);
                } else {
                    if (hasSpaceToJumpBack && (this.fleeRange >= distToTarget || !this.flewOnce)) {
                        if (!super.moveBlocked() && super.lookAtDelayed(this.aTarget) && this.fleeSkill.isReady()) {
                            this.move.stop();
                            this.fleeSkill.prepare(null);
                        }
                    } else {
                        if (distToTarget <= 8.0) {
                            super.lookAtDelayed(this.aTarget);
                            this.move.stop();
                        } else {
                            this.move.goto(this.aTarget.cx, this.aTarget.cy);
                        }
                    }
                }
            } else {
                aTarget5 = this.aTarget;
                if (aTarget5 == null) {
                    var197 = this.dir;
                } else {
                    var197 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var212 = 0.0;
                } else {
                    var216 = this.cx + this.xr;
                    if (var197 == -1) {
                        var219 = super.get_pf().left;
                    } else {
                        pf2 = super.get_pf();
                        var219 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var228 = var216 - var219;
                    var212 = (var228 < 0.0 ? -var228 : var228);
                }
                if (var212 <= 2.0 && super.getOldSkill("flee").isReady()) {
                    super.getOldSkill("flee").prepare(null);
                } else {
                    var242 = this.cx - this.aTarget.cx;
                    if ((var242 < 0.0 ? -var242 : var242) <= 4.0) {
                        super.lookAtDelayed(this.aTarget);
                        this.move.stop();
                    } else {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var250 = this.dir;
                        } else {
                            var250 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var265 = 0.0;
                        } else {
                            var269 = this.cx + this.xr;
                            if (var250 == -1) {
                                var272 = super.get_pf().left;
                            } else {
                                pf3 = super.get_pf();
                                var272 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var281 = var269 - var272;
                            var265 = (var281 < 0.0 ? -var281 : var281);
                        }
                        if (var265 > 5.0) {
                            move2 = this.move;
                            pf4 = super.get_pf();
                            aTarget7 = this.aTarget;
                            if (aTarget7 == null) {
                                var288 = this.dir;
                            } else {
                                var288 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (var288 == -1) {
                                var302 = pf4.left;
                            } else {
                                var302 = pf4.left + pf4.wid - 1;
                            }
                            pf5 = super.get_pf();
                            move2.goto(var302, pf5.walkY);
                        } else {
                            this.move.stop();
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(559939584)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(589299712)) {
                var9 = true;
            } else {
                var31 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(589299712);
                if (get2 == null || !(var31 < get2.frames) || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(589299712, var31);
                            cd2.fastCheck.set(589299712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var47 = !var9;
        } else {
            var47 = false;
        }
        if (var47 && !super.invisibilitySuspended()) {
            tool.OnionSkin.fromEntity(this, null, 1472999, 0.6);
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.Hero)) {
            super.setAffectS(49, 3.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.KunaiMaster.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.KunaiMaster.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.flewOnce ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("flewOnce");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.KunaiMaster.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.flewOnce = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_28158(inf: __ClosureCtx_13299, ang: Float): Void {
        (switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; })._level.fx.chargeCircleToDot((switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).get_shootX() - (switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).dir * 24, (switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).get_shootY(), 24.0, ang, 16632320, 16580608);
        var var14: Bool = (switch (inf) { case __ClosureCtx_13299.Ctx(_, _, __param, _): __param; })[0];
        if (var14) {
            var clampedShootAng: Float = (switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).getClampedShootAng((switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).aTarget, ((switch (inf) { case __ClosureCtx_13299.Ctx(_, _, _, __param): __param; }).dir == 1 ? 0.0 : 3.14), cast((switch (inf) { case __ClosureCtx_13299.Ctx(__param, _, _, _): __param; }).props.ang, Float));
            var var22: Array<Float> = (switch (inf) { case __ClosureCtx_13299.Ctx(_, __param, _, _): __param; });
            var22[0] = clampedShootAng;
        }
    }

    public static function __anon_28159(inf: __ClosureCtx_13301, lastShootAng: Float): Void {
        var var2: Array<Float> = (switch (inf) { case __ClosureCtx_13301.Ctx(_, __param, _, _): __param; });
        var2[0] = (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, __param, _): __param; })[0];
        (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, _, __param): __param; }).shoot((switch (inf) { case __ClosureCtx_13301.Ctx(__param, _, _, _): __param; }), (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, __param, _): __param; })[0]);
        var var32: en.mob.KunaiMaster = (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, _, __param): __param; });
        var var34: Int = var32.count - 1;
        var32.count = var34;
        if (var34 > 0) {
            var oldSkill: OldSkill = (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, _, __param): __param; }).getOldSkill("chain");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain";
            }
            var var17: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (inf) { case __ClosureCtx_13301.Ctx(_, _, _, __param): __param; }).queueAttack(var17, false, null);
        }
    }

    public static function __anon_28163(lastShootAng: __ClosureCtx_13308, ang: Float): Void {
        (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, __param, _): __param; })._level.fx.chargeCircleToDot((switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, __param, _): __param; }).get_shootX(), (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, __param, _): __param; }).get_shootY(), 24.0, ang, 16632320, 16580608);
        var var14: Bool = (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, __param, _, _): __param; })[0];
        if (var14) {
            var clampedShootAng: Float = (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, __param, _): __param; }).getClampedShootAng((switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, __param, _): __param; }).aTarget, (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(__param, _, _, _, _): __param; })[0], cast((switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, _, _, _, __param): __param; }).props.ang, Float));
            var var36: Array<Float> = (switch (lastShootAng) { case __ClosureCtx_13308.Ctx(_, __param, _, _, _): __param; });
            var36[0] = clampedShootAng;
        }
    }

    public static function __anon_28164(lastShootAng: __ClosureCtx_13310, ang: Float): Void {
        var var2: Array<Float> = (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(__param, _, _, _): __param; });
        var2[0] = (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, __param, _, _): __param; })[0];
        (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, _, __param, _): __param; }).shoot((switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, _, _, __param): __param; }), (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, __param, _, _): __param; })[0]);
        var var32: en.mob.KunaiMaster = (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, _, __param, _): __param; });
        var var34: Int = var32.count - 1;
        var32.count = var34;
        if (var34 > 0) {
            var oldSkill: OldSkill = (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, _, __param, _): __param; }).getOldSkill("chain");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain";
            }
            var var17: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (lastShootAng) { case __ClosureCtx_13310.Ctx(_, _, __param, _): __param; }).queueAttack(var17, false, null);
        }
    }

    public static function __anon_28169(inf: __ClosureCtx_13317, atk: Entity, this_: Entity): Void {
        if ((switch (inf) { case __ClosureCtx_13317.Ctx(_, __param, _): __param; }).isSuccess()) {
            var var23: Float = ((switch (inf) { case __ClosureCtx_13317.Ctx(_, _, __param): __param; }).brutalityTier + (switch (inf) { case __ClosureCtx_13317.Ctx(_, _, __param): __param; }).survivalTier + (switch (inf) { case __ClosureCtx_13317.Ctx(_, _, __param): __param; }).tacticTier) / 3.0;
            this_.setAffectS(90, cast((switch (inf) { case __ClosureCtx_13317.Ctx(__param, _, _): __param; }).props.duration, Float), Const.scaleMobValueToTier((switch (inf) { case __ClosureCtx_13317.Ctx(__param, _, _): __param; }).props.dps, Std.int(var23)), null);
        }
    }
}
