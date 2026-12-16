// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_14132;
import tool.Cooldown.__ClosureCtx_14137;
import tool.Cooldown.__ClosureCtx_14140;
import tool.Cooldown.__ClosureCtx_14142;
class SpikedSatyr extends en.Mob {
    public static var __eclids: Array<Int> = [8361, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.SpikedSatyr);

    public var spin: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "SpikedSatyr", dmgTier, lifeTier);
        this.hei = 52.800000000000004;
        this.radius = 18.240000000000002;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SpikedSatyr {
        var e: en.mob.SpikedSatyr = new en.mob.SpikedSatyr(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/satyrSpike.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/satyrSpike_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("roll", 12, null, () -> this.cd.fastCheck.exists(595591168));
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        this.spr.get_anim().registerStateAnim("walk", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("defend", 2, null, () -> this.cd.fastCheck.exists(2113929216) && this.delayedVolte == null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var var114_src = ["land"];
        var var29: Array<String> = ["idle"];
        for (var114 in var114_src) {
            for (var117 in var29) {
                this.spr.get_anim().registerTransition(var114, var117, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "chill", "idleChill", null, null, null);
        this.spr.get_anim().registerTransition("defend", "idle", "defendIdle", null, null, null);
        var var148: Null<Int> = 0;
        var var150: Null<Float> = 0.5;
        var var152: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object<Dynamic> = null;
        if (var152 == null) {
            var152 = 0.0;
        }
        if (var150 == null) {
            var150 = 0.0;
        }
        if (var148 == null) {
            var148 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSpin", var148, null);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var150, Float);
        pivot2.centerFactorY = cast(var152, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.spin = hSprite;
        this._level.scroller.addChildAt(this.spin, Const.DP_ROOM_MAIN_FX);
        var spin2: HSprite = this.spin;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowOuterColor2: Int = cast(this._infos.glowOuterColor, Int);
        var color2: h3d.Vector = spin2.color;
        var var174: Null<Float> = 1.0;
        if (var174 == null) {
            var174 = 1.0;
        }
        var var181: Int = Std.int(cast(var174, Float) * 255.0) << 24 | glowOuterColor2;
        color2.x = (var181 >> 16 & 255) / 255.0;
        color2.y = (var181 >> 8 & 255) / 255.0;
        color2.z = (var181 & 255) / 255.0;
        color2.w = (var181 >>> 24) / 255.0;
        var var207: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var207;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public function turnBackAt(e: Entity): Void {
        var var23: Int;
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                return;
            }
        }
        if (e == null) {
            var23 = this.dir;
        } else {
            var23 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var35: Int = (var23 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var35) {
            this.onDirChange(var35);
        }
        this.dir = var35;
        this._level.fx.wakeUp(this);
        super.getOldSkill("turnBack").prepare(null);
        var oldSkill: OldSkill = super.getOldSkill("turnBack");
        var var43: Float = super.getOldSkillInfos("turnBack").charge - 0.5;
        if (oldSkill.chargeF > 0.0) {
            var var48: Float = oldSkill.chargeF - oldSkill.secToFrames(var43);
            oldSkill.chargeF = (var48 > 1.0 ? var48 : 1.0);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getEliteSkillInfos("aggressiveTeleport");
        var sfxRelease: hxd.res.Sound = hxd.Res.load(inf.sfxRelease).toSound();
        this.aggrTeleport.dynOnExecute = function(__lam0: Float): Void { __anon_28766(__ClosureCtx_14132.Ctx(inf, sfxRelease, this), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("roll");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(cast(inf1.props.distance, Float), 6.0, cast 4, null, null);
        atk.canUse = function(): Bool {
        var var6: Float;
        var var21: Float;
        var var23: Int;
        var pf: Platform;
        var var30: Float;
        var var14: Bool;
        if (!this.cd.fastCheck.exists(2113929216) && this.get_pf() != null) {
            var arg0Dir: Int = this.dir;
            if (this.get_pf() == null) {
                var6 = 0.0;
            } else {
                var21 = this.cx + this.xr;
                if (arg0Dir == -1) {
                    var23 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var23 = pf.left + pf.wid - 1 + 1;
                }
                var30 = var21 - var23;
                var6 = (var30 < 0.0 ? -var30 : var30);
            }
            var14 = var6 >= 4.0;
        } else {
            var14 = false;
        }
        return var14 && this.get_mvWalk().curJump == null;
    };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void { __anon_28770(__ClosureCtx_14137.Ctx(this, inf1, atk)); };
        inf1 = super.getOldSkillInfos("turnBack");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.useSoundsFromMob(inf1);
        s.dynOnExecute = function(__lam0: Float): Void { __anon_28772(__ClosureCtx_14140.Ctx(this, inf1, s), __lam0); };
        s.dynOnCharging = function(__lam0: Float): Void { __anon_28773(__ClosureCtx_14142.Ctx(this, s), __lam0); };
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.dynOnChargeStart = function(): Void { __anon_28774(__ClosureCtx_14142.Ctx(this, s)); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpBack");
        s = super.createOldSkill(inf2.id, null);
        s.useSoundsFromMob(inf2);
        s.dynOnExecute = (this_) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(-this.dir * cast(inf2.props.distance, Float), 0.6, 1.4, false);
        s.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s.setTimers(inf2.charge, inf2.coolDown, null);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpOver");
        var s1: OldSkill = super.createOldSkill(inf3.id, null);
        s1.useSoundsFromMob(inf3);
        s1.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(this.dir * cast(inf3.props.distance, Float), 2.4, 1.6, false);
        this.disableRepellingForS(1.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = Math.ffloor(1.7 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2113929216);
        if (get2 == null || !(var44 < get2.frames) || !false) {
            if (var44 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var44;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2113929216, var44);
                    cd2.fastCheck.set(2113929216, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.lockAiS(1.7);
        s1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s1.setTimers(inf3.charge, inf3.coolDown, null);
    }

    public override function dispose(): Void {
        super.dispose();
        var spin2: HSprite = this.spin;
        if (spin2 != null && spin2.parent != null) {
            spin2.parent.removeChild(spin2);
        }
        this.spin = null;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.fastCheck.exists(2113929216)) {
            return this.cd.fastCheck.exists(595591168);
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "rolling") {
            this.stopRoll(true, null);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(595591168)) {
            this.stopRoll(true, -this.dir);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_satyr_roll_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
        }
    }

    public function stopRoll(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        if (!this.cd.fastCheck.exists(595591168)) {
            return;
        }
        if (turnBack) {
            var self = this;
            var var25: Int = (self.dir * -1 >= 0 ? 1 : -1);
            if (self.onDirChange != null && self.dir != var25) {
                self.onDirChange(var25);
            }
            self.dir = var25;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(595591168);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.setAffectS(8, (bumpDir != 0 ? 0.6 : 0.4));
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.8, 0.4, 0.5);
            super.bump(cast(bumpDir, Int) * 0.3, -0.25, null);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var73: Int;
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var154: Int;
        var var38: Bool;
        super.applyAttackResult(a);
        if (!a.hasAnyTag([13, 18, 7, 12, 30]) && (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource: Entity = a.source;
            var dir2: Int = this.dir;
            if (aSource == null) {
                var73 = this.dir;
            } else {
                var73 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var12 = dir2 != var73;
        } else {
            var12 = false;
        }
        if (var12 && !this.cd.fastCheck.exists(595591168)) {
            if (this._level.game.hero != null && this._level.game.hero.inventory.hasItem("P_Backpack_Melee") && this._level.game.hero.inventory.hasWeaponInBackpack() && a.sourceWeapon != null && a.sourceWeapon.item == this._level.game.hero.inventory.getBackpackWeapon()) {
                return;
            }
            a.removeTag(1);
            var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("spikes").power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
            ar.addTag(9);
            tool.atk.AttackUtils.hit(ar, a.source);
            if (ar.isSuccess()) {
                a.source.bump(-this.dir * 0.06, 0.0, null);
            }
            super.lockAiS(1.0);
            if (this.delayedVolte != null) {
                super.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.move.stop();
            var cd2: tool.Cooldown = this.cd;
            var var127: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2113929216);
            if (get2 == null || !(var127 < get2.frames) || !false) {
                if (var127 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var127;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2113929216, var127);
                        cd2.fastCheck.set(2113929216, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (a.source != null && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource2: Entity = a.source;
            var dir3: Int = this.dir;
            if (aSource2 == null) {
                var154 = this.dir;
            } else {
                var154 = ((aSource2.cx + aSource2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var38 = dir3 == var154;
        } else {
            var38 = false;
        }
        if (var38 && super.get_mvWalk().curJump == null && !super.moveBlocked() && !super.isUnconscious() && !this.cd.fastCheck.exists(595591168) && super.getOldSkill("turnBack").isReady()) {
            super.interruptSkills();
            super.unlockAi();
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2113929216);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            super.getOldSkill("turnBack").prepare(null);
        }
    }

    public override function behaviourAi(): Void {
        var var7: LevelMap;
        var var46: LevelMap;
        var cx2: Int;
        var var49: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var73: LevelMap;
        var var75: Int;
        var var76: Int;
        var aTarget3: Entity;
        var var95: Float;
        var var96: Float;
        var var103: Float;
        var var116: Float;
        var aTarget4: Entity;
        var var130: Float;
        var var132: Float;
        var var142: Float;
        var var156: Float;
        var var37: Bool;
        var aTarget5: Entity;
        var dir2: Int;
        var var164: Int;
        var var38: Bool;
        var aTarget6: Entity;
        var var178: Int;
        var var193: Float;
        var var197: Float;
        var var201: Int;
        var pf: Platform;
        var var210: Float;
        var aTarget2: Entity;
        var var214: Int;
        var var229: Float;
        var var233: Float;
        var var236: Int;
        var pf2: Platform;
        var var245: Float;
        var var39: Bool;
        var aTarget7: Entity;
        var var251: Int;
        var var266: Float;
        var var270: Float;
        var var274: Int;
        var pf3: Platform;
        var var283: Float;
        var var301: Float;
        var aTarget8: Entity;
        var var307: Int;
        var var322: Float;
        var var326: Float;
        var var329: Int;
        var pf4: Platform;
        var var338: Float;
        var move2: tool.AutoMove;
        var pf5: Platform;
        var aTarget9: Entity;
        var var354: Int;
        var var368: Int;
        var pf6: Platform;
        if (this.cd.fastCheck.exists(2113929216)) {
            return;
        }
        if (this._level != null) {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            if (var7 != null) {
                if (this._level == null) {
                    var46 = null;
                } else {
                    var46 = this._level.map;
                }
                cx2 = this.cx;
                var49 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var46.wid || var49 < 0 || var49 >= var46.hei || var46.collisions[cx2 + var49 * var46.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var11 = null;
                    } else {
                        var11 = this._level.map;
                    }
                    groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var73 = null;
                            } else {
                                var73 = this._level.map;
                            }
                            var75 = this.cx;
                            var76 = this.cy;
                            var21 = var75 >= 0 && var75 < var73.wid && var76 >= 0 && var76 < var73.hei && var73.collisions[var75 + var76 * var73.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var73 = null;
                        } else {
                            var73 = this._level.map;
                        }
                        var75 = this.cx;
                        var76 = this.cy;
                        var21 = var75 >= 0 && var75 < var73.wid && var76 >= 0 && var76 < var73.hei && var73.collisions[var75 + var76 * var73.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (!var21 || super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.aTarget.get_pf() == super.get_pf()) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var95 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var96 = 99999.0;
                    } else {
                        var103 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var96 = var103 * var103 + var116 * var116;
                    }
                    var95 = Math.sqrt(var96);
                }
                if (var95 <= 6.0) {
                    super.lookAtDelayed(this.aTarget);
                    this.move.stop();
                    if (!this.cd.fastCheck.exists(2113929216) && !super.hasSkillCharging()) {
                        aTarget4 = this.aTarget;
                        if (aTarget4 == null) {
                            var130 = 99999.0;
                        } else {
                            if (aTarget4 == null) {
                                var132 = 99999.0;
                            } else {
                                var142 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                                var156 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                                var132 = var142 * var142 + var156 * var156;
                            }
                            var130 = Math.sqrt(var132);
                        }
                        var37 = var130 <= 5.0;
                    } else {
                        var37 = false;
                    }
                    if (var37) {
                        aTarget5 = this.aTarget;
                        dir2 = this.dir;
                        if (aTarget5 == null) {
                            var164 = this.dir;
                        } else {
                            var164 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var38 = dir2 == var164;
                    } else {
                        var38 = false;
                    }
                    if (var38) {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var178 = this.dir;
                        } else {
                            var178 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var193 = 0.0;
                        } else {
                            var197 = this.cx + this.xr;
                            if (-var178 == -1) {
                                var201 = super.get_pf().left;
                            } else {
                                pf = super.get_pf();
                                var201 = pf.left + pf.wid - 1 + 1;
                            }
                            var210 = var197 - var201;
                            var193 = (var210 < 0.0 ? -var210 : var210);
                        }
                        if (var193 <= 2.0) {
                            aTarget2 = this.aTarget;
                            if (aTarget2 == null) {
                                var214 = this.dir;
                            } else {
                                var214 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var229 = 0.0;
                            } else {
                                var233 = this.cx + this.xr;
                                if (var214 == -1) {
                                    var236 = super.get_pf().left;
                                } else {
                                    pf2 = super.get_pf();
                                    var236 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var245 = var233 - var236;
                                var229 = (var245 < 0.0 ? -var245 : var245);
                            }
                            var39 = var229 >= 6.0;
                        } else {
                            var39 = false;
                        }
                        if (var39) {
                            super.getOldSkill("jumpOver").prepare(null);
                        } else {
                            aTarget7 = this.aTarget;
                            if (aTarget7 == null) {
                                var251 = this.dir;
                            } else {
                                var251 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var266 = 0.0;
                            } else {
                                var270 = this.cx + this.xr;
                                if (-var251 == -1) {
                                    var274 = super.get_pf().left;
                                } else {
                                    pf3 = super.get_pf();
                                    var274 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var283 = var270 - var274;
                                var266 = (var283 < 0.0 ? -var283 : var283);
                            }
                            if (var266 > 2.0) {
                                super.getOldSkill("jumpBack").prepare(null);
                            }
                        }
                    }
                } else {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                }
            } else {
                var301 = this.cx - this.aTarget.cx;
                if ((var301 < 0.0 ? -var301 : var301) <= 4.0) {
                    this.move.stop();
                } else {
                    aTarget8 = this.aTarget;
                    if (aTarget8 == null) {
                        var307 = this.dir;
                    } else {
                        var307 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (super.get_pf() == null) {
                        var322 = 0.0;
                    } else {
                        var326 = this.cx + this.xr;
                        if (var307 == -1) {
                            var329 = super.get_pf().left;
                        } else {
                            pf4 = super.get_pf();
                            var329 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var338 = var326 - var329;
                        var322 = (var338 < 0.0 ? -var338 : var338);
                    }
                    if (var322 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        move2 = this.move;
                        pf5 = super.get_pf();
                        aTarget9 = this.aTarget;
                        if (aTarget9 == null) {
                            var354 = this.dir;
                        } else {
                            var354 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (var354 == -1) {
                            var368 = pf5.left;
                        } else {
                            var368 = pf5.left + pf5.wid - 1;
                        }
                        pf6 = super.get_pf();
                        move2.goto(var368, pf6.walkY);
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var6: AnimManager;
        var var41: Bool;
        var var73: Float;
        var var83: Float;
        super.postUpdate();
        if (this.spr != null && this.nrmShader != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "idleChill") {
                    var6 = this.spr.get_anim();
                    var41 = !var6.destroyed && var6.stack.length > 0 && var6.stack[0].group == "chill";
                } else {
                    var41 = true;
                }
            } else {
                var6 = this.spr.get_anim();
                var41 = !var6.destroyed && var6.stack.length > 0 && var6.stack[0].group == "chill";
            }
        } else {
            var41 = false;
        }
        if (var41) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX *= -1.0;
            var nrmShaderScale__: h3d.Vector = this.nrmShader.scale__;
            nrmShaderScale__.x = (this.dir < 0 ? 1.0 : -1.0);
            nrmShaderScale__.y = 1.0;
            nrmShaderScale__.z = 1.0;
            nrmShaderScale__.w = 1.0;
        }
        this.spin.set_visible(this.cd.fastCheck.exists(595591168));
        if (this.spin.visible) {
            var spin2: HSprite = this.spin;
            spin2.posChanged = true;
            spin2.scaleX = 1.85;
            spin2.posChanged = true;
            spin2.scaleY = 1.85;
            var spin3: HSprite = this.spin;
            spin3.posChanged = true;
            spin3.scaleX *= -this.dir;
            var spin4: HSprite = this.spin;
            spin4.posChanged = true;
            if (this.spr != null) {
                var73 = this.spr.x;
            } else {
                var73 = (this.cx + this.xr) * 24.0;
            }
            spin4.x = var73;
            var spin5: HSprite = this.spin;
            spin5.posChanged = true;
            if (this.spr != null) {
                var83 = this.spr.y;
            } else {
                var83 = (this.cy + this.yr) * 24.0;
            }
            spin5.y = var83 - this.hei * 0.5;
            var var94: Float = this.dx + this.bdx;
            var var98: Float = (var94 < 0.0 ? -var94 : var94) * 2.0;
            this.spin.alpha = (var98 < 0.0 ? 0.0 : (var98 > 1.0 ? 1.0 : var98));
            var spin6: HSprite = this.spin;
            var var105: Float = this.dx + this.bdx;
            var var113: Float = (var105 < 0.0 ? -var105 : var105) * 0.8 * this.dir * super.get_tmod();
            spin6.posChanged = true;
            spin6.rotation += var113;
        }
    }

    public override function fixedUpdate(): Void {
        var var8: LevelMap;
        var var69: LevelMap;
        var cx2: Int;
        var var72: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var96: LevelMap;
        var var98: Int;
        var var99: Int;
        var dir2: Int;
        var var126: Float;
        var var130: Float;
        var var133: Int;
        var pf: Platform;
        var var141: Float;
        var var29: Bool;
        var pf2: Platform;
        var lMap2: LevelMap;
        var var150: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var172: Int;
        var var175: Int;
        var var192: Bool;
        var lMap4: LevelMap;
        var var200: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var226: Int;
        var var229: Int;
        var d: Float;
        var cd2: tool.Cooldown;
        var var256: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var283: tool.Team;
        var e1: Entity;
        var var289: Float;
        var var295: Float;
        var var305: Float;
        var var311: Float;
        var var319: Float;
        var var330: Bool;
        var a: tool.atk.AttackData;
        var var351: Int;
        var var370: Int;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(595591168) && (super.moveBlocked() || super.isUnconscious())) {
            this.stopRoll(false, null);
        }
        if (this.cd.fastCheck.exists(595591168)) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var69 = null;
                    } else {
                        var69 = this._level.map;
                    }
                    cx2 = this.cx;
                    var72 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var69.wid || var72 < 0 || var72 >= var69.hei || var69.collisions[cx2 + var72 * var69.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var96 = null;
                                } else {
                                    var96 = this._level.map;
                                }
                                var98 = this.cx;
                                var99 = this.cy;
                                var22 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var96 = null;
                            } else {
                                var96 = this._level.map;
                            }
                            var98 = this.cx;
                            var99 = this.cy;
                            var22 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
            if (var22 || this.cd.fastCheck.exists(39845888)) {
                this.dx += this.dir * 0.3;
            }
            if (super.get_pf() != null) {
                dir2 = this.dir;
                if (super.get_pf() == null) {
                    var126 = 0.0;
                } else {
                    var130 = this.cx + this.xr;
                    if (dir2 == -1) {
                        var133 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var133 = pf.left + pf.wid - 1 + 1;
                    }
                    var141 = var130 - var133;
                    var126 = (var141 < 0.0 ? -var141 : var141);
                }
                var29 = var126 <= 1.5;
            } else {
                var29 = false;
            }
            if (var29) {
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    lMap2 = pf2.lMap;
                    var150 = pf2.left - 1;
                    walkY2 = pf2.walkY;
                    if (!(var150 < 0 || var150 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var150 + walkY2 * lMap2.wid] & 1 != 0)) {
                        lMap3 = pf2.lMap;
                        var172 = pf2.left - 1;
                        var175 = pf2.walkY + 1;
                        var192 = !(var172 < 0 || var172 >= lMap3.wid || var175 < 0 || var175 >= lMap3.hei || lMap3.collisions[var172 + var175 * lMap3.wid] & 1 != 0);
                    } else {
                        var192 = false;
                    }
                } else {
                    lMap4 = pf2.lMap;
                    var200 = pf2.left + pf2.wid - 1 + 1;
                    walkY3 = pf2.walkY;
                    if (!(var200 < 0 || var200 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var200 + walkY3 * lMap4.wid] & 1 != 0)) {
                        lMap5 = pf2.lMap;
                        var226 = pf2.left + pf2.wid - 1 + 1;
                        var229 = pf2.walkY + 1;
                        var192 = !(var226 < 0 || var226 >= lMap5.wid || var229 < 0 || var229 >= lMap5.hei || lMap5.collisions[var226 + var229 * lMap5.wid] & 1 != 0);
                    } else {
                        var192 = false;
                    }
                }
            } else {
                var192 = false;
            }
            if (var192) {
                d = 0.8;
                this.stopRoll(true, null);
                super.lockAiS(d);
                cd2 = this.cd;
                var256 = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(555745280);
                if (get2 == null || !(var256 < get2.frames) || !false) {
                    if (var256 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var256;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(555745280, var256);
                            cd2.fastCheck.set(555745280, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(595591168)) {
            if (this.affects[23].length <= 0) {
                if (this._team == null) {
                    e = null;
                } else {
                    var283 = this._team;
                    e = var283.opponentsIterator.reset(var283);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (e1.canBeHitBy(this)) {
                        if (e1 == null) {
                            var289 = 99999.0;
                        } else {
                            var295 = (this.cx + this.xr) * 24.0;
                            var305 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                            var311 = (e1.cx + e1.xr) * 24.0;
                            var319 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var289 = Math.sqrt((var295 - var311) * (var295 - var311) + (var305 - var319) * (var305 - var319));
                        }
                        var330 = var289 <= this.radius + e1.radius;
                    } else {
                        var330 = false;
                    }
                    if (var330 && !this.cd.fastCheck.exists(421527552 | (e1.__uid & 2097151))) {
                        a = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("roll").power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            if (e1 == null) {
                                var351 = this.dir;
                            } else {
                                var351 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            e1.bump(var351 * 0.3, 0.0, null);
                        }
                        if (a.hitResult != HitResult.Miss && !Std.is(e1, en.PerfectDodgeCollision)) {
                            if (e1 == null) {
                                var370 = this.dir;
                            } else {
                                var370 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            this.stopRoll(true, -var370);
                            var audioTmp2 = this._level.lAudio;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playEventOn((cast loaderTmp2.loadCache("sfx/enm/enm_satyr_roll_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
                            break;
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.SpikedSatyr.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.SpikedSatyr.__clid;
    }

    public static function __anon_28766(inf: __ClosureCtx_14132, sfxRelease: Float): Void {
        var gameHero2: en.Hero;
        var var58: Float;
        var var66: Int;
        var gameHero: en.Hero;
        var var85: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var36: LevelMap;
        ui.Console.ME.flags.exists("aggTel");
        (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).btTarget.cx, (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).btTarget.cy, null, null);
        var game2: pr.Game = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.game;
        if (game2.hero != null) {
            var heroLife: Int = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.game.hero.life;
            if (heroLife > 0) {
                gameHero2 = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.game.hero;
                var58 = (gameHero2.cx + gameHero2.xr) * 24.0;
                if (((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).btTarget.cx + 0.5) * 24.0 < var58) {
                    var66 = 1;
                } else {
                    gameHero = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.game.hero;
                    if ((gameHero.cx + gameHero.xr) * 24.0 < ((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).btTarget.cx + 0.5) * 24.0) {
                        var66 = -1;
                    } else {
                        var66 = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).dir;
                    }
                }
                var85 = (var66 >= 0 ? 1 : -1);
                if ((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).dir != var85) {
                    (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).onDirChange(var85);
                }
                (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).dir = var85;
            }
        }
        (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.lAudio.playEventAt((switch (inf) { case __ClosureCtx_14132.Ctx(_, __param, _): __param; }), ((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).hei * 0.5, null, null, null);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cd;
        var cd3: tool.Cooldown = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cd;
        var var129: Float = Math.ffloor((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).getAiLockS() * 0.8 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(65011712);
        if (get2 == null || !(var129 < get2.frames) || !false) {
            if (var129 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var129;
                } else {
                    cdInst = new tool.Cooldown.CdInst(65011712, var129);
                    cd2.fastCheck.set(65011712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if ((switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level == null) {
            var36 = null;
        } else {
            var36 = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; })._level.map;
        }
        var pf: Platform = var36.platformGrid[(switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).cy * var36.wid];
        if (pf != null && pf.wid <= 7) {
            var aggrTeleport2: OldSkill = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).aggrTeleport;
            var secToFrames2: Float = aggrTeleport2.secToFrames((switch (inf) { case __ClosureCtx_14132.Ctx(__param, _, _): __param; }).coolDown * 0.5 * (0.9 + Math.random() * 0.20000000000000007));
            aggrTeleport2.coolDownF = secToFrames2;
            aggrTeleport2.onSetCooldown(secToFrames2);
        } else {
            var aggrTeleport3: OldSkill = (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).aggrTeleport;
            var secToFrames3: Float = aggrTeleport3.secToFrames((switch (inf) { case __ClosureCtx_14132.Ctx(__param, _, _): __param; }).coolDown * (0.8 + Math.random() * 0.3999999999999999));
            aggrTeleport3.coolDownF = secToFrames3;
            aggrTeleport3.onSetCooldown(secToFrames3);
        }
        (switch (inf) { case __ClosureCtx_14132.Ctx(_, _, __param): __param; }).interruptRunningEliteSkills();
    }

    public static function __anon_28770(arg0: __ClosureCtx_14137): Void {
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_14137.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).bump((switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).dir * 0.2, -0.1, null);
        (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).cd;
        var var48: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14137.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(595591168);
        if (get2 == null || !(var48 < get2.frames) || !false) {
            if (var48 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var48;
                } else {
                    cdInst = new tool.Cooldown.CdInst(595591168, var48);
                    cd2.fastCheck.set(595591168, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; })._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_satyr_roll_loop.wav", hxd.res.Sound) : hxd.res.Sound), (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }), 0.5, null, null).holdWhile(function(): Bool {
        if (!(switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_14137.Ctx(__param, _, _): __param; }).cd.fastCheck.exists(595591168);
        }
        return false;
    }, true, 0.0, null);
    }

    public static function __anon_28772(arg0: __ClosureCtx_14140, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!(switch (arg0) { case __ClosureCtx_14140.Ctx(__param, _, _): __param; }).moveBlocked()) {
            var var31: en.mob.SpikedSatyr = (switch (arg0) { case __ClosureCtx_14140.Ctx(__param, _, _): __param; });
            var var34: Int = (var31.dir * -1 >= 0 ? 1 : -1);
            if (var31.onDirChange != null && var31.dir != var34) {
                var31.onDirChange(var34);
            }
            var31.dir = var34;
            (switch (arg0) { case __ClosureCtx_14140.Ctx(__param, _, _): __param; }).spr.get_anim().play("chillDefend", null, null);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14140.Ctx(__param, _, _): __param; }).cd;
            var var45: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14140.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14140.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2113929216);
            if (get2 == null || !(var45 < get2.frames) || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2113929216, var45);
                        cd2.fastCheck.set(2113929216, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            (switch (arg0) { case __ClosureCtx_14140.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        }
    }

    public static function __anon_28773(arg0: __ClosureCtx_14142, s: Float): Void {
        var var26: Float;
        var var14: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var50: Bool;
        if ((switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }).moveBlocked()) {
            (switch (arg0) { case __ClosureCtx_14142.Ctx(_, __param): __param; }).interrupt();
            return;
        }
        var chargeF2: Float = (switch (arg0) { case __ClosureCtx_14142.Ctx(_, __param): __param; }).chargeF;
        if (chargeF2 > 0.0) {
            var26 = (switch (arg0) { case __ClosureCtx_14142.Ctx(_, __param): __param; }).framesToSec((switch (arg0) { case __ClosureCtx_14142.Ctx(_, __param): __param; }).chargeF);
        } else {
            var26 = 0.0;
        }
        if (var26 <= 0.32) {
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }).cd;
            var cdBaseFps: Float = (switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }).cd.baseFps;
            if (cd2.fastCheck.exists(2116026368)) {
                var14 = true;
            } else {
                var34 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2116026368);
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
                            cdInst = new tool.Cooldown.CdInst(2116026368, var34);
                            cd2.fastCheck.set(2116026368, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var50 = !var14;
        } else {
            var50 = false;
        }
        if (var50) {
            (switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; })._level.fx.attackAnnounce((switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }));
        }
    }

    public static function __anon_28774(arg0: __ClosureCtx_14142): Void {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2116026368);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        (switch (arg0) { case __ClosureCtx_14142.Ctx(__param, _): __param; }).spr.get_anim().play("chill", null, null).loop(null);
        (switch (arg0) { case __ClosureCtx_14142.Ctx(_, __param): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }
}
