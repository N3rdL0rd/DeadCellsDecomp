// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12192;
import tool.Cooldown.__ClosureCtx_12199;
class Arbiter extends en.Mob {
    public static var __eclids: Array<Int> = [41524, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Arbiter);

    public var dodge: OldSkill;
    public var distAngMax: Float;
    public var vShootDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.vShootDir = 0;
        this.distAngMax = 0.2617916666666667;
        super(lvl, x, y, "Arbiter", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Arbiter {
        var e: en.mob.Arbiter = new en.mob.Arbiter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/arbiter_tracks.json", hxd.res.Resource));
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/arbiter.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/arbiter0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.2, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var29: Array<String> = ["idle", "walk"];
        var var93_src = ["land"];
        for (var93 in var93_src) {
            for (var96 in var29) {
                anim.registerTransition(var93, var96, "rise", 1.0, false, null);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.animationTracks = null;
    }

    public override function get_shootX(): Float {
        if (this.spr.groupName != "atkLoad" && this.spr.groupName != "atkA" && this.spr.groupName != "atkUpA" && this.spr.groupName != "atkDownA") {
            if (this.spr.groupName != "atkB" && this.spr.groupName != "atkUpB" && this.spr.groupName != "atkDownB") {
                if (this.spr.groupName != "atkC" && this.spr.groupName != "atkUpC" && this.spr.groupName != "atkDownC") {
                    return super.get_shootX();
                }
                return this.getTrackX("Bip001 Head") + this.dir * 5;
            }
            return this.getTrackX("Bip001 R Hand") + this.dir * 5;
        }
        return this.getTrackX("Bip001 L Hand") + this.dir * 5;
    }

    public override function get_shootY(): Float {
        if (this.spr.groupName == "atkLoad") {
            return this.getTrackY("Bip001 L Hand") - 16.0;
        }
        if (this.spr.groupName != "atkA" && this.spr.groupName != "atkUpA" && this.spr.groupName != "atkDownA") {
            if (this.spr.groupName != "atkB" && this.spr.groupName != "atkUpB" && this.spr.groupName != "atkDownB") {
                if (this.spr.groupName != "atkC" && this.spr.groupName != "atkUpC" && this.spr.groupName != "atkDownC") {
                    return super.get_shootY();
                }
                return this.getTrackY("Bip001 Head") - 8.0;
            }
            return this.getTrackY("Bip001 R Hand") - 8.0;
        }
        return this.getTrackY("Bip001 L Hand") - 8.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var shootId: Array<Int> = [0];
        var angDelta: Array<Float> = [0.0];
        var baseAng: Array<Null<Float>> = [null];
        var baseDir: Array<Int> = [this.dir];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot0");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.canUse = () -> !this.cd.fastCheck.exists(-2128609280);
        atk.dynOnChargeStart = () -> {
        var var63: Float;
        var var85: Int;
        var var90: Float;
        var var21: Null<Float>;
        var dir2: Int;
        var dir3: Int;
        var var169: Int;
        var var207: Float;
        var var209: Float;
        var var220: Float;
        var var238: Float;
        var var44: Bool;
        var eCd: tool.Cooldown;
        var var253: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 != null && aTarget2.life > 0 && !aTarget2.destroyed) {
            if (aTarget2 == null) {
                var63 = 0.0;
            } else {
                var63 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX());
            }
            if (aTarget2 == null) {
                var85 = this.dir;
            } else {
                var90 = this.cx + this.xr;
                var85 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var90 * 24.0 ? -1 : 1);
            }
            var var99: Float = (var85 == 1 ? 0.0 : 3.14);
            var var100: Float = var63;
            while (var100 < -3.141592653589793) {
                var100 += 6.283185307179586;
            }
            while (var100 > 3.141592653589793) {
                var100 -= 6.283185307179586;
            }
            var var107: Float = var99;
            while (var107 < -3.141592653589793) {
                var107 += 6.283185307179586;
            }
            while (var107 > 3.141592653589793) {
                var107 -= 6.283185307179586;
            }
            var var113: Float = var100 - var107;
            while (var113 < -3.141592653589793) {
                var113 += 6.283185307179586;
            }
            while (var113 > 3.141592653589793) {
                var113 -= 6.283185307179586;
            }
            if ((var113 < 0.0 ? -var113 : var113) < this.distAngMax) {
                var21 = var63;
            } else {
                if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    dir2 = this.dir;
                    if (dir2 == 1) {
                        var21 = -this.distAngMax;
                    } else {
                        var21 = 3.14 + this.distAngMax;
                    }
                } else {
                    dir3 = this.dir;
                    if (dir3 == 1) {
                        var21 = this.distAngMax;
                    } else {
                        var21 = 3.14 - this.distAngMax;
                    }
                }
            }
        } else {
            var21 = null;
        }
        var var162: Array<Null<Float>> = baseAng;
        var162[0] = var21;
        var aTarget3: Entity = this.aTarget;
        var var32: Array<Int> = baseDir;
        if (aTarget3 == null) {
            var169 = this.dir;
        } else {
            var var175: Float = this.cx + this.xr;
            var169 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var175 * 24.0 ? -1 : 1);
        }
        var32[0] = var169;
        var var186: Array<Int> = shootId;
        var186[0] = 0;
        atk.playChargeSfx(null, null, false, 0.0, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41524) : Array<en.mob.Arbiter>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var207 = 99999.0;
                } else {
                    if (e == null) {
                        var209 = 99999.0;
                    } else {
                        var220 = this.cx + this.xr - (e.cx + e.xr);
                        var238 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var209 = var220 * var220 + var238 * var238;
                    }
                    var207 = Math.sqrt(var209);
                }
                var44 = var207 <= 30.0;
            } else {
                var44 = false;
            }
            if (var44) {
                eCd = e.cd;
                var253 = Math.ffloor(cast(inf.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2128609280);
                if (get2 != null && var253 < get2.frames && false) {
                    continue;
                }
                if (var253 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var253;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2128609280, var253);
                        eCd.fastCheck.set(-2128609280, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.setAffectS(16, 1.0, 0.0, null);
        return;
    };
        atk.dynOnCharging = __anon_27328;
        atk.dynOnAttackAnim = () -> {
        var var23: String;
        var var10: Float = cast(baseAng[0], Float);
        while (var10 < -3.141592653589793) {
            var10 += 6.283185307179586;
        }
        while (var10 > 3.141592653589793) {
            var10 -= 6.283185307179586;
        }
        var var39: Float = -1.57;
        while (var39 < -3.141592653589793) {
            var39 += 6.283185307179586;
        }
        while (var39 > 3.141592653589793) {
            var39 -= 6.283185307179586;
        }
        var var45: Float = var10 - var39;
        while (var45 < -3.141592653589793) {
            var45 += 6.283185307179586;
        }
        while (var45 > 3.141592653589793) {
            var45 -= 6.283185307179586;
        }
        if ((var45 < 0.0 ? -var45 : var45) <= 1.2) {
            this.vShootDir = -1;
        } else {
            var var17: Float = cast(baseAng[0], Float);
            while (var17 < -3.141592653589793) {
                var17 += 6.283185307179586;
            }
            while (var17 > 3.141592653589793) {
                var17 -= 6.283185307179586;
            }
            var var67: Float = 1.57;
            while (var67 < -3.141592653589793) {
                var67 += 6.283185307179586;
            }
            while (var67 > 3.141592653589793) {
                var67 -= 6.283185307179586;
            }
            var var73: Float = var17 - var67;
            while (var73 < -3.141592653589793) {
                var73 += 6.283185307179586;
            }
            while (var73 > 3.141592653589793) {
                var73 -= 6.283185307179586;
            }
            if ((var73 < 0.0 ? -var73 : var73) <= 1.2) {
                this.vShootDir = 1;
            } else {
                this.vShootDir = 0;
            }
        }
        var vShootDir2: Int = this.vShootDir;
        if (vShootDir2 == 0) {
            var23 = inf.execAnim;
        } else {
            var23 = (this.vShootDir == -1 ? "atkUpA" : "atkDownA");
        }
        var play2: AnimManager = this.spr.get_anim().play(var23, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        return;
    };
        atk.dynOnAnnounce = () -> {
        var var9: Float;
        var var57: Int;
        var var62: Float;
        var newAng: Null<Float>;
        var dir2: Int;
        var dir3: Int;
        var var141: Int;
        var var147: Float;
        var var20: Bool;
        var var810: Null<Float>;
        var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var207: Float;
        var var208: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var ad: Float;
        var var213: en.mob.Arbiter;
        var var214: pr.Level;
        var var259: en.mob.Arbiter;
        var var260: pr.Level;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 != null && aTarget2.life > 0 && !aTarget2.destroyed) {
            if (aTarget2 == null) {
                var9 = 0.0;
            } else {
                var9 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX());
            }
            if (aTarget2 == null) {
                var57 = this.dir;
            } else {
                var62 = this.cx + this.xr;
                var57 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var62 * 24.0 ? -1 : 1);
            }
            var var71: Float = (var57 == 1 ? 0.0 : 3.14);
            var var72: Float = var9;
            while (var72 < -3.141592653589793) {
                var72 += 6.283185307179586;
            }
            while (var72 > 3.141592653589793) {
                var72 -= 6.283185307179586;
            }
            var var79: Float = var71;
            while (var79 < -3.141592653589793) {
                var79 += 6.283185307179586;
            }
            while (var79 > 3.141592653589793) {
                var79 -= 6.283185307179586;
            }
            var var85: Float = var72 - var79;
            while (var85 < -3.141592653589793) {
                var85 += 6.283185307179586;
            }
            while (var85 > 3.141592653589793) {
                var85 -= 6.283185307179586;
            }
            if ((var85 < 0.0 ? -var85 : var85) < this.distAngMax) {
                newAng = var9;
            } else {
                if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    dir2 = this.dir;
                    if (dir2 == 1) {
                        newAng = -this.distAngMax;
                    } else {
                        newAng = 3.14 + this.distAngMax;
                    }
                } else {
                    dir3 = this.dir;
                    if (dir3 == 1) {
                        newAng = this.distAngMax;
                    } else {
                        newAng = 3.14 - this.distAngMax;
                    }
                }
            }
        } else {
            newAng = null;
        }
        if (newAng != null) {
            var aTarget3: Entity = this.aTarget;
            var var137: Int = baseDir[0];
            if (aTarget3 == null) {
                var141 = this.dir;
            } else {
                var147 = this.cx + this.xr;
                var141 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var147 * 24.0 ? -1 : 1);
            }
            var20 = var137 == var141;
        } else {
            var20 = false;
        }
        var var23: Array<Null<Float>> = baseAng;
        if (var20) {
            var810 = newAng;
        } else {
            var810 = baseAng[0];
        }
        var23[0] = var810;
        this._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng[0], Float)) * 20.0, this.get_shootY() + Math.sin(cast(baseAng[0], Float)) * 20.0, cast(baseAng[0], Float), 240.0, 0.5, 15745551, null);
        var propsCount: Null<Int> = inf.props.count;
        for (i in 1...cast(propsCount, Int)) {
            oldSkillInfos = this.getOldSkillInfos("shoot0");
            props2 = oldSkillInfos.props;
            var207 = 0.5 * cast(oldSkillInfos.props.ang, Float) * i;
            var208 = inf;
            props3 = var208.props;
            ad = var207 / ((cast(var208.props.count, Int) : Int) - 1);
            var213 = this;
            var214 = var213._level;
            var213._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng[0], Float) - ad) * 20.0, this.get_shootY() + Math.sin(cast(baseAng[0], Float) - ad) * 20.0, cast(baseAng[0], Float) - ad, 240.0, 0.5, 15745551, i * 0.35);
            var259 = this;
            var260 = var259._level;
            var259._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng[0], Float) + ad) * 20.0, this.get_shootY() + Math.sin(cast(baseAng[0], Float) + ad) * 20.0, cast(baseAng[0], Float) + ad, 240.0, 0.5, 15745551, i * 0.35);
        }
        return;
    };
        atk.dynOnExecute = (__anon_27331).bind(__ClosureCtx_12192.Ctx(shootId, baseAng, inf, atk, this), _);
        atk.canUseOn = function(e: Entity): Bool {
        var ang: Float;
        var var31: Int;
        if (e == null) {
            ang = 0.0;
        } else {
            ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        if (e == null) {
            var31 = this.dir;
        } else {
            var31 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var42: Float = (var31 == 1 ? 0.0 : 3.14);
        var var43: Float = ang;
        while (var43 < -3.141592653589793) {
            var43 += 6.283185307179586;
        }
        while (var43 > 3.141592653589793) {
            var43 -= 6.283185307179586;
        }
        var var50: Float = var42;
        while (var50 < -3.141592653589793) {
            var50 += 6.283185307179586;
        }
        while (var50 > 3.141592653589793) {
            var50 -= 6.283185307179586;
        }
        var var56: Float = var43 - var50;
        while (var56 < -3.141592653589793) {
            var56 += 6.283185307179586;
        }
        while (var56 > 3.141592653589793) {
            var56 -= 6.283185307179586;
        }
        return (var56 < 0.0 ? -var56 : var56) < this.distAngMax * 3.0;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(cast 11);
        atk1.dynOnChargeStart = () -> {
        atk1.playChargeSfx(null, null, false, 0.0, null);
        var var35: Float = 0.5 * cast(this.getOldSkillInfos("shoot0").props.ang, Float) * shootId[0] / ((cast(this.getOldSkillInfos("shoot0").props.count, Int) : Int) - 1);
        var var19: Array<Float> = angDelta;
        var19[0] = var35;
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var var1: String;
        var vShootDir2: Int = this.vShootDir;
        if (vShootDir2 == 0) {
            var1 = inf1.execAnim;
        } else {
            var1 = (this.vShootDir == -1 ? "atkUpB" : "atkDownB");
        }
        var play2: AnimManager = this.spr.get_anim().play(var1, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        return;
    };
        atk1.dynOnExecute = (__anon_27335).bind(__ClosureCtx_12199.Ctx(shootId, angDelta, baseAng, this, inf1, atk1), _);
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(cast 11);
        atk2.dynOnChargeStart = () -> {
        atk2.playChargeSfx(null, null, false, 0.0, null);
        var var35: Float = 0.5 * cast(this.getOldSkillInfos("shoot0").props.ang, Float) * shootId[0] / ((cast(this.getOldSkillInfos("shoot0").props.count, Int) : Int) - 1);
        var var19: Array<Float> = angDelta;
        var19[0] = var35;
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var var1: String;
        var vShootDir2: Int = this.vShootDir;
        if (vShootDir2 == 0) {
            var1 = inf2.execAnim;
        } else {
            var1 = (this.vShootDir == -1 ? "atkUpC" : "atkDownC");
        }
        var play2: AnimManager = this.spr.get_anim().play(var1, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        return;
    };
        atk2.dynOnExecute = (__anon_27338).bind(__ClosureCtx_12199.Ctx(shootId, angDelta, baseAng, this, inf2, atk2), _);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf3.id, this, null);
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
        this.dodge.dynOnExecute = (this_) -> {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var dodgeData: Int = cast(this.dodge.data, Int);
        var propsDistance: Float = cast(inf3.props.distance, Float);
        mvWalk.hJump(dodgeData * propsDistance, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public function getTrackX(id: String): Float {
        if (this.life > 0 && !this.destroyed) {
            return this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir + ((this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(id) : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        }
        return (this.cx + this.xr) * 24.0;
    }

    public function getTrackY(id: String): Float {
        if (this.life > 0 && !this.destroyed) {
            return this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY + ((this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(id) : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public function shoot(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, baseAng: Float, ang: Float): Void {
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var c: Int = 6840522;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var b: en.bu.MagicBall = new en.bu.MagicBall(this, atk, ang, cast(inf.props.speed, Float), c);
        b.init();
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-2126512128)) {
            var19 = true;
        } else {
            var var33: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2126512128);
            if (get2 == null || var33 >= get2.frames || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2126512128, var33);
                        cd2.fastCheck.set(-2126512128, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            this._level.fx.sonicShootStart(this.get_shootX(), this.get_shootY(), baseAng, c);
        }
        this._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, c);
        b.maxDist = (cast 11) * 1.5 * 24.0;
        b.tail = en.BulletTail.Line(c, 1.0, null);
        var bSpr: HSprite = b.spr;
        bSpr.posChanged = true;
        bSpr.scaleX = 1.0;
        bSpr.posChanged = true;
        bSpr.scaleY = 1.0;
        b.ignoreWalls = true;
    }

    public override function onDie(): Void {
        super.onDie();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("deathGift");
        var var5: Null<Float> = inf.charge;
        if (var5 == null) {
            var5 = 3.0;
        }
        var g: en.Grenade = new en.Grenade(this, var5);
        g.init();
        var t: Float = 0.3;
        if (inf.sfxRelease != null) {
            this._level.lAudio.playEventAt(hxd.Res.load(inf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        g.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_arbiter_grenade.wav", hxd.res.Sound) : hxd.res.Sound);
        g.onFixedUpdate = () -> {
        var var8: Float;
        var var13: Bool;
        var var45: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var62: Bool;
        var ang: Float;
        var var70: en.Grenade;
        var var26: pr.Level;
        var fx2: Fx;
        var var71: en.Grenade;
        var cx2: Int;
        var cx3: Float;
        var var74: en.Grenade;
        var xr2: Float;
        var var76: Float;
        var var79: en.Grenade;
        var cy2: Int;
        var cy3: Float;
        var var82: en.Grenade;
        var yr2: Float;
        var var84: Float;
        var var87: en.Grenade;
        var hei2: Float;
        var get2: tool.Cooldown.CdInst = g.cd.fastCheck.get(369098752);
        if (get2 == null) {
            var8 = 0.0;
        } else {
            var8 = get2.frames;
        }
        var var33: Float = var8 / g.cd.baseFps;
        if (t >= var33) {
            var cd2: tool.Cooldown = g.cd;
            var var40: Float = 99999.0 * g.cd.baseFps;
            if (cd2.fastCheck.exists(-2124414976)) {
                var13 = true;
            } else {
                var45 = Math.ffloor(var40 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(-2124414976);
                if (get3 == null || var45 >= get3.frames || !false) {
                    if (var45 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var45;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2124414976, var45);
                            cd2.fastCheck.set(-2124414976, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var62 = !var13;
        } else {
            var62 = false;
        }
        if (var62) {
            var n: Null<Int> = inf.props.count;
            for (i in 0...cast(n, Int)) {
                ang = 6.28 * i / cast(n, Int);
                var70 = g;
                var26 = var70._level;
                fx2 = var70._level.fx;
                var71 = g;
                cx2 = var71.cx;
                cx3 = var71.cx;
                var74 = g;
                xr2 = var74.xr;
                var76 = cx3 + var74.xr;
                var79 = g;
                cy2 = var79.cy;
                cy3 = var79.cy;
                var82 = g;
                yr2 = var82.yr;
                var84 = cy3 + var82.yr;
                var87 = g;
                hei2 = var87.hei;
                fx2.linePreview(var76 * 24.0, var84 * 24.0 - var87.hei * 0.5, ang, 144.0, t, 15745551, null);
            }
        }
        return;
    };
        g.onTrigger = () -> {
        var var45: en.mob.Arbiter;
        var var46: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var power3: Dynamic;
        var a: tool.atk.AttackData;
        var ang: Float;
        var var52: en.Grenade;
        var var53: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var b: en.bu.MagicBall;
        var bSpr: HSprite;
        var c: Int = 6840522;
        this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, 60.0, c, null);
        var n: Null<Int> = inf.props.count;
        for (i in 0...cast(n, Int)) {
            var45 = this;
            var46 = inf;
            power3 = var46.power;
            a = tool.atk.AttackUtils.createFromMob(var45, var46.power, null);
            ang = 6.28 * i / cast(n, Int);
            var52 = g;
            var53 = inf;
            props2 = var53.props;
            b = new en.bu.MagicBall(var52, a, ang, cast(var53.props.speed, Float), c);
            b.init();
            b.canHit = (e) -> !e.cd.fastCheck.exists(-2122317824);
            b.onBulletHit = __anon_27343;
            b.maxDist = (cast 11) * 24.0;
            b.tail = en.BulletTail.Line(c, 1.0, null);
            bSpr = b.spr;
            bSpr.posChanged = true;
            bSpr.scaleX = 1.0;
            bSpr.posChanged = true;
            bSpr.scaleY = 1.0;
            b.ignoreWalls = true;
        }
        return;
    };
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Room;
        var var4: LevelMap;
        var var30: Room;
        var var32: LevelMap;
        var var38: Int;
        var var40: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var67: Int;
        var var72: Room;
        var var74: LevelMap;
        var var15: Room;
        var var80: LevelMap;
        var var84: Bool;
        var var16: Float;
        var var85: Float;
        var var92: Float;
        var var105: Float;
        var var123: Float;
        if (this._level == null) {
            var2 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2 != null) {
            if (e._level == null) {
                var30 = null;
            } else {
                if (e._level == null) {
                    var32 = null;
                } else {
                    var32 = e._level.map;
                }
                var30 = var32.getRoomAt(e.cx, e.cy);
            }
            if (var30 != null) {
                if (this._level == null) {
                    var38 = -1;
                } else {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var48 = var40.cellToRoom[cx2 + cy2 * var40.wid];
                    } else {
                        var48 = -1;
                    }
                    var38 = var48;
                }
                if (e._level == null) {
                    var53 = -1;
                } else {
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var38 != var53) {
                    if (this._level == null) {
                        var72 = null;
                    } else {
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var72 = var74.getRoomAt(this.cx, this.cy);
                    }
                    if (e._level == null) {
                        var15 = null;
                    } else {
                        if (e._level == null) {
                            var80 = null;
                        } else {
                            var80 = e._level.map;
                        }
                        var15 = var80.getRoomAt(e.cx, e.cy);
                    }
                    var84 = var72.isConnected(var15);
                } else {
                    var84 = true;
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        if (var84) {
            if (e == null) {
                var16 = 99999.0;
            } else {
                if (e == null) {
                    var85 = 99999.0;
                } else {
                    var92 = this.cx + this.xr - (e.cx + e.xr);
                    var105 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var85 = var92 * var92 + var105 * var105;
                }
                var16 = Math.sqrt(var85);
            }
        } else {
            return false;
        }
        if (this.affects[33].length > 0) {
            var var118: Float = this.cy - e.cy;
            var123 = ((var118 < 0.0 ? -var118 : var118) <= 3.0 ? 0.75 : 0.4);
        } else {
            var123 = 1.0;
        }
        return var16 <= (cast 15) * var123;
    }

    public override function postUpdate(): Void {
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-2134900736)) {
            var19 = true;
        } else {
            var var36: Float = Math.ffloor(var31 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2134900736);
            if (get2 == null || var36 >= get2.frames || !false) {
                if (var36 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var36;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2134900736, var36);
                        cd2.fastCheck.set(-2134900736, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var53: LevelMap;
        var cx2: Int;
        var var55: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var78: LevelMap;
        var var80: Int;
        var var81: Int;
        var var98: Float;
        var var99: Float;
        var var106: Float;
        var var119: Float;
        var oldSkill: OldSkill;
        var a: tool.skill.OldMobSkill;
        var pf2: Platform;
        var cx3: Int;
        var aTarget4: Entity;
        var var136: Int;
        var var152: Int;
        var var40: Bool;
        var aTarget5: Entity;
        var dodge2: OldSkill;
        var var160: Int;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var aTarget6: Entity;
        var var178: Float;
        var var180: Float;
        var var190: Float;
        var var204: Float;
        var aTarget2: Entity;
        var var213: Int;
        var var228: Float;
        var var232: Float;
        var var235: Int;
        var pf3: Platform;
        var var244: Float;
        var var49: Bool;
        var aTarget7: Entity;
        var dodge3: OldSkill;
        var var252: Int;
        var aTarget8: Entity;
        var var271: Int;
        var var286: Float;
        var var290: Float;
        var var293: Int;
        var pf4: Platform;
        var var302: Float;
        var move2: tool.AutoMove;
        var pf5: Platform;
        var aTarget9: Entity;
        var var318: Int;
        var var332: Int;
        var pf: Platform;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var53 = null;
                } else {
                    var53 = this._level.map;
                }
                cx2 = this.cx;
                var55 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var53.wid || var55 < 0 || var55 >= var53.hei || var53.collisions[cx2 + var55 * var53.wid] & 1 != 0) {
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
        if (!var19 || this.queuedOldSkill != null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var98 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var99 = 99999.0;
                } else {
                    var106 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var119 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var99 = var106 * var106 + var119 * var119;
                }
                var98 = Math.sqrt(var99);
            }
            if ((cast 11) >= var98) {
                oldSkill = super.getOldSkill("shoot0");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot0";
                }
                a = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                if (a.getTouchingAreaFor(this.aTarget) != null && !a.canUseOn(this.aTarget) && super.get_pf() != null) {
                    pf2 = super.get_pf();
                    cx3 = this.cx;
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var136 = this.dir;
                    } else {
                        var136 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (-var136 == -1) {
                        var152 = cx3 - pf2.left;
                    } else {
                        var152 = pf2.left + pf2.wid - 1 - cx3;
                    }
                    var40 = var152 > 2;
                } else {
                    var40 = false;
                }
                if (var40) {
                    aTarget5 = this.aTarget;
                    dodge2 = this.dodge;
                    if (aTarget5 == null) {
                        var160 = this.dir;
                    } else {
                        var160 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    dodge2.prepare(-var160);
                }
                this.move.stop();
                inf = super.getOldSkillInfos("dodge");
                aTarget6 = this.aTarget;
                if (aTarget6 == null) {
                    var178 = 99999.0;
                } else {
                    if (aTarget6 == null) {
                        var180 = 99999.0;
                    } else {
                        var190 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var204 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                        var180 = var190 * var190 + var204 * var204;
                    }
                    var178 = Math.sqrt(var180);
                }
                if ((cast 11) - cast(inf.props.distance, Float) >= var178) {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var213 = this.dir;
                    } else {
                        var213 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (super.get_pf() == null) {
                        var228 = 0.0;
                    } else {
                        var232 = this.cx + this.xr;
                        if (var213 == -1) {
                            var235 = super.get_pf().left;
                        } else {
                            pf3 = super.get_pf();
                            var235 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var244 = var232 - var235;
                        var228 = (var244 < 0.0 ? -var244 : var244);
                    }
                    var49 = var228 < cast(inf.props.distance, Float);
                } else {
                    var49 = false;
                }
                if (var49) {
                    aTarget7 = this.aTarget;
                    dodge3 = this.dodge;
                    if (aTarget7 == null) {
                        var252 = this.dir;
                    } else {
                        var252 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    dodge3.prepare(-var252);
                } else {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                aTarget8 = this.aTarget;
                if (aTarget8 == null) {
                    var271 = this.dir;
                } else {
                    var271 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var286 = 0.0;
                } else {
                    var290 = this.cx + this.xr;
                    if (var271 == -1) {
                        var293 = super.get_pf().left;
                    } else {
                        pf4 = super.get_pf();
                        var293 = pf4.left + pf4.wid - 1 + 1;
                    }
                    var302 = var290 - var293;
                    var286 = (var302 < 0.0 ? -var302 : var302);
                }
                if (var286 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                } else {
                    move2 = this.move;
                    pf5 = super.get_pf();
                    aTarget9 = this.aTarget;
                    if (aTarget9 == null) {
                        var318 = this.dir;
                    } else {
                        var318 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (var318 == -1) {
                        var332 = pf5.left;
                    } else {
                        var332 = pf5.left + pf5.wid - 1;
                    }
                    pf = super.get_pf();
                    move2.goto(var332, pf.walkY);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked()) {
            if (this.affects[23].length <= 0 && !super.hasSkillCharging() && (this.spr.groupName == "atkC" || this.spr.groupName == "atkUpC" || this.spr.groupName == "atkDownC")) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Arbiter.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Arbiter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var distAngMax2: Float = this.distAngMax;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), distAngMax2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, distAngMax2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var vShootDir2: Int = this.vShootDir;
        if (vShootDir2 >= 0 && vShootDir2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = vShootDir2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), vShootDir2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("distAngMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("vShootDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Arbiter.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.distAngMax = 0.2617916666666667;
        this.vShootDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distAngMax = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var12: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.vShootDir = var14;
    }

    public static function __anon_27328(r: Float): Void {
    }

    public static function __anon_27331(shootId: __ClosureCtx_12192, baseAng: Float): Void {
        (switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, _, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, _, _, __param): __param; }).shoot((switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, __param, _, _): __param; }), cast((switch (shootId) { case __ClosureCtx_12192.Ctx(_, __param, _, _, _): __param; })[0], Float), cast((switch (shootId) { case __ClosureCtx_12192.Ctx(_, __param, _, _, _): __param; })[0], Float));
        var var18: Array<Int> = (switch (shootId) { case __ClosureCtx_12192.Ctx(__param, _, _, _, _): __param; });
        var var39: Int = var18[0] + 1;
        var18[0] = var39;
        var propsCount: Int = cast((switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, _, _, __param): __param; }).getOldSkillInfos("shoot0").props.count, Int);
        if (var39 < propsCount) {
            var oldSkill: OldSkill = (switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, _, _, __param): __param; }).getOldSkill("shoot1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shoot1";
            }
            var var49: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (shootId) { case __ClosureCtx_12192.Ctx(_, _, _, _, __param): __param; }).queueAttack(var49, false, null);
        }
    }

    public static function __anon_27335(shootId: __ClosureCtx_12199, angDelta: Float): Void {
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).shoot((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, __param, _): __param; }), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float) - (switch (shootId) { case __ClosureCtx_12199.Ctx(_, __param, _, _, _, _): __param; })[0]);
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).shoot((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, __param, _): __param; }), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float) + (switch (shootId) { case __ClosureCtx_12199.Ctx(_, __param, _, _, _, _): __param; })[0]);
        var var21: Array<Int> = (switch (shootId) { case __ClosureCtx_12199.Ctx(__param, _, _, _, _, _): __param; });
        var var71: Int = var21[0] + 1;
        var21[0] = var71;
        var propsCount: Int = cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).getOldSkillInfos("shoot0").props.count, Int);
        if (var71 < propsCount) {
            var oldSkill: OldSkill = (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).getOldSkill("shoot2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shoot2";
            }
            var var81: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).queueAttack(var81, false, null);
        }
    }

    public static function __anon_27338(shootId: __ClosureCtx_12199, angDelta: Float): Void {
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).shoot((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, __param, _): __param; }), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float) - (switch (shootId) { case __ClosureCtx_12199.Ctx(_, __param, _, _, _, _): __param; })[0]);
        (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).shoot((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, _, __param, _): __param; }), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float), cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, __param, _, _, _): __param; })[0], Float) + (switch (shootId) { case __ClosureCtx_12199.Ctx(_, __param, _, _, _, _): __param; })[0]);
        var var21: Array<Int> = (switch (shootId) { case __ClosureCtx_12199.Ctx(__param, _, _, _, _, _): __param; });
        var var71: Int = var21[0] + 1;
        var21[0] = var71;
        var propsCount: Int = cast((switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).getOldSkillInfos("shoot0").props.count, Int);
        if (var71 < propsCount) {
            var oldSkill: OldSkill = (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).getOldSkill("shoot2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shoot2";
            }
            var var81: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (shootId) { case __ClosureCtx_12199.Ctx(_, _, _, __param, _, _): __param; }).queueAttack(var81, false, null);
        }
    }

    public static function __anon_27343(e: Entity, a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        var eCd: tool.Cooldown = e.cd;
        var var19: Float = Math.ffloor(0.4 * e.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(-2122317824);
        if (get2 == null || var19 >= get2.frames || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    eCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    eCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2122317824, var19);
                    eCd.fastCheck.set(-2122317824, cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
    }
}
