// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12944;
import tool.Cooldown.__ClosureCtx_12948;
class Enforcer extends en.Mob {
    public static var __eclids: Array<Int> = [25112, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Enforcer);

    public var shielded: Bool;
    public var shieldHealth: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shielded = true;
        super(lvl, x, y, "Enforcer", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        var maxLife2: Int = this.maxLife;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.shieldHealth = maxLife2 * cast(this._infos.props.prct, Float);
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Enforcer {
        var e: en.mob.Enforcer = new en.mob.Enforcer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Enforcer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stunSHIELD", 110, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fallSHIELD", 104, null, function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("landSHIELD", 103, null, function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var18 && this.cd.fastCheck.exists(65011712)) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkSHIELD", 101, null, function(): Bool {
        if (this.isWalking()) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idleSHIELD", 100, null, () -> this.shielded);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !var71;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            var anim: AnimManager = this.spr.get_anim();
            var var125_src = ["landSHIELD"];
            var var28: Array<String> = ["idleSHIELD", "walkSHIELD"];
            for (var125 in var125_src) {
                for (var128 in var28) {
                    anim.registerTransition(var125, var128, "riseSHIELD", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("stunSHIELD", "idleSHIELD", "stunIdleSHIELD", null, null, null);
        {
            var anim2: AnimManager = this.spr.get_anim();
            var var162_src = ["land"];
            var var158: Array<String> = ["idle", "walk"];
            for (var162 in var162_src) {
                for (var168 in var158) {
                    anim2.registerTransition(var162, var168, "rise", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        {
            var anim3: AnimManager = this.spr.get_anim();
            var var204_src = ["idleSHIELD", "walkSHIELD"];
            var var200: Array<String> = ["loadAtkASHIELD"];
            for (var204 in var204_src) {
                for (var210 in var200) {
                    anim3.registerTransition(var204, var210, "idleLoadAtkASHIELD", 1.0, false, null);
                }
            }
        }
        {
            var anim4: AnimManager = this.spr.get_anim();
            var var238_src = ["idleSHIELD", "walkSHIELD"];
            var var234: Array<String> = ["loadAtkB"];
            for (var238 in var238_src) {
                for (var244 in var234) {
                    anim4.registerTransition(var238, var244, "idleLoadAtkB", 1.0, false, null);
                }
            }
        }
        {
            var anim5: AnimManager = this.spr.get_anim();
            var var277_src = ["idle", "run"];
            var var268: Array<String> = ["loadAtkC1"];
            var var271: Null<Float> = cast 2;
            if (var271 == null) {
                var271 = 1.0;
            }
            for (var277 in var277_src) {
                for (var283 in var268) {
                    anim5.registerTransition(var277, var283, "idleLoadAtkC1", var271, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("atkC1", "loadAtkC2", "atkC1LoadAtkC2", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("shieldedSlash", "fxEnforcerAtkA/fxEnforcerAtkA");
        fxs.set("shieldlessSlash1", "fxEnforcerAtkC1/fxEnforcerAtkC1");
        fxs.set("shieldlessSlash2", "fxEnforcerAtkC2/fxEnforcerAtkC2");
        var initAtk: ((String, Bool, Bool, String) -> ((Entity) -> Void)) = (this_, skillName, bump, needShield) -> {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos(this_);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded == bump;
        atk.dynOnChargeStart = () -> {
        var var5: Int;
        var var36: Float;
        if (!bump && this.aTarget != null && !this.moveBlocked()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var5 = this.dir;
            } else {
                var rpPosX = (this.cx + this.xr) * 24.0;
                var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < rpPosX ? -1 : 1);
            }
            var var44: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var44) {
                this.onDirChange(var44);
            }
            this.dir = var44;
        }
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0, (this.cy + this.yr) * 24.0);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnimTop(fxs.get(this_), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.2, atk.getCastSpeed(), null);
        if (!this.shielded) {
            var rtRgbMix48: Float = 1.0;
            var var51: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var57: Float = var51 + ((((14756869 : UInt) >>> 16) : UInt) - var51) * rtRgbMix48;
            p.r = Std.int((var57 > 0.0 ? var57 + 0.5 : (var57 < 0.0 ? var57 - 0.5 : 0.0))) / 255.0;
            var var71: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var79: Float = var71 + ((((14756869 : UInt) >>> 8 & 255) : UInt) - var71) * rtRgbMix48;
            p.g = Std.int((var79 > 0.0 ? var79 + 0.5 : (var79 < 0.0 ? var79 - 0.5 : 0.0))) / 255.0;
            var var91: Float = (((16777215 : UInt) & 255) : UInt);
            var var97: Float = var91 + ((((14756869 : UInt) & 255) : UInt) - var91) * rtRgbMix48;
            p.b = Std.int((var97 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0))) / 255.0;
        }
        if (needShield != null) {
            var oldSkill: OldSkill = this.getOldSkill(needShield);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + needShield;
            }
            var var114: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var114, false, null);
        }
        return;
        };
        var var22: ((Entity) -> Void) = function(this_: Entity): Void {
                    var var14: Bool;
            var var97: Bool;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
                var tr0_var9: level.LevelMap;
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = this_.cx;
                var tr0_eCy: Int = this_.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var97 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    var tr0_var129: level.LevelMap;
                    if (tr0_rtOwner0._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            var tr0_var16: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = tr0_rtOwner0._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        var tr0_var215: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        var tr0_var231: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var35: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            var tr0_var322: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        var97 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                var tr0_var364: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var397: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    var tr0_var451: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                var tr0_var480: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var516: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    var tr0_var573: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        var97 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var97 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        var97 = tr0_var626;
                    }
                }
            }
            if (!var97) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (a.isSuccess() && skillName) {
                this_.bump(this.dir * cast(inf.props.bump, Float), 0.2, null);
            }
        };
        atk.dynOnTouchEntity = var22;
        return var22;
    };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shieldBash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
                var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                atk.playReleaseSfx(null, null);
                this.delayer.addS(null, function() {
                var anim: AnimManager = this.spr.get_anim();
                var var5: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
                if (var5 == inf.execAnim) {
                    this.spr.get_anim().play("atkBIdle", null, null);
                }
            }, inf.lockAiAfter);
        };
        atk.dynOnChargeComplete = () -> {
        var var32: Bool;
        var var30: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var122: en.mob.Enforcer;
        var e1Cx2: Int;
        var var125: Int;
        var e1Cy2: Int;
        var sightCheckCase2: Bool;
        var var128: en.mob.Enforcer;
        var e1Cx3: Int;
        var var131: Int;
        var e1Cy3: Int;
        var var136: Bool;
        var var138: en.mob.Enforcer;
        var cx3: Int;
        var cx2: Float;
        var var140: en.mob.Enforcer;
        var xr2: Float;
        var var146: Int;
        var var147: en.mob.Enforcer;
        var cy2: Int;
        var cy3: Float;
        var var150: en.mob.Enforcer;
        var yr2: Float;
        var var153: Float;
        var var154: en.mob.Enforcer;
        var hei2: Float;
        var var160: Int;
        var e1Cx4: Float;
        var e1Xr: Float;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var var172: Float;
        var e1Hei: Float;
        var var178: Int;
        var var179: Int;
        var var46: Int;
        var var47: Int;
        var var48: Int;
        var var181: LevelMap;
        var wid3: Int;
        var var200: Bool;
        var wid5: Int;
        var var35: LevelMap;
        var var54: Bool;
        var var267: LevelMap;
        var var269: Int;
        var wid6: Int;
        var var272: Int;
        var var57: Bool;
        var var58: SpotFlags;
        var var277: Int;
        var var283: LevelMap;
        var wid7: Int;
        var var305: Bool;
        var wid8: Int;
        var var52: LevelMap;
        var var61: Bool;
        var var374: LevelMap;
        var var376: Int;
        var wid9: Int;
        var var379: Int;
        var var62: Bool;
        var var384: SpotFlags;
        var var388: Int;
        var var393: Bool;
        var var396: Int;
        var var397: Int;
        var var399: Int;
        var var401: Int;
        var var402: Bool;
        var var403: Int;
        var var404: Int;
        var var405: Int;
        var var406: Int;
        var var408: Int;
        var var412: Int;
        var var66: Int;
        var var67: Int;
        var var413: Bool;
        var var69: Int;
        var var416: LevelMap;
        var wid4: Int;
        var var435: Bool;
        var wid10: Int;
        var var449: LevelMap;
        var var75: Bool;
        var var503: LevelMap;
        var var505: Int;
        var wid11: Int;
        var var508: Int;
        var var77: Bool;
        var var513: SpotFlags;
        var var517: Int;
        var var523: Int;
        var var529: Int;
        var var532: LevelMap;
        var wid12: Int;
        var var554: Bool;
        var wid13: Int;
        var var568: LevelMap;
        var var623: Bool;
        var var625: LevelMap;
        var var627: Int;
        var wid14: Int;
        var var630: Int;
        var var633: Bool;
        var var636: SpotFlags;
        var var640: Int;
        var var646: Int;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var653: Int;
        var var78: ((Int, Int) -> Bool);
        var var659: Int;
        var var660: Int;
        var var662: Int;
        var var664: Int;
        var var665: Bool;
        var var666: Int;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var673: Int;
        var var677: Int;
        var var678: Int;
        var var679: Int;
        var var680: Bool;
        var var683: Int;
        var var687: Int;
        var var693: Int;
        var var697: Int;
        var var710: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var715: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        tool.OnionSkin.fromEntity(this, null, 15902208, 0.4);
        var res: HitResult = HitResult.Miss;
        var radius2: Float = inf.radius;
        var x: Int = this.cx + (Std.int(radius2) - 2) * this.dir;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var101: tool.Team = this._team;
            e = var101.opponentsIterator.reset(var101);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var137: Bool;
            if (atk.getTouchingAreaFor(e1) != null) {
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = e1.cx;
                    var tr1_eCy: Int = e1.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    var137 = this.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || this.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if (tr1_rtOwner0._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = tr1_rtOwner0._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var tr1_var215: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var tr1_var322: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            var137 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            var137 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            var137 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            var137 = tr1_var626;
                        }
                    }
                }
            } else {
                var137 = false;
            }
            if (var137) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e1);
                    if (a.isSuccess()) {
                        e1.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
                        e1.setAffectS(8, cast(inf.props.stunTime, Float));
                    }
                    if (Std.is(e1, en.Hero)) {
                    res = a.hitResult;
                    if (res != HitResult.Miss) {
                        x = e1.cx - this.dir * 2;
                    }
                }
            }
        }
        if (this.get_pf() != null) {
            var var87: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = var87(this.dir == -1 ? pf.left : pf.left + pf.wid - 1, x);
        }
        this.setPosCase(x, this.cy, null, null);
        if (res != HitResult.Block) {
            var var750: Float = this.dir * 0.4;

            if (this.life > 0 && !this.destroyed) {
                var var757: Int = (var750 > 0.0 ? 1 : -1);
                var var769: Float = 0.5 + (this.dx + this.bdx + (var750 < 0.0 ? -var750 : var750)) * 5.0;
                var var773: Float;
                if (this.get_pf() == null) {
                    var773 = 0.0;
                } else {
                    var var779: Float = this.cx + this.xr;
                    var var33: Int;
                    if (var757 == -1) {
                        var33 = this.get_pf().left;
                    } else {
                        var pf2: Platform = this.get_pf();
                        var33 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var var788: Float = var779 - var33;
                    var773 = (var788 < 0.0 ? -var788 : var788);
                }
                if (var769 < var773) {
                    this.bump(var750, 0.0, true);
                }
            }
        }
        this._level.fx.dash(this, this.dir, 7628951, -50);
        return;
    };
        initAtk("shieldedSlash", false, true, null);
        initAtk("shieldlessSlash1", false, false, "shieldlessSlash2");
        initAtk("shieldlessSlash2", true, false, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd._hasSetF(515899392, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (this.shielded && this.affects[28].length <= 0 && (this.shieldHealth -= a.finalMissedDmg) <= 0.0) {
                var audioTmp1 = this._level.lAudio;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_enforcer_shield_break.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
                var var100: Null<Float>;
                var100 = 0.1;
                if (var100 == null) {
                    var100 = 0.35;
                }
                this._level.fx.customMask(2142719, cast(var100, Float), 0.04, 0.1, 0.15000000000000002, null);
                this._level.fx.wood((this.cx + this.xr) * 24.0 + 20.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 25, this.dir);
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.source.dir * 0.1, -0.3, null);
                }
                this.shielded = false;
                super.interruptSkills();
                super.removeAllAffects(96);
                super.lockAiS(0.5);
                var play2: AnimManager;
                play2 = this.spr.get_anim().play("hit", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.3;
                }
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._unsetK(1944059904);
                var var184: Float;
                var184 = -this.dir * 0.5;
                if (this.life > 0 && !this.destroyed) {
                    var var189: Int;
                    var189 = (var184 > 0.0 ? 1 : -1);
                    var var198: Float;
                    var198 = 0.5 + (this.dx + this.bdx + (var184 < 0.0 ? -var184 : var184)) * 5.0;
                    var var200: Float;
                    if (super.get_pf() == null) {
                        var200 = 0.0;
                    } else {
                        var var204: Float;
                        var204 = this.cx + this.xr;
                        var var206: Int;
                        if (var189 == -1) {
                            var206 = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            var206 = pf.left + pf.wid - 1 + 1;
                        }
                        var var213: Float;
                        var213 = var204 - var206;
                        var200 = (var213 < 0.0 ? -var213 : var213);
                    }
                    if (var198 < var200) {
                        super.bump(var184, 0.0, true);
                    }
                }
                super.setGlowColor(16347714, 14756869, null, null);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (this.shielded && super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var9: Null<Float>;
        if (!this.shielded) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.maxSpeed;
        } else {
            var9 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.shielded && !this.cd._hasSetF(1946157056, 0.2 * this.cd.baseFps, false)) {
            this._level.fx.simpleSmoke(super.get_headX(), super.get_headY(), 1447446);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var19: Bool;
        if (this.shielded) {
            if (this._level != null) {
                var var4: LevelMap;
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                if (var4 != null) {
                    var var45: LevelMap;
                    if (this._level == null) {
                        var45 = null;
                    } else {
                        var45 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var47: Int;
                    var47 = this.cy + 1;
                    var var71: LevelMap;
                    var var73: Int;
                    var var74: Int;
                    if ((var45.hasColl(cx2, var47)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var71 = null;
                            } else {
                                var71 = this._level.map;
                            }
                            var73 = this.cx;
                            var74 = this.cy;
                            var19 = var73 >= 0 && var73 < var71.wid && var74 >= 0 && var74 < var71.hei && var71.collisions[var73 + var74 * var71.wid] & 512 != 0;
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
        } else {
            var19 = false;
        }
        var var152: Bool;
        if ((var19 && !super.isUnconscious() && !super.moveBlocked() && (this.isHeroDirectAttacking() || this.isArrowIncoming() || this.isBarrelIncoming())) && !this.cd._hasSetF(1948254208, 2.0 * this.cd.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            var var123: Float = 0.6 * this.cd.baseFps;
            var var127: Bool;
            if (cd3.fastCheck.exists(1944059904)) {
                var127 = true;
            } else {
                cd3._setF(1944059904, var123, false);
                var127 = false;
            }
            var152 = !var127;
        } else {
            var152 = false;
        }
        if (var152) {
            this.stopEverything();
            super.lockAiS(1.0);
            var play2: AnimManager = this.spr.get_anim().play("hitSHIELD", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.0;
            }
            this.spr.setFrame(3);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "blocking") {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function isHeroDirectAttacking(): Bool {
        var var33: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var33 = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            var33 = true;
        }
        if (!var33 && Std.is(this.aTarget, en.Hero)) {
            var hero: en.Hero = (cast this.aTarget : en.Hero);
            if (!hero.isChargingSkill()) {
                return false;
            }
            for (weapon in hero.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.isCharging() && weapon.itemInf.group == 6) {
                    return false;
                }
            }
            var aTarget4: Entity = this.aTarget;
            var dir2: Int = this.dir;
            var var48: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var28: Bool;
            if (dir2 == var48) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var59: Float;
                if (aTarget2 == null) {
                    var59 = 99999.0;
                } else {
                    var var61: Float;
                    if (aTarget2 == null) {
                        var61 = 99999.0;
                    } else {
                        var var68: Float;
                        var68 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var var81: Float;
                        var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        var61 = var68 * var68 + var81 * var81;
                    }
                    var59 = Math.sqrt(var61);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var28 = var59 <= cast(this._infos.props.near, Float);
            } else {
                var28 = false;
            }
            var var96: Float;
            if (var28) {
                var var94: Float;
                var94 = this.cy - this.aTarget.cy;
                var96 = (var94 < 0.0 ? -var94 : var94);
            } else {
                return false;
            }
            return var96 <= 2.0;
        }
        return false;
    }

    public function isArrowIncoming(): Bool {
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var dir2: Int;
            dir2 = this.dir;
            var var26: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var19: Bool;
            if (dir2 == var26) {
                var var44: Float;
                var44 = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var19 = (var44 < 0.0 ? -var44 : var44) <= cast(this._infos.props.near, Float);
            } else {
                var19 = false;
            }
            var var22: Bool;
            if (var19) {
                var var59: Float;
                var59 = b.cy + b.yr - (this.cy + this.yr);
                var22 = (var59 < 0.0 ? -var59 : var59) <= 2.0;
            } else {
                var22 = false;
            }
            if (var22) {
                return true;
            }
        }
        return false;
    }

    public function isBarrelIncoming(): Bool {
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
            var dir2: Int;
            dir2 = this.dir;
            var var26: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var19: Bool;
            if (dir2 == var26) {
                var var44: Float;
                var44 = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var19 = (var44 < 0.0 ? -var44 : var44) <= cast(this._infos.props.near, Float);
            } else {
                var19 = false;
            }
            var var22: Bool;
            if (var19) {
                var var59: Float;
                var59 = b.cy + b.yr - (this.cy + this.yr);
                var22 = (var59 < 0.0 ? -var59 : var59) <= 4.0;
            } else {
                var22 = false;
            }
            if (var22 && b.dir == -this.dir && (b.bdx != 0.0 || b.dx != 0.0)) {
                return true;
            }
        }
        return false;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Enforcer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Enforcer.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.shielded ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var shieldHealth2: Float = this.shieldHealth;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), shieldHealth2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, shieldHealth2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shielded");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shieldHealth");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Enforcer.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shielded = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.shielded = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shieldHealth = float;
    }

    public static function __anon_27896(bump: __ClosureCtx_12948, this_: Entity): Void {
        var var6: Entity = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; });
        var var14: Bool;
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            var var10: LevelMap = ((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; })._level == null ? null : (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; })._level.map);
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var14 = var10.hasColl(this_Cx, this_Cy);
        }
        var var97: Bool;
        if (var14) {
            var97 = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).sightCheckCase(this_.cx - 1, this_.cy, false, null) || (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var106: Int = Std.int(((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).cx + (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).xr) * 24.0 / 24.0);
            var var120: Int = Std.int((((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).cy + (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).yr) * 24.0 - (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).hei * 0.5) / 24.0);
            var var129: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var140: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var var141: Int;
                var141 = var106;
                var var30: Int;
                var30 = var120;
                var var31: Int;
                var31 = var129;
                var var32: Int;
                var32 = var140;
                var var143: LevelMap = (var6._level == null ? null : var6._level.map);
                var var17: LevelMap;
                var var38: Bool;
                if (var106 >= 0 && var106 < var143.wid && var120 >= 0 && var120 < var143.hei) {
                    if (var143.hasColl(var106, var120) && var143.collisions[var106 + var120 * var143.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                                if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                    if (var17.hasColl(var106, var120 + 1)) {
                                        var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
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
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                            if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                if (var17.hasColl(var106, var120 + 1)) {
                                    var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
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
                    var var229: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var231: Int;
                    var231 = cast(null, Int);
                    var var234: Int;
                    var234 = var106 + var120 * var229.wid;
                    if (var234 >= var229.fastSpots.length) {
                        var41 = false;
                    } else {
                        var var42: SpotFlags;
                        var42 = var229.fastSpots[var234];
                        if (var42 != null && (var231 > 31 ? var42.high : var42.low) & 1 << var231 != 0) { var41 = true; } else { var41 = false; }
                    }
                } else {
                    var41 = true;
                }
                var var355: Bool;
                if (var41) {
                    var var245: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var36: LevelMap;
                    var var45: Bool;
                    if (var129 >= 0 && var129 < var245.wid && var140 >= 0 && var140 < var245.hei) {
                        if (var245.hasColl(var129, var140) && var245.collisions[var129 + var140 * var245.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                    if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                        if (var36.hasColl(var129, var140 + 1)) {
                                            var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                    if (var36.hasColl(var129, var140 + 1)) {
                                        var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    var var46: Bool;
                    if (!var45) {
                        var var336: LevelMap = (var6._level == null ? null : var6._level.map);
                        var var338: Int;
                        var338 = cast(null, Int);
                        var var341: Int;
                        var341 = var129 + var140 * var336.wid;
                        if (var341 >= var336.fastSpots.length) {
                            var46 = false;
                        } else {
                            var var346: SpotFlags;
                            var346 = var336.fastSpots[var341];
                            if (var346 != null && (var338 > 31 ? var346.high : var346.low) & 1 << var338 != 0) { var46 = true; } else { var46 = false; }
                        }
                    } else {
                        var46 = true;
                    }
                    var355 = !var46;
                } else {
                    var355 = true;
                }
                if (var355) {
                    var97 = false;
                } else {
                    var var358: Int;
                    var358 = var140 - var120;
                    var var359: Int;
                    var359 = var129 - var106;
                    var var361: Int;
                    var361 = (var358 < 0 ? -var358 : var358);
                    var var363: Int;
                    var363 = (var359 < 0 ? -var359 : var359);
                    var var364: Bool;
                    var364 = var361 > var363;
                    if (var361 > var363) {
                        var141 = var120;
                        var30 = var106;
                        var31 = var140;
                        var32 = var129;
                    }
                    if (var31 < var141) {
                        var var365: Int;
                        var365 = var141;
                        var141 = var31;
                        var31 = var365;
                        var var366: Int;
                        var366 = var30;
                        var30 = var32;
                        var32 = var366;
                    }
                    var var367: Int;
                    var367 = var31 - var141;
                    var var368: Int;
                    var368 = var32 - var30;
                    var var370: Int;
                    var var370T: Int = (var368 < 0 ? -var368 : var368);
                    var370 = Math.floor(var370T);
                    var var374: Int;
                    var374 = Math.floor(var367 / 2.0);
                    var var50: Int;
                    var50 = var30;
                    var var51: Int;
                    var51 = (var30 < var32 ? 1 : -1);
                    var var375: Bool;
                    var375 = true;
                    if (var364) {
                        var var53: Int;
                        var53 = var31 + 1;
                        for (var376 in var141...var53) {
                            var var378: LevelMap = (var6._level == null ? null : var6._level.map);
                            var var411: LevelMap;
                            var var59: Bool;
                            if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                var var397: Bool;
                                if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                    var wid2: Int;
                                    wid2 = var378.wid;
                                    var397 = var378.collisions[var50 + var376 * var378.wid] & 1 != 0;
                                } else {
                                    var397 = true;
                                }
                                if (var397) {
                                    var wid3: Int;
                                    wid3 = var378.wid;
                                    if (var378.collisions[var50 + var376 * var378.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var411 = null;
                                            } else {
                                                var411 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                                    if (var411.hasColl(var50, var376 + 1)) {
                                                        var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var411 = null;
                                    } else {
                                        var411 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                        if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                            if (var411.hasColl(var50, var376 + 1)) {
                                                var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            var var61: Bool;
                            if (!var59) {
                                var var465: LevelMap = (var6._level == null ? null : var6._level.map);
                                var var467: Int;
                                var467 = cast(null, Int);
                                var wid4: Int;
                                wid4 = var465.wid;
                                var var470: Int;
                                var470 = var50 + var376 * var465.wid;
                                if (var470 >= var465.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var var475: SpotFlags;
                                    var475 = var465.fastSpots[var470];
                                    if (var475 != null && (var467 > 31 ? var475.high : var475.low) & 1 << var467 != 0) { var61 = true; } else { var61 = false; }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var375 = false;
                                break;
                            }
                            var var485: Int;
                            var485 = var374 - var370;
                            var374 = var485;
                            if (var485 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    } else {
                        var var491: Int;
                        var491 = var31 + 1;
                        for (var492 in var141...var491) {
                            var var494: LevelMap = (var6._level == null ? null : var6._level.map);
                            var var530: LevelMap;
                            var var585: Bool;
                            if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                var var516: Bool;
                                if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                    var wid5: Int;
                                    wid5 = var494.wid;
                                    var516 = var494.collisions[var492 + var50 * var494.wid] & 1 != 0;
                                } else {
                                    var516 = true;
                                }
                                if (var516) {
                                    var wid6: Int;
                                    wid6 = var494.wid;
                                    if (var494.collisions[var492 + var50 * var494.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var530 = null;
                                            } else {
                                                var530 = var6._level.map;
                                            }
                                            if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                                if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                                    if (var530.hasColl(var492, var50 + 1)) {
                                                        var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                                    } else {
                                                        var585 = true;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = true;
                                    }
                                } else {
                                    var585 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var530 = null;
                                    } else {
                                        var530 = var6._level.map;
                                    }
                                    if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                        if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                            if (var530.hasColl(var492, var50 + 1)) {
                                                var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                            } else {
                                                var585 = true;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = false;
                                    }
                                } else {
                                    var585 = false;
                                }
                            }
                            var var595: Bool;
                            if (!var585) {
                                var var587: LevelMap = (var6._level == null ? null : var6._level.map);
                                var var589: Int;
                                var589 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var587.wid;
                                var var592: Int;
                                var592 = var492 + var50 * var587.wid;
                                if (var592 >= var587.fastSpots.length) {
                                    var595 = false;
                                } else {
                                    var var598: SpotFlags;
                                    var598 = var587.fastSpots[var592];
                                    if (var598 != null && (var589 > 31 ? var598.high : var598.low) & 1 << var589 != 0) { var595 = true; } else { var595 = false; }
                                }
                            } else {
                                var595 = true;
                            }
                            if (!var595) {
                                var375 = false;
                                break;
                            }
                            var var608: Int;
                            var608 = var374 - var370;
                            var374 = var608;
                            if (var608 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    }
                    var97 = var375;
                }
            } else {
                var var612: Int;
                var612 = var106;
                var var613: Int;
                var613 = var120;
                var var614: Int;
                var614 = var129;
                var var615: Int;
                var615 = var140;
                var var62: ((Int, Int) -> Bool) = (false ? (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).isPositionEmptyWithoutOneWay : (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).isPositionEmpty);
                if (var62(var106, var120) && var62(var129, var140)) {
                    var var621: Int;
                    var621 = var140 - var120;
                    var var622: Int;
                    var622 = var129 - var106;
                    var var624: Int;
                    var624 = (var621 < 0 ? -var621 : var621);
                    var var626: Int;
                    var626 = (var622 < 0 ? -var622 : var622);
                    var var627: Bool;
                    var627 = var624 > var626;
                    if (var624 > var626) {
                        var612 = var120;
                        var613 = var106;
                        var614 = var140;
                        var615 = var129;
                    }
                    if (var614 < var612) {
                        var var628: Int;
                        var628 = var612;
                        var612 = var614;
                        var614 = var628;
                        var var629: Int;
                        var629 = var613;
                        var613 = var615;
                        var615 = var629;
                    }
                    var var630: Int;
                    var630 = var614 - var612;
                    var var631: Int;
                    var631 = var615 - var613;
                    var var635: Int;
                    var var635T: Int = (var631 < 0 ? -var631 : var631);
                    var635 = Math.floor(var635T);
                    var var639: Int;
                    var639 = Math.floor(var630 / 2.0);
                    var var640: Int;
                    var640 = var613;
                    var var641: Int;
                    var641 = (var613 < var615 ? 1 : -1);
                    var var642: Bool;
                    var642 = true;
                    if (var627) {
                        var var645: Int;
                        var645 = var614 + 1;
                        for (var646 in var612...var645) {
                            if (!var62(var640, var646)) {
                                var642 = false;
                                break;
                            }
                            var var649: Int;
                            var649 = var639 - var635;
                            var639 = var649;
                            if (var649 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    } else {
                        var var655: Int;
                        var655 = var614 + 1;
                        for (var656 in var612...var655) {
                            if (!var62(var656, var640)) {
                                var642 = false;
                                break;
                            }
                            var var659: Int;
                            var659 = var639 - var635;
                            var639 = var659;
                            if (var659 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    }
                    var97 = var642;
                } else {
                    var97 = false;
                }
            }
        }
        if (!var97) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }), (switch (bump) { case __ClosureCtx_12948.Ctx(_, _, __param): __param; }).power, null, this_);
        if (a.isSuccess() && (switch (bump) { case __ClosureCtx_12948.Ctx(__param, _, _): __param; })) {
            this_.bump((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).dir * cast((switch (bump) { case __ClosureCtx_12948.Ctx(_, _, __param): __param; }).props.bump, Float), 0.2, null);
        }
    }

    public static function __anon_27899(arg0: __ClosureCtx_12944): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12944.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).delayer.addS(null, function() {
        var anim: AnimManager = (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim();
        var var5: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (var5 == (switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnim) {
            (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkBIdle", null, null);
        }
    }, (switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).lockAiAfter);
    }
}
