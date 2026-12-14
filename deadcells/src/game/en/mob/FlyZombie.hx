// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class FlyZombie extends en.Mob {
    public static var __eclids: Array<Int> = [10677, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.FlyZombie);

    public var birdCageSkillInfo: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var rushSkillInfo: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var children: Array<en.mob.S_ZombieFly>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FlyZombie", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (Std.random(100) < 20) {
            super.hide(0.4);
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FlyZombie {
        var e: en.mob.FlyZombie = new en.mob.FlyZombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.rushSkillInfo = super.getOldSkillInfos("rush");
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/flyZombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/flyZombie0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.moveSpeedMul, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        en.mob.S_ZombieFly.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.5);
    }

    public override function reveal(): Void {
        super.reveal();
        var play2: AnimManager = this.spr.get_anim().play("rise", null, null);
        var var31: Float = 0.6 + Math.random() * 0.09999999999999998;
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var31;
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_rising.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (this.children == null) {
            this.children = new Array();
        }
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("birdCage");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius * 2.0);
        atk1.canUse = () -> this.children.length < cast(inf1.props.count, Int);
        this.birdCageSkillInfo = inf1;
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var p: Float;
        var i: Int = 0;
        var var36: Int = (cast(inf1.props.count, Int) : Int) - this.children.length;
        while (i < var36) {
            i++;
            var var12: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var brutalityTier2: Int = this.brutalityTier;
            var var41: en.mob.FlyZombie = this;
            var survivalTier2: Int = var41.survivalTier;
            var var42: Int = brutalityTier2 + var41.survivalTier;
            var var43: en.mob.FlyZombie = this;
            var tacticTier2: Int = var43.tacticTier;
            var var46: Float = (var42 + var43.tacticTier) / 3.0;
            var var47: Int = Std.int(var46);
            var brutalityTier3: Int = this.brutalityTier;
            var var50: en.mob.FlyZombie = this;
            var survivalTier3: Int = var50.survivalTier;
            var var51: Int = brutalityTier3 + var50.survivalTier;
            var var52: en.mob.FlyZombie = this;
            var tacticTier3: Int = var52.tacticTier;
            var var21: Int = Std.int((var51 + var52.tacticTier) / 3.0);
            var e: en.mob.S_ZombieFly = new en.mob.S_ZombieFly(var12, cx2, cy2, var47, var21);
            e.init();
            e.parent = this;
            e.angle = 0.0;
            var var59: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf1;
            var radius2: Float = var59.radius;
            e.distance = var59.radius * 24.0;
            var var62: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf1;
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = var62.props;
            e.angSpeedFctr = cast(var62.props.speed, Float);
            e.setAffectS(5, 0.4, 0.0, null);
            var eCd: tool.Cooldown = e.cd;
            var eCd2: tool.Cooldown = e.cd;
            var var71: Float = Math.ffloor(0.4 * e.cd.baseFps * 1000.0);
            var var73: Float = var71 / 1000.0;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst> = eCd.fastCheck;
            var get2: Dynamic = eCd.fastCheck.get(377487360);
            var var31: tool.Cooldown.CdInst = get2;
            if (var31 == null || var73 >= var31.frames || !false) {
                if (var73 <= 0.0 && var31 != null) {
                    if (var31 != null) {
                        eCd.cdList.remove(var31);
                        var31.frames = 0.0;
                        eCd.fastCheck.remove(var31.k);
                    }
                } else {
                    if (var31 != null) {
                        var31.frames = var73;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(377487360, var73);
                        eCd.fastCheck.set(377487360, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            var var88: en.mob.FlyZombie = this;
            var children2: Array<Dynamic> = var88.children;
            var88.children.push(e);
            if (this.aTarget != null) {
                e.setNemesisTarget(this.aTarget);
                e.addThreat(this.aTarget, 100.0);
            }
        }
        this.reorganizeFlies();
        for (fly in this.children) {
            p = 0.3 + Math.random() * 0.2;
            fly.bump(Math.cos(fly.angle) * p, Math.sin(fly.angle) * p, null);
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("rush");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.range, Int), 2.0, inf2.props.distance, null, null);
        var toX: Array<Int> = [0];
        atk2.canUse = () -> this.children.length > 0;
        atk2.dynOnChargeStart = () -> {
        var var15: Int;
        var distMax: Int = Std.int(cast(inf2.props.distance, Float)) + cast(inf2.props.range, Int);
        var var28: Int = this.cx - this.aTarget.cx;
        var distToTarget: Int = (var28 < 0 ? -var28 : var28);
        var var14: Array<Int> = toX;
        if (distMax < distToTarget) {
            var15 = distMax;
        } else {
            var15 = distToTarget;
        }
        var14[0] = var15;
        this._level.fx.linePreviewFaded((this.cx + this.xr) * 24.0 + this.dir * 0.3 * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.0, this.dir * toX[0] * 24, 0.3, 14540253, null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1700790272);
        if (get2 == null || var32 >= get2.frames || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1700790272, var32);
                    cd2.fastCheck.set(1700790272, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().setStateAnimSpeed("walk", cast(inf2.props.speed, Float));
        var move2: tool.AutoMove = this.move;
        var var56: Int = this.cx + toX[0] * this.dir;
        var var57: en.mob.FlyZombie = this;
        move2.goto(var56, var57.cy);
        return;
    };
    }

    public function resetBirdCageCooldown(): Void {
        var oldSkill: OldSkill = super.getOldSkill("birdCage");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "birdCage";
        }
        var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (!(0.0 < atk.coolDownF)) {
            atk.startCooldown(null);
        }
    }

    public override function getMoveSpeedMul(): Float {
        var var2: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd.fastCheck.exists(1700790272)) {
            var2 = this.rushSkillInfo.props.speed;
        } else {
            var2 = cast 1;
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var oldSkill2: OldSkill;
        super.fixedUpdate();
        var count: Int = this.children.length;
        var oldSkill: OldSkill = super.getOldSkill("birdCage");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "birdCage";
        }
        var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if ((this.queuedOldSkill == null || this.queuedOldSkill.a != atk) && atk.coolDownF <= 0.0 && count < cast(this.birdCageSkillInfo.props.count, Int) && count > 0) {
            super.queueAttack(atk, false, null);
        }
        if (this.cd.fastCheck.exists(1700790272)) {
            tool.OnionSkin.fromEntity(this, null, null);
            if (!this.move.hasTarget() || super.hasSkillCharging()) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1700790272);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                this.spr.get_anim().setStateAnimSpeed("walk", 1.0);
                this.move.stop();
                oldSkill2 = super.getOldSkill("cc");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                super.queueAttack(Std.downcast(oldSkill2, tool.skill.OldMobSkill), false, null);
            }
        }
    }

    public override function canUpdateMove(): Bool {
        if (super.canUpdateMove()) {
            return !this.cd.fastCheck.exists(1700790272);
        }
        return false;
    }

    public function removeChildren(fly: en.mob.S_ZombieFly): Void {
        this.children.remove(fly);
        if (this.life > 0 && !this.destroyed && this.oldSkills != null) {
            var oldSkill: OldSkill = super.getOldSkill("birdCage");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "birdCage";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (!(0.0 < atk.coolDownF)) {
                atk.startCooldown(null);
            }
        }
    }

    public function reorganizeFlies(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var fly: en.mob.S_ZombieFly;
        var flyCd: tool.Cooldown;
        var var87: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.children.length == 0) {
            return;
        }
        var startFly: en.mob.S_ZombieFly = this.children[0];
        startFly.linked = this.children[this.children.length - 1];
        var startFlyCd: tool.Cooldown = startFly.cd;
        var var40: Float = Math.ffloor(0.8 * startFly.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = startFlyCd.fastCheck.get(-2069889024);
        if (get2 == null || var40 >= get2.frames || !false) {
            if (var40 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    startFlyCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    startFlyCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var40;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2069889024, var40);
                    startFlyCd.fastCheck.set(-2069889024, cdInst);
                    startFlyCd.cdList.push(cdInst);
                }
            }
        }
        if (this.children.length == 2) {
            this.children[1].linked = null;
            return;
        }
        var i: Int = 0;
        var startAngle: Float = startFly.angle;
        var childrenLength: Int = this.children.length;
        for (i in 1...childrenLength) {
            fly = this.children[i];
            if (fly.life <= 0) {
                continue;
            }
            fly.angle = startAngle - i * 6.283185307179586 / this.children.length;
            flyCd = fly.cd;
            var87 = Math.ffloor(0.8 * fly.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = flyCd.fastCheck;
            get3 = flyCd.fastCheck.get(-2069889024);
            if (get3 == null || var87 >= get3.frames || !false) {
                if (var87 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        flyCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        flyCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var87;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-2069889024, var87);
                        flyCd.fastCheck.set(-2069889024, cdInst2);
                        flyCd.cdList.push(cdInst2);
                    }
                }
            }
            fly.linked = this.children[i - 1];
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyZombie.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.FlyZombie.__clid;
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
        var children2: Array<en.mob.S_ZombieFly> = cast this.children;
        if (children2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var20: Int = children2.length + 1;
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
            for (var10 in children2) {
                __ctx.addKnownRef(var10);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("children");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.S_ZombieFly") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.FlyZombie.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<en.mob.S_ZombieFly>;
        var e0: en.mob.S_ZombieFly;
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
            var8 = ([] : Array<en.mob.S_ZombieFly>);
            var var30: Int = var19 - 1;
            for (var11 in 0...var30) {
                e0 = (cast __ctx.getRef(en.mob.S_ZombieFly, en.mob.S_ZombieFly.__clid) : en.mob.S_ZombieFly);
                var8[var11] = e0;
            }
        }
        this.children = var8;
    }
}
