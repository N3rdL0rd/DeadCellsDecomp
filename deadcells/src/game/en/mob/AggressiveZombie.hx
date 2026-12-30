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
class AggressiveZombie extends en.Mob {
    public static var METAL_LEG_HIT_FRAME: Int = 24;
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AggressiveZombie {
        var e: en.mob.AggressiveZombie = new en.mob.AggressiveZombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [12368, 32068, 38538];
    public var jumpHit: tool.Area;
    public var swapSkill: OldSkill;
    public var oldDir: Int;
    public var lastFrame: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastFrame = -1;
        super(lvl, x, y, "AggressiveZombie", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 28.799999999999997;
        super.setAffectResist(8, 0.5);
        this.pfEndMinDist = 1;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AggressiveZombie);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AgressiveZombi.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AgressiveZombi0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadA", "idleAtkLoadA", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadB", "idleAtkLoadB", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadC", "idleAtkLoadC", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkIdleA", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkIdleB", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkIdleC", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc0");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !(this.cd.fastCheck.exists(1226833920) || this.cd.fastCheck.exists(-2021654528));
        atk.addFrontRect(inf.radius, 2.0, inf.props.x, null, null);
        atk.dynOnChargeStart = () -> {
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
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnExecute = (this_) -> {
        var var46: Float;
        var var55: Int;
        var pf: Platform;
        var var29: Float = this.dir * cast(inf.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var var52: Float = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var46 = hxd.Math.abs((var52 - var55 : Float));
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc1";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.4, 0.2);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        var tr0_var9: level.LevelMap;
        var tr0_var129: level.LevelMap;
        var tr0_var16: level.LevelMap;
        var tr0_var215: level.LevelMap;
        var tr0_var41: level.LevelTypes.SpotFlags;
        var tr0_var231: level.LevelMap;
        var tr0_var35: level.LevelMap;
        var tr0_var322: level.LevelMap;
        var tr0_var332: level.LevelTypes.SpotFlags;
        var tr0_var354: Int;
        var tr0_var364: level.LevelMap;
        var tr0_var397: level.LevelMap;
        var tr0_var451: level.LevelMap;
        var tr0_var461: level.LevelTypes.SpotFlags;
        var tr0_var480: level.LevelMap;
        var tr0_var516: level.LevelMap;
        var tr0_var573: level.LevelMap;
        var tr0_var584: level.LevelTypes.SpotFlags;
        var tr0_var615: Int;
        var tr0_rtFlag0:Bool = false;
        var tr0_rtLimit0:Null<Int> = null;
        var tr0_rtOwner0:Entity = this;
        var tr0_var13: Bool;
        if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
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
            var94 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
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
                if ((this : Entity)._level == null) {
                    tr0_var129 = null;
                } else {
                    tr0_var129 = (this : Entity)._level.map;
                }
                var tr0_var37: Bool;
                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                    if (tr0_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr0_var16 = null;
                        } else {
                            tr0_var16 = (this : Entity)._level.map;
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
                    if ((this : Entity)._level == null) {
                        tr0_var215 = null;
                    } else {
                        tr0_var215 = (this : Entity)._level.map;
                    }
                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                        tr0_var40 = false;
                    } else {
                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                    }
                } else {
                    tr0_var40 = true;
                }
                var tr0_var341: Bool;
                if (tr0_var40) {
                    if ((this : Entity)._level == null) {
                        tr0_var231 = null;
                    } else {
                        tr0_var231 = (this : Entity)._level.map;
                    }
                    var tr0_var44: Bool;
                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr0_var35 = null;
                            } else {
                                tr0_var35 = (this : Entity)._level.map;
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
                        if ((this : Entity)._level == null) {
                            tr0_var322 = null;
                        } else {
                            tr0_var322 = (this : Entity)._level.map;
                        }
                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                            tr0_var45 = false;
                        } else {
                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                    var94 = false;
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
                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                    var tr0_var356: Int = Math.floor(tr0_var356T);
                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                    var tr0_var49: Int = tr0_var29;
                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                    var tr0_var361: Bool = true;
                    if (tr0_var350) {
                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var364 = null;
                            } else {
                                tr0_var364 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var58: Bool;
                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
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
                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                            if (tr0_rtOwner0._level == null) {
                                tr0_var480 = null;
                            } else {
                                tr0_var480 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var571: Bool;
                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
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
                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                    var94 = tr0_var361;
                }
            } else {
                var tr0_var598: Int = tr0_var95;
                var tr0_var599: Int = tr0_var106;
                var tr0_var600: Int = tr0_var115;
                var tr0_var601: Int = tr0_var126;
                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                    var94 = false;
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
                    var94 = tr0_var626;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 2.0, inf1.props.x, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkB/fxAgressiveZombieAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnExecute = (inf) -> {
        var var46: Float;
        var var55: Int;
        var pf: Platform;
        var var29: Float = this.dir * cast(inf1.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var var52: Float = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var46 = hxd.Math.abs((var52 - var55 : Float));
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.3, 0.2);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        var tr1_var9: level.LevelMap;
        var tr1_var129: level.LevelMap;
        var tr1_var16: level.LevelMap;
        var tr1_var215: level.LevelMap;
        var tr1_var41: level.LevelTypes.SpotFlags;
        var tr1_var231: level.LevelMap;
        var tr1_var35: level.LevelMap;
        var tr1_var322: level.LevelMap;
        var tr1_var332: level.LevelTypes.SpotFlags;
        var tr1_var354: Int;
        var tr1_var364: level.LevelMap;
        var tr1_var397: level.LevelMap;
        var tr1_var451: level.LevelMap;
        var tr1_var461: level.LevelTypes.SpotFlags;
        var tr1_var480: level.LevelMap;
        var tr1_var516: level.LevelMap;
        var tr1_var573: level.LevelMap;
        var tr1_var584: level.LevelTypes.SpotFlags;
        var tr1_var615: Int;
        var tr1_rtFlag0:Bool = false;
        var tr1_rtLimit0:Null<Int> = null;
        var tr1_rtOwner0:Entity = this;
        var tr1_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr1_var9 = null;
            } else {
                tr1_var9 = this._level.map;
            }
            var tr1_eCx: Int = inf.cx;
            var tr1_eCy: Int = inf.cy;
            tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
        } else {
            tr1_var13 = false;
        }
        if (tr1_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr1_rtLimit0 != null) {
                var tr1_var127: Int = tr1_var95;
                var tr1_var29: Int = tr1_var106;
                var tr1_var30: Int = tr1_var115;
                var tr1_var31: Int = tr1_var126;
                if ((this : Entity)._level == null) {
                    tr1_var129 = null;
                } else {
                    tr1_var129 = (this : Entity)._level.map;
                }
                var tr1_var37: Bool;
                if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                    if (tr1_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr1_var16 = null;
                        } else {
                            tr1_var16 = (this : Entity)._level.map;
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
                    if ((this : Entity)._level == null) {
                        tr1_var215 = null;
                    } else {
                        tr1_var215 = (this : Entity)._level.map;
                    }
                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                    var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                    if (tr1_var220 >= tr1_var215.fastSpots.length) {
                        tr1_var40 = false;
                    } else {
                        tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                        if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                    }
                } else {
                    tr1_var40 = true;
                }
                var tr1_var341: Bool;
                if (tr1_var40) {
                    if ((this : Entity)._level == null) {
                        tr1_var231 = null;
                    } else {
                        tr1_var231 = (this : Entity)._level.map;
                    }
                    var tr1_var44: Bool;
                    if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr1_var35 = null;
                            } else {
                                tr1_var35 = (this : Entity)._level.map;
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
                        if ((this : Entity)._level == null) {
                            tr1_var322 = null;
                        } else {
                            tr1_var322 = (this : Entity)._level.map;
                        }
                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                        var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                        if (tr1_var327 >= tr1_var322.fastSpots.length) {
                            tr1_var45 = false;
                        } else {
                            tr1_var332 = tr1_var322.fastSpots[tr1_var327];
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
                    var94 = false;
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
                    var tr1_var354: Int = tr1_var31 - tr1_var29;
                    var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                    var tr1_var356: Int = Math.floor(tr1_var356T);
                    var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                    var tr1_var49: Int = tr1_var29;
                    var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                    var tr1_var361: Bool = true;
                    if (tr1_var350) {
                        for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var364 = null;
                            } else {
                                tr1_var364 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var58: Bool;
                            if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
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
                                    tr1_var461 = tr1_var451.fastSpots[tr1_var456];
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
                            if (tr1_rtOwner0._level == null) {
                                tr1_var480 = null;
                            } else {
                                tr1_var480 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var571: Bool;
                            if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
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
                                    tr1_var584 = tr1_var573.fastSpots[tr1_var578];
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
                    var94 = tr1_var361;
                }
            } else {
                var tr1_var598: Int = tr1_var95;
                var tr1_var599: Int = tr1_var106;
                var tr1_var600: Int = tr1_var115;
                var tr1_var601: Int = tr1_var126;
                var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                    var94 = false;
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
                    var94 = tr1_var626;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 2.0, inf2.props.x, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0 + this.dir * 20, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnExecute = (inf) -> {
        var var46: Float;
        var var55: Int;
        var pf: Platform;
        var var29: Float = this.dir * cast(inf2.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var var52: Float = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var46 = hxd.Math.abs((var52 - var55 : Float));
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.3, 0.2);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        var tr2_var9: level.LevelMap;
        var tr2_var129: level.LevelMap;
        var tr2_var16: level.LevelMap;
        var tr2_var215: level.LevelMap;
        var tr2_var41: level.LevelTypes.SpotFlags;
        var tr2_var231: level.LevelMap;
        var tr2_var35: level.LevelMap;
        var tr2_var322: level.LevelMap;
        var tr2_var332: level.LevelTypes.SpotFlags;
        var tr2_var354: Int;
        var tr2_var364: level.LevelMap;
        var tr2_var397: level.LevelMap;
        var tr2_var451: level.LevelMap;
        var tr2_var461: level.LevelTypes.SpotFlags;
        var tr2_var480: level.LevelMap;
        var tr2_var516: level.LevelMap;
        var tr2_var573: level.LevelMap;
        var tr2_var584: level.LevelTypes.SpotFlags;
        var tr2_var615: Int;
        var tr2_rtFlag0:Bool = false;
        var tr2_rtLimit0:Null<Int> = null;
        var tr2_rtOwner0:Entity = this;
        var tr2_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr2_var9 = null;
            } else {
                tr2_var9 = this._level.map;
            }
            var tr2_eCx: Int = inf.cx;
            var tr2_eCy: Int = inf.cy;
            tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
        } else {
            tr2_var13 = false;
        }
        if (tr2_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr2_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr2_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr2_rtLimit0 != null) {
                var tr2_var127: Int = tr2_var95;
                var tr2_var29: Int = tr2_var106;
                var tr2_var30: Int = tr2_var115;
                var tr2_var31: Int = tr2_var126;
                if ((this : Entity)._level == null) {
                    tr2_var129 = null;
                } else {
                    tr2_var129 = (this : Entity)._level.map;
                }
                var tr2_var37: Bool;
                if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                    if (tr2_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr2_var16 = null;
                        } else {
                            tr2_var16 = (this : Entity)._level.map;
                        }
                        if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                            if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                    var tr2_rtIndex = tr2_var106 - 1;
                                    tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                } else {
                                    tr2_var37 = true;
                                }
                            } else {
                                tr2_var37 = false;
                            }
                        } else {
                            tr2_var37 = false;
                        }
                    } else {
                        tr2_var37 = false;
                    }
                } else {
                    tr2_var37 = true;
                }
                var tr2_var40: Bool;
                if (!tr2_var37) {
                    if ((this : Entity)._level == null) {
                        tr2_var215 = null;
                    } else {
                        tr2_var215 = (this : Entity)._level.map;
                    }
                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                    var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                    if (tr2_var220 >= tr2_var215.fastSpots.length) {
                        tr2_var40 = false;
                    } else {
                        tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                        if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                    }
                } else {
                    tr2_var40 = true;
                }
                var tr2_var341: Bool;
                if (tr2_var40) {
                    if ((this : Entity)._level == null) {
                        tr2_var231 = null;
                    } else {
                        tr2_var231 = (this : Entity)._level.map;
                    }
                    var tr2_var44: Bool;
                    if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr2_var35 = null;
                            } else {
                                tr2_var35 = (this : Entity)._level.map;
                            }
                            if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                    if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                        var tr2_rtIndex = tr2_var126 - 1;
                                        tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                    } else {
                                        tr2_var44 = true;
                                    }
                                } else {
                                    tr2_var44 = false;
                                }
                            } else {
                                tr2_var44 = false;
                            }
                        } else {
                            tr2_var44 = false;
                        }
                    } else {
                        tr2_var44 = true;
                    }
                    var tr2_var45: Bool;
                    if (!tr2_var44) {
                        if ((this : Entity)._level == null) {
                            tr2_var322 = null;
                        } else {
                            tr2_var322 = (this : Entity)._level.map;
                        }
                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                        var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                        if (tr2_var327 >= tr2_var322.fastSpots.length) {
                            tr2_var45 = false;
                        } else {
                            tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                            if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                        }
                    } else {
                        tr2_var45 = true;
                    }
                    tr2_var341 = !tr2_var45;
                } else {
                    tr2_var341 = true;
                }
                if (tr2_var341) {
                    var94 = false;
                } else {
                    var tr2_var344: Int = tr2_var126 - tr2_var106;
                    var tr2_var345: Int = tr2_var115 - tr2_var95;
                    var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                    var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                    var tr2_var350: Bool = tr2_var347 > tr2_var349;
                    if (tr2_var350) {
                        tr2_var127 = tr2_var106;
                        tr2_var29 = tr2_var95;
                        tr2_var30 = tr2_var126;
                        tr2_var31 = tr2_var115;
                    }
                    if (tr2_var30 < tr2_var127) {
                        var tr2_var351: Int = tr2_var127;
                        tr2_var127 = tr2_var30;
                        tr2_var30 = tr2_var351;
                        var tr2_var352: Int = tr2_var29;
                        tr2_var29 = tr2_var31;
                        tr2_var31 = tr2_var352;
                    }
                    var tr2_var353: Int = tr2_var30 - tr2_var127;
                    var tr2_var354: Int = tr2_var31 - tr2_var29;
                    var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                    var tr2_var356: Int = Math.floor(tr2_var356T);
                    var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                    var tr2_var49: Int = tr2_var29;
                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                    var tr2_var361: Bool = true;
                    if (tr2_var350) {
                        for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var364 = null;
                            } else {
                                tr2_var364 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var58: Bool;
                            if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var397 = null;
                                    } else {
                                        tr2_var397 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                        if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                            if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                var tr2_rtIndex = tr2_var362 - 1;
                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                            } else {
                                                tr2_var58 = true;
                                            }
                                        } else {
                                            tr2_var58 = false;
                                        }
                                    } else {
                                        tr2_var58 = false;
                                    }
                                } else {
                                    tr2_var58 = false;
                                }
                            } else {
                                tr2_var58 = true;
                            }
                            var tr2_var60: Bool;
                            if (!tr2_var58) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var451 = null;
                                } else {
                                    tr2_var451 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                    tr2_var60 = false;
                                } else {
                                    tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                    if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                }
                            } else {
                                tr2_var60 = true;
                            }
                            if (!tr2_var60) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var471: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var471;
                            if (tr2_var471 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    } else {
                        for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var480 = null;
                            } else {
                                tr2_var480 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var571: Bool;
                            if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var516 = null;
                                    } else {
                                        tr2_var516 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                        if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                            if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                var tr2_rtIndex = tr2_var49 - 1;
                                                tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                            } else {
                                                tr2_var571 = true;
                                            }
                                        } else {
                                            tr2_var571 = false;
                                        }
                                    } else {
                                        tr2_var571 = false;
                                    }
                                } else {
                                    tr2_var571 = false;
                                }
                            } else {
                                tr2_var571 = true;
                            }
                            var tr2_var581: Bool;
                            if (!tr2_var571) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var573 = null;
                                } else {
                                    tr2_var573 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                    tr2_var581 = false;
                                } else {
                                    tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                    if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                }
                            } else {
                                tr2_var581 = true;
                            }
                            if (!tr2_var581) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var594: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var594;
                            if (tr2_var594 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    }
                    var94 = tr2_var361;
                }
            } else {
                var tr2_var598: Int = tr2_var95;
                var tr2_var599: Int = tr2_var106;
                var tr2_var600: Int = tr2_var115;
                var tr2_var601: Int = tr2_var126;
                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                    var94 = false;
                } else {
                    var tr2_var605: Int = tr2_var126 - tr2_var106;
                    var tr2_var606: Int = tr2_var115 - tr2_var95;
                    var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                    var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                    var tr2_var611: Bool = tr2_var608 > tr2_var610;
                    if (tr2_var611) {
                        tr2_var598 = tr2_var106;
                        tr2_var599 = tr2_var95;
                        tr2_var600 = tr2_var126;
                        tr2_var601 = tr2_var115;
                    }
                    if (tr2_var600 < tr2_var598) {
                        var tr2_var612: Int = tr2_var598;
                        tr2_var598 = tr2_var600;
                        tr2_var600 = tr2_var612;
                        var tr2_var613: Int = tr2_var599;
                        tr2_var599 = tr2_var601;
                        tr2_var601 = tr2_var613;
                    }
                    var tr2_var614: Int = tr2_var600 - tr2_var598;
                    var tr2_var615: Int = tr2_var601 - tr2_var599;
                    var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                    var tr2_var619: Int = Math.floor(tr2_var619T);
                    var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                    var tr2_var624: Int = tr2_var599;
                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                    var tr2_var626: Bool = true;
                    if (tr2_var611) {
                        for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var624, tr2_var630)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var633: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var633;
                            if (tr2_var633 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
                            }
                        }
                    } else {
                        for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var640, tr2_var624)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var643: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var643;
                            if (tr2_var643 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
                            }
                        }
                    }
                    var94 = tr2_var626;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc3");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(inf3.radius, 2.0, inf3.props.x, null, null);
        atk3.dynOnChargeStart = () -> {
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        var loop2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkC/fxAgressiveZombieAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnExecute = (inf) -> {
        var var55: Float;
        var var64: Int;
        var pf: Platform;
        var var38: Float = this.dir * cast(inf3.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var var42: Int = (var38 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (this.dx + this.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
            if (this.get_pf() == null) {
                var55 = 0.0;
            } else {
                var var61: Float = this.cx + this.xr;
                if (var42 == -1) {
                    var64 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var55 = hxd.Math.abs((var61 - var64 : Float));
            }
            if (var52 < var55) {
                this.bump(var38, 0.0, true);
            }
        }
        this._level.viewport.shakeS(0.0, 0.6, 0.5);
        this._level.fx.landHeavy((this.cx + this.xr) * 24.0 + this.dir * 85, (this.cy + this.yr) * 24.0, null, null);
        atk3.playHitSfx(null, null);
        this.cd._setF(1939865600, inf3.lockAiAfter * this.cd.baseFps, false);
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        var tr3_var9: level.LevelMap;
        var tr3_var129: level.LevelMap;
        var tr3_var16: level.LevelMap;
        var tr3_var215: level.LevelMap;
        var tr3_var41: level.LevelTypes.SpotFlags;
        var tr3_var231: level.LevelMap;
        var tr3_var35: level.LevelMap;
        var tr3_var322: level.LevelMap;
        var tr3_var332: level.LevelTypes.SpotFlags;
        var tr3_var354: Int;
        var tr3_var364: level.LevelMap;
        var tr3_var397: level.LevelMap;
        var tr3_var451: level.LevelMap;
        var tr3_var461: level.LevelTypes.SpotFlags;
        var tr3_var480: level.LevelMap;
        var tr3_var516: level.LevelMap;
        var tr3_var573: level.LevelMap;
        var tr3_var584: level.LevelTypes.SpotFlags;
        var tr3_var615: Int;
        var tr3_rtFlag0:Bool = false;
        var tr3_rtLimit0:Null<Int> = null;
        var tr3_rtOwner0:Entity = this;
        var tr3_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr3_var9 = null;
            } else {
                tr3_var9 = this._level.map;
            }
            var tr3_eCx: Int = inf.cx;
            var tr3_eCy: Int = inf.cy;
            tr3_var13 = tr3_var9.hasColl(tr3_eCx, tr3_eCy);
        } else {
            tr3_var13 = false;
        }
        if (tr3_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr3_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr3_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr3_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr3_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr3_rtLimit0 != null) {
                var tr3_var127: Int = tr3_var95;
                var tr3_var29: Int = tr3_var106;
                var tr3_var30: Int = tr3_var115;
                var tr3_var31: Int = tr3_var126;
                if ((this : Entity)._level == null) {
                    tr3_var129 = null;
                } else {
                    tr3_var129 = (this : Entity)._level.map;
                }
                var tr3_var37: Bool;
                if (!(tr3_var95 >= 0 && tr3_var95 < tr3_var129.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var129.hei) || tr3_var129.hasColl(tr3_var95, tr3_var106) && tr3_var129.collisions[tr3_var95 + tr3_var106 * tr3_var129.wid] & 4 == 0) {
                    if (tr3_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr3_var16 = null;
                        } else {
                            tr3_var16 = (this : Entity)._level.map;
                        }
                        if (tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var16.hei) {
                            if (tr3_var16.collisions[tr3_var95 + tr3_var106 * tr3_var16.wid] & 8 != 0) {
                                if (tr3_var16.hasColl(tr3_var95, tr3_var106 + 1)) {
                                    var tr3_rtIndex = tr3_var106 - 1;
                                    tr3_var37 = tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var16.hei && tr3_var16.collisions[tr3_var95 + (tr3_rtIndex) * tr3_var16.wid] & 512 != 0;
                                } else {
                                    tr3_var37 = true;
                                }
                            } else {
                                tr3_var37 = false;
                            }
                        } else {
                            tr3_var37 = false;
                        }
                    } else {
                        tr3_var37 = false;
                    }
                } else {
                    tr3_var37 = true;
                }
                var tr3_var40: Bool;
                if (!tr3_var37) {
                    if ((this : Entity)._level == null) {
                        tr3_var215 = null;
                    } else {
                        tr3_var215 = (this : Entity)._level.map;
                    }
                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                    var tr3_var220: Int = tr3_var95 + tr3_var106 * tr3_var215.wid;
                    if (tr3_var220 >= tr3_var215.fastSpots.length) {
                        tr3_var40 = false;
                    } else {
                        tr3_var41 = tr3_var215.fastSpots[tr3_var220];
                        if (tr3_var41 != null && (tr3_var217 > 31 ? tr3_var41.high : tr3_var41.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                    }
                } else {
                    tr3_var40 = true;
                }
                var tr3_var341: Bool;
                if (tr3_var40) {
                    if ((this : Entity)._level == null) {
                        tr3_var231 = null;
                    } else {
                        tr3_var231 = (this : Entity)._level.map;
                    }
                    var tr3_var44: Bool;
                    if (!(tr3_var115 >= 0 && tr3_var115 < tr3_var231.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var231.hei) || tr3_var231.hasColl(tr3_var115, tr3_var126) && tr3_var231.collisions[tr3_var115 + tr3_var126 * tr3_var231.wid] & 4 == 0) {
                        if (tr3_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr3_var35 = null;
                            } else {
                                tr3_var35 = (this : Entity)._level.map;
                            }
                            if (tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var35.hei) {
                                if (tr3_var35.collisions[tr3_var115 + tr3_var126 * tr3_var35.wid] & 8 != 0) {
                                    if (tr3_var35.hasColl(tr3_var115, tr3_var126 + 1)) {
                                        var tr3_rtIndex = tr3_var126 - 1;
                                        tr3_var44 = tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var35.hei && tr3_var35.collisions[tr3_var115 + (tr3_rtIndex) * tr3_var35.wid] & 512 != 0;
                                    } else {
                                        tr3_var44 = true;
                                    }
                                } else {
                                    tr3_var44 = false;
                                }
                            } else {
                                tr3_var44 = false;
                            }
                        } else {
                            tr3_var44 = false;
                        }
                    } else {
                        tr3_var44 = true;
                    }
                    var tr3_var45: Bool;
                    if (!tr3_var44) {
                        if ((this : Entity)._level == null) {
                            tr3_var322 = null;
                        } else {
                            tr3_var322 = (this : Entity)._level.map;
                        }
                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                        var tr3_var327: Int = tr3_var115 + tr3_var126 * tr3_var322.wid;
                        if (tr3_var327 >= tr3_var322.fastSpots.length) {
                            tr3_var45 = false;
                        } else {
                            tr3_var332 = tr3_var322.fastSpots[tr3_var327];
                            if (tr3_var332 != null && (tr3_var324 > 31 ? tr3_var332.high : tr3_var332.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                        }
                    } else {
                        tr3_var45 = true;
                    }
                    tr3_var341 = !tr3_var45;
                } else {
                    tr3_var341 = true;
                }
                if (tr3_var341) {
                    var94 = false;
                } else {
                    var tr3_var344: Int = tr3_var126 - tr3_var106;
                    var tr3_var345: Int = tr3_var115 - tr3_var95;
                    var tr3_var347: Int = (tr3_var344 < 0 ? -tr3_var344 : tr3_var344);
                    var tr3_var349: Int = (tr3_var345 < 0 ? -tr3_var345 : tr3_var345);
                    var tr3_var350: Bool = tr3_var347 > tr3_var349;
                    if (tr3_var350) {
                        tr3_var127 = tr3_var106;
                        tr3_var29 = tr3_var95;
                        tr3_var30 = tr3_var126;
                        tr3_var31 = tr3_var115;
                    }
                    if (tr3_var30 < tr3_var127) {
                        var tr3_var351: Int = tr3_var127;
                        tr3_var127 = tr3_var30;
                        tr3_var30 = tr3_var351;
                        var tr3_var352: Int = tr3_var29;
                        tr3_var29 = tr3_var31;
                        tr3_var31 = tr3_var352;
                    }
                    var tr3_var353: Int = tr3_var30 - tr3_var127;
                    var tr3_var354: Int = tr3_var31 - tr3_var29;
                    var tr3_var356T: Int = (tr3_var354 < 0 ? -tr3_var354 : tr3_var354);
                    var tr3_var356: Int = Math.floor(tr3_var356T);
                    var tr3_var360: Int = Math.floor(tr3_var353 / 2.0);
                    var tr3_var49: Int = tr3_var29;
                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                    var tr3_var361: Bool = true;
                    if (tr3_var350) {
                        for (tr3_var362 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var364 = null;
                            } else {
                                tr3_var364 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var58: Bool;
                            if (!(tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei) || (tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei ? tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 1 != 0 : true) && tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var397 = null;
                                    } else {
                                        tr3_var397 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var397.hei) {
                                        if (tr3_var397.collisions[tr3_var49 + tr3_var362 * tr3_var397.wid] & 8 != 0) {
                                            if (tr3_var397.hasColl(tr3_var49, tr3_var362 + 1)) {
                                                var tr3_rtIndex = tr3_var362 - 1;
                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var397.hei && tr3_var397.collisions[tr3_var49 + (tr3_rtIndex) * tr3_var397.wid] & 512 != 0;
                                            } else {
                                                tr3_var58 = true;
                                            }
                                        } else {
                                            tr3_var58 = false;
                                        }
                                    } else {
                                        tr3_var58 = false;
                                    }
                                } else {
                                    tr3_var58 = false;
                                }
                            } else {
                                tr3_var58 = true;
                            }
                            var tr3_var60: Bool;
                            if (!tr3_var58) {
                                if (tr3_rtOwner0._level == null) {
                                    tr3_var451 = null;
                                } else {
                                    tr3_var451 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var456: Int = tr3_var49 + tr3_var362 * tr3_var451.wid;
                                if (tr3_var456 >= tr3_var451.fastSpots.length) {
                                    tr3_var60 = false;
                                } else {
                                    tr3_var461 = tr3_var451.fastSpots[tr3_var456];
                                    if (tr3_var461 != null && (tr3_var453 > 31 ? tr3_var461.high : tr3_var461.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                }
                            } else {
                                tr3_var60 = true;
                            }
                            if (!tr3_var60) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var471: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var471;
                            if (tr3_var471 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    } else {
                        for (tr3_var478 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var480 = null;
                            } else {
                                tr3_var480 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var571: Bool;
                            if (!(tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei) || (tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei ? tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 1 != 0 : true) && tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var516 = null;
                                    } else {
                                        tr3_var516 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var516.hei) {
                                        if (tr3_var516.collisions[tr3_var478 + tr3_var49 * tr3_var516.wid] & 8 != 0) {
                                            if (tr3_var516.hasColl(tr3_var478, tr3_var49 + 1)) {
                                                var tr3_rtIndex = tr3_var49 - 1;
                                                tr3_var571 = tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var516.hei && tr3_var516.collisions[tr3_var478 + (tr3_rtIndex) * tr3_var516.wid] & 512 != 0;
                                            } else {
                                                tr3_var571 = true;
                                            }
                                        } else {
                                            tr3_var571 = false;
                                        }
                                    } else {
                                        tr3_var571 = false;
                                    }
                                } else {
                                    tr3_var571 = false;
                                }
                            } else {
                                tr3_var571 = true;
                            }
                            var tr3_var581: Bool;
                            if (!tr3_var571) {
                                if (tr3_rtOwner0._level == null) {
                                    tr3_var573 = null;
                                } else {
                                    tr3_var573 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var578: Int = tr3_var478 + tr3_var49 * tr3_var573.wid;
                                if (tr3_var578 >= tr3_var573.fastSpots.length) {
                                    tr3_var581 = false;
                                } else {
                                    tr3_var584 = tr3_var573.fastSpots[tr3_var578];
                                    if (tr3_var584 != null && (tr3_var575 > 31 ? tr3_var584.high : tr3_var584.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                }
                            } else {
                                tr3_var581 = true;
                            }
                            if (!tr3_var581) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var594: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var594;
                            if (tr3_var594 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    }
                    var94 = tr3_var361;
                }
            } else {
                var tr3_var598: Int = tr3_var95;
                var tr3_var599: Int = tr3_var106;
                var tr3_var600: Int = tr3_var115;
                var tr3_var601: Int = tr3_var126;
                var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                    var94 = false;
                } else {
                    var tr3_var605: Int = tr3_var126 - tr3_var106;
                    var tr3_var606: Int = tr3_var115 - tr3_var95;
                    var tr3_var608: Int = (tr3_var605 < 0 ? -tr3_var605 : tr3_var605);
                    var tr3_var610: Int = (tr3_var606 < 0 ? -tr3_var606 : tr3_var606);
                    var tr3_var611: Bool = tr3_var608 > tr3_var610;
                    if (tr3_var611) {
                        tr3_var598 = tr3_var106;
                        tr3_var599 = tr3_var95;
                        tr3_var600 = tr3_var126;
                        tr3_var601 = tr3_var115;
                    }
                    if (tr3_var600 < tr3_var598) {
                        var tr3_var612: Int = tr3_var598;
                        tr3_var598 = tr3_var600;
                        tr3_var600 = tr3_var612;
                        var tr3_var613: Int = tr3_var599;
                        tr3_var599 = tr3_var601;
                        tr3_var601 = tr3_var613;
                    }
                    var tr3_var614: Int = tr3_var600 - tr3_var598;
                    var tr3_var615: Int = tr3_var601 - tr3_var599;
                    var tr3_var619T: Int = (tr3_var615 < 0 ? -tr3_var615 : tr3_var615);
                    var tr3_var619: Int = Math.floor(tr3_var619T);
                    var tr3_var623: Int = Math.floor(tr3_var614 / 2.0);
                    var tr3_var624: Int = tr3_var599;
                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                    var tr3_var626: Bool = true;
                    if (tr3_var611) {
                        for (tr3_var630 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var624, tr3_var630)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var633: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var633;
                            if (tr3_var633 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
                            }
                        }
                    } else {
                        for (tr3_var640 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var640, tr3_var624)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var643: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var643;
                            if (tr3_var643 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
                            }
                        }
                    }
                    var94 = tr3_var626;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        }
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addFrontRect(cast(inf4.props.distance, Float), 3.0, cast 3, null, null);
        atk4.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk4.dynOnExecute = (inf) -> {
        this.resetQueuedOldSkill();
        var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        if (!this.moveBlocked()) {
            this.get_mvWalk().hJump(this.dir * (cast(inf4.props.distance, Float) + 3.0), 1.2, cast(inf4.props.speed, Float), false);
        }
        this.cd._setF(1226833920, this.cd.baseFps, false);
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null);
        var loop2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        return;
    };
        this.jumpHit = new tool.Area(38.400000000000006, cast 72);
        this.jumpHit.setRelativePos(this, this.jumpHit.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
        var s: OldSkill = super.createOldSkill(inf5.id, null);
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        this.swapSkill = s;
        s.setTimers(inf5.charge, inf5.coolDown, inf5.lockAiAfter);
        s.dynOnExecute = (inf) -> {
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 2654423);
        if (!this.moveBlocked()) {
            this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast(s.data, Int) + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2654423);
            this.cancelVelocities();
            this.get_mvWalk().hJump((cast(s.data, Int) : Int) - this.cx, 0.33, cast(inf5.props.speed, Float), false);
            this.disableRepellingForS(cast(inf5.props.duration, Float), true);
            this.setAffectS(5, cast(inf5.props.duration, Float));
            var aTarget2: Entity = this.aTarget;
            var var142: Int = (-(aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var142) {
                this.onDirChange(var142);
            }
            this.dir = var142;
            this.cd._setF(-2021654528, cast(inf5.props.duration, Float) * this.cd.baseFps, false);
            this.aTarget.cd._setF(1105199104, 1.5 * this.aTarget.cd.baseFps, false);
            atk5.playReleaseSfx(null, null);
            this.resetQueuedOldSkill();
        }
        return;
    };
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(-2021654528);
        }
        return false;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.stopJumping();
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var8: Bool;
        if (this.spr.groupName == "walk") {
            var var13: Int = this.spr.frame - en.mob.AggressiveZombie.METAL_LEG_HIT_FRAME;
            var8 = (var13 < 0 ? -var13 : var13) <= 2;
        } else {
            var8 = false;
        }
        return moveSpeedMul * (var8 ? 0.34 : 1.0);
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.01;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2021654528) && !this.cd._hasSetS(-2019557376, 0.03, false)) {
            tool.OnionSkin.fromEntity(this, null, 2654423, 0.2);
        }
        var var118: Bool;
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd3: tool.Cooldown = this.cd;
            var var7: Float = 0.03 * this.cd.baseFps;
            var var101: Bool;
            if (cd3.fastCheck.exists(2111832064)) {
                var101 = true;
            } else {
                cd3._setF(2111832064, var7, false);
                var101 = false;
            }
            var118 = !var101;
        } else {
            var118 = false;
        }
        if (var118) {
            tool.OnionSkin.fromEntity(this, null, 16711680, 0.2);
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
        }
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && this.spr.frame == en.mob.AggressiveZombie.METAL_LEG_HIT_FRAME) {
            this._level.fx.metalOnGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1711940, 11376235);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
            var hero2: en.Hero = pr.Game.ME.hero;
            var var210: Bool;
            if (hero2._level != null) {
                var var47: LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (var47 != null) {
                    var var161: LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var var165: Int;
                    var165 = hero2.cy + 1;
                    if (var161.hasColl(hero2.cx, var165) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        var210 = true;
                    } else if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var var192: LevelMap;
                        if (hero2._level == null) {
                            var192 = null;
                        } else {
                            var192 = hero2._level.map;
                        }
                        var210 = hero2.cx >= 0 && hero2.cx < var192.wid && hero2.cy >= 0 && hero2.cy < var192.hei && var192.collisions[hero2.cx + hero2.cy * var192.wid] & 512 != 0;
                    } else {
                        var210 = false;
                    }
                } else {
                    var210 = false;
                }
            } else {
                var210 = false;
            }
            var var59: Bool;
            if (var210) {
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                var var214: Float;
                if (hero3 == null) {
                    var214 = 99999.0;
                } else {
                    var var221: Float;
                    var221 = this.cy + this.yr - (hero3.cy + hero3.yr);
                    var214 = (var221 < 0.0 ? -var221 : var221);
                }
                var59 = var214 < 3.0;
            } else {
                var59 = false;
            }
            if (var59) {
                var hero4: en.Hero;
                hero4 = pr.Game.ME.hero;
                var var229: Float;
                if (hero4 == null) {
                    var229 = 99999.0;
                } else {
                    var var238: Float;
                    var238 = this.cx + this.xr - (hero4.cx + hero4.xr);
                    var229 = (var238 < 0.0 ? -var238 : var238);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var247: Float;
                var247 = var229 - cast(this._infos.props.near, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsFar: Float;
                propsFar = cast(this._infos.props.far, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var266: Float;
                if (var247 < 0.0) {
                    var266 = 0.0;
                } else {
                    if (propsFar < var247) {
                        var266 = propsFar;
                    } else {
                        var266 = var247;
                    }
                }
                var t: Float;
                t = var266 / cast(this._infos.props.far, Float);
                var bumpForce: Float;
                bumpForce = -1.0 * t + 1.0;
                this._level.viewport.bumpAng(-1.57, bumpForce);
            }
        }
        this.lastFrame = this.spr.frame;
        if (this.spr.groupName == "atkC" && !this.aiLocked()) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            if (!this.cd.fastCheck.exists(1226833920)) {
                return this.cd.fastCheck.exists(-2021654528);
            }
            return true;
        }
        return true;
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

    public function stopJumping(): Void {
        if (!this.cd.fastCheck.exists(1226833920)) {
            return;
        }
        this.cd._unsetK(1226833920);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(65011712, (super.getOldSkillInfos("jump").lockAiAfter - 0.15) * cd3.baseFps, false);
        super.lockAiS(super.getOldSkillInfos("jump").lockAiAfter);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        if (super.distToGroundCase() <= 1.5) {
            super.getOldSkill("jump").playHitSfx(null, null);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (trap in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41441) : Array<en.LevelTrap>)) {
            if ((Std.is(trap, en.ltrap.Spikes) || Std.is(trap, en.ltrap.AutoRetractableSpikes) || Std.is(trap, en.ltrap.RetractableSpikes) || Std.is(trap, en.ltrap.TriggeredSpikes) || Std.is(trap, en.ltrap.RetractableSpikesChallenge)) && trap.cx == this.cx && trap.cy == this.cy) {
                trap.onTouch(this);
            }
        }
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var var19: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = var19.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(1226833920);
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var99: tool.Team = this._team;
                e = var99.opponentsIterator.reset(var99);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var var31: Float;
                var var109: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    var jumpHit2: tool.Area = this.jumpHit;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (jumpHit2.isCircle) {
                                var rpHit0Var17: Float;
                                if (jumpHit2.relativeTo == null) {
                                    rpHit0Var17 = jumpHit2.x;
                                } else {
                                    var rpHit0Relativeto2: Entity;
                                    rpHit0Relativeto2 = jumpHit2.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var64 = jumpHit2.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = jumpHit2.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var22 = false;
                                }
                                var rpHit0Var26: Bool;
                                if (rpHit0Var22) {
                                    var rpHit0Var95: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var95 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto4: Entity;
                                            rpHit0Relativeto4 = jumpHit2.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity;
                                            rpHit0Relativeto5 = jumpHit2.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var26 = false;
                                }
                                if (rpHit0Var26) {
                                    var rpHit0Var153: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var153 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto6: Entity;
                                            rpHit0Relativeto6 = jumpHit2.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity;
                                            rpHit0Relativeto7 = jumpHit2.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    var109 = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var109 = false;
                                }
                            } else {
                                var rpHit0Var215: Float;
                                if (jumpHit2.relativeTo == null) {
                                    rpHit0Var215 = jumpHit2.x;
                                } else {
                                    var rpHit0Relativeto8: Entity;
                                    rpHit0Relativeto8 = jumpHit2.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var241 = jumpHit2.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = jumpHit2.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx * 0.5;
                                } else {
                                    rpHit0Var266 = false;
                                }
                                var rpHit0Var321: Bool;
                                if (rpHit0Var266) {
                                    var rpHit0Var268: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var268 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto10: Entity;
                                            rpHit0Relativeto10 = jumpHit2.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity;
                                            rpHit0Relativeto11 = jumpHit2.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.heiPx * 0.5;
                                } else {
                                    rpHit0Var321 = false;
                                }
                                if (rpHit0Var321) {
                                    var rpHit0Var323: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var323 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto12: Entity;
                                            rpHit0Relativeto12 = jumpHit2.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity;
                                            rpHit0Relativeto13 = jumpHit2.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    var109 = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.heiPx * 0.5;
                                } else {
                                    var109 = false;
                                }
                            }
                        } else {
                            if (jumpHit2.isCircle) {
                                var rpHit0Var16: Float;
                                if (jumpHit2.relativeTo == null) {
                                    rpHit0Var16 = jumpHit2.x;
                                } else {
                                    var rpHit0Relativeto14: Entity;
                                    rpHit0Relativeto14 = jumpHit2.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (jumpHit2.relativeTo == null) {
                                    rpHit0Var396 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity;
                                        rpHit0Relativeto15 = jumpHit2.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity;
                                        rpHit0Relativeto16 = jumpHit2.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var rpHit0Var438: Float;
                                rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var109 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (jumpHit2.relativeTo == null) {
                                    rpHit0Var476 = jumpHit2.x;
                                } else {
                                    var rpHit0Relativeto17: Entity;
                                    rpHit0Relativeto17 = jumpHit2.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - jumpHit2.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var506 = jumpHit2.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = jumpHit2.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + jumpHit2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit0Var534 = false;
                                }
                                var rpHit0Var592: Bool;
                                if (rpHit0Var534) {
                                    var rpHit0Var537: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var537 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto19: Entity;
                                            rpHit0Relativeto19 = jumpHit2.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity;
                                            rpHit0Relativeto20 = jumpHit2.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - jumpHit2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit0Var592 = false;
                                }
                                if (rpHit0Var592) {
                                    var rpHit0Var595: Float;
                                    if (jumpHit2.relativeTo == null) {
                                        rpHit0Var595 = jumpHit2.y;
                                    } else {
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto21: Entity;
                                            rpHit0Relativeto21 = jumpHit2.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity;
                                            rpHit0Relativeto22 = jumpHit2.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    var109 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + jumpHit2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var109 = false;
                                }
                            }
                        }
                    } else {
                        var109 = false;
                    }
                } else {
                    var109 = false;
                }
                var var739: Bool;
                if (var109) {
                    var cd4: tool.Cooldown = this.cd;
                    var739 = !cd4._hasSetF(1728053248 | (e1.__uid & 2097151), 2.0 * this.cd.baseFps, false);
                } else {
                    var739 = false;
                }
                if (var739 && !super.moveBlocked()) {
                    var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos = super.getOldSkillInfos("jump");
                    var power3: Dynamic = oldSkillInfos.power;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, e1);
                    if (a.isSuccess()) {
                        var dir2: Int = this.dir;
                        var dir3: Float = dir2;
                        var31 = 0.6;
                        e1.bump(dir3 * var31, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.stopJumping();
                            super.get_mvWalk().cancelJump();
                            var dir4: Int = this.dir;
                            var dir5: Float = dir4;
                            var31 = 0.03;
                            e1.bump(dir5 * var31, 0.0, null);
                        }
                    }
                }
            }
        }
        var var806: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        var var820: Bool;
        if (var806 && !super.isUnconscious() && this.affects[23].length <= 0 && this.aTarget != null) {
                var aTarget2: Entity = this.aTarget;
                var820 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var820 = false;
        }
        var var840: Bool;
        if (var820 && Std.is(this.aTarget, en.Hero) && (cast this.aTarget : en.Hero).isChargingSkill()) {
            var aTarget3: Entity = this.aTarget;
            var dir6: Int = this.dir;
            var var827: Int;
            if (aTarget3 == null) { var827 = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0) { var827 = -1; } else { var827 = 1; }
            var840 = dir6 == var827;
        } else {
            var840 = false;
        }
        var var63: Bool;
        if (var840 && this.swapSkill.isReady() && !this.cd.fastCheck.exists(1226833920) && !this.cd.fastCheck.exists(-2021654528) && !this.cd.fastCheck.exists(1939865600)) {
            var aTarget4: Entity = this.aTarget;
            var var856: Float;
            if (aTarget4 == null) {
                var856 = 99999.0;
            } else {
                var var858: Float;
                if (aTarget4 == null) {
                    var858 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var var868: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var var881: Float = this.cy + this.yr - rpHalf * this.hei - (aTarget4.cy + aTarget4.yr - rpHalf * aTarget4.hei);
                    var858 = var868 * var868 + var881 * var881;
                }
                var856 = Math.sqrt(var858);
            }
            var63 = var856 <= cast(super.getOldSkillInfos("swap").props.triggerDistance, Float);
        } else {
            var63 = false;
        }
        var var66: Bool;
        if (var63) {
            var var893: Float = this.cy - this.aTarget.cy;
            var66 = (var893 < 0.0 ? -var893 : var893) <= 2.0;
        } else {
            var66 = false;
        }
        if (var66) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
            var aTarget5: Entity = this.aTarget;
            var aTarget6: Entity = this.aTarget;
            var var900: Int;
            if (aTarget6 == null) { var900 = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0) { var900 = -1; } else { var900 = 1; }
            var var914: Float;
            if (aTarget5.get_pf() == null) {
                var914 = 0.0;
            } else {
                var var918: Float = aTarget5.cx + aTarget5.xr;
                var var921: Int;
                if (var900 == -1) {
                    var921 = aTarget5.get_pf().left;
                } else {
                    var pf: Platform = aTarget5.get_pf();
                    var921 = pf.left + pf.wid - 1 + 1;
                }
                var var930: Float = var918 - var921;
                var914 = (var930 < 0.0 ? -var930 : var930);
            }
            if (var914 >= 2.0) {
                this.stopEverything();
                var aTarget7: Entity = this.aTarget;
                var aTargetCx: Float = this.aTarget.cx;
                var var937: Int;
                if (aTarget7 == null) { var937 = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0) { var937 = -1; } else { var937 = 1; }
                this.swapSkill.prepare(Std.int(aTargetCx + var937 * cast(inf.props.distance, Float)));
                var cd5: tool.Cooldown = this.cd;
                cd5._setF(1939865600, 1.2 * this.cd.baseFps, false);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AggressiveZombie.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.AggressiveZombie.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var oldDir2: Int = this.oldDir;
        if (oldDir2 >= 0 && oldDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = oldDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), oldDir2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("oldDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AggressiveZombie.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastFrame = -1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.oldDir = var8;
    }
}
