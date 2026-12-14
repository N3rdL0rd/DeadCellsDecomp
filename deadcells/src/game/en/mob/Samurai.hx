// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class Samurai extends en.Mob {
    public static var __eclids: Array<Int> = [18133, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Samurai);

    public var stanceInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var isSlashing: Bool;
    public var bulletProtec: en.Bullet;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Samurai", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 18.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Samurai {
        var e: en.mob.Samurai = new en.mob.Samurai(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Samurai0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("loadParry", 15, null, () -> this.affects[6].length > 0, true, null);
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
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var29: Array<String> = ["loadAtkA"];
        var var118_src = ["idle", "walk", "atkA"];
        for (var118 in var118_src) {
            for (var121 in var29) {
                anim.registerTransition(var118, var121, "idleLoadAtkA", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var initSlash: ((String, String) -> (Void -> Void)) = function(id: String, followUp: String): (Void -> Void) {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.canUse = function(): Bool {
        if (this.aTarget != null && this.aTarget.get_pf() == this.get_pf()) {
            return !this.moveBlocked();
        }
        return false;
        };
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var radius2: Float = inf.radius;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int(radius2) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 56831, 1.0, 1.0, 0.5);
        return;
        };
        atk.dynOnAnnounce = () -> {
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var radius2: Float = inf.radius;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int(radius2) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16768256, 1.0, 1.0, 0.5);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
        };
        var var19: (Void -> Void) = () -> {
        var var124: Float;
        var var138: Int;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var45: Bool;
        var var44: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var172: en.mob.Samurai;
        var e1Cx2: Int;
        var var175: Int;
        var e1Cy2: Int;
        var sightCheckCase2: Bool;
        var var179: en.mob.Samurai;
        var e1Cx3: Int;
        var var182: Int;
        var e1Cy3: Int;
        var var187: Bool;
        var var188: Bool;
        var var189: en.mob.Samurai;
        var cx2: Int;
        var cx3: Float;
        var var192: en.mob.Samurai;
        var xr2: Float;
        var var198: Int;
        var var199: en.mob.Samurai;
        var cy2: Int;
        var cy3: Float;
        var var202: en.mob.Samurai;
        var yr2: Float;
        var var205: Float;
        var var206: en.mob.Samurai;
        var hei2: Float;
        var var212: Int;
        var e1Cx4: Int;
        var e1Cx5: Float;
        var e1Xr: Float;
        var var221: Int;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var var226: Float;
        var e1Hei: Float;
        var var232: Int;
        var var233: Int;
        var var57: Int;
        var var58: Int;
        var var59: Int;
        var var235: LevelMap;
        var wid3: Int;
        var var254: Bool;
        var wid5: Int;
        var var48: LevelMap;
        var var65: Bool;
        var var321: LevelMap;
        var var323: Int;
        var wid6: Int;
        var var326: Int;
        var var68: Bool;
        var fastSpots2: Array<Dynamic>;
        var var69: SpotFlags;
        var var331: Int;
        var var337: LevelMap;
        var wid7: Int;
        var var359: Bool;
        var wid8: Int;
        var var63: LevelMap;
        var var72: Bool;
        var var428: LevelMap;
        var var430: Int;
        var wid9: Int;
        var var433: Int;
        var var73: Bool;
        var fastSpots3: Array<Dynamic>;
        var var438: SpotFlags;
        var var442: Int;
        var var447: Bool;
        var var450: Int;
        var var451: Int;
        var var453: Int;
        var var455: Int;
        var var456: Bool;
        var var457: Int;
        var var458: Int;
        var var459: Int;
        var var460: Int;
        var var462: Int;
        var var466: Int;
        var var77: Int;
        var var78: Int;
        var var467: Bool;
        var var80: Int;
        var var470: LevelMap;
        var wid4: Int;
        var var489: Bool;
        var wid10: Int;
        var var503: LevelMap;
        var var86: Bool;
        var var557: LevelMap;
        var var559: Int;
        var wid11: Int;
        var var562: Int;
        var var88: Bool;
        var fastSpots4: Array<Dynamic>;
        var var567: SpotFlags;
        var var571: Int;
        var var577: Int;
        var var583: Int;
        var var586: LevelMap;
        var wid12: Int;
        var var608: Bool;
        var wid13: Int;
        var var622: LevelMap;
        var var677: Bool;
        var var679: LevelMap;
        var var681: Int;
        var wid14: Int;
        var var684: Int;
        var var687: Bool;
        var fastSpots5: Array<Dynamic>;
        var var690: SpotFlags;
        var var694: Int;
        var var700: Int;
        var var704: Int;
        var var705: Int;
        var var706: Int;
        var var707: Int;
        var var89: ((Int, Int) -> Bool);
        var var713: Int;
        var var714: Int;
        var var716: Int;
        var var718: Int;
        var var719: Bool;
        var var720: Int;
        var var721: Int;
        var var722: Int;
        var var723: Int;
        var var727: Int;
        var var731: Int;
        var var732: Int;
        var var733: Int;
        var var734: Bool;
        var var737: Int;
        var var741: Int;
        var var747: Int;
        var var751: Int;
        var var758: en.mob.Samurai;
        var var759: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var power3: Dynamic;
        var a: tool.atk.AttackData;
        var var800: Int;
        var var881: Int;
        var var893: Float;
        var var897: Float;
        var var903: Float;
        var var907: Int;
        var pf3: Platform;
        var var917: Float;
        var var929: en.mob.Samurai;
        var var930: pr.Level;
        var fx3: Fx;
        var var932: en.mob.Samurai;
        var var935: en.mob.Samurai;
        var dir5: Int;
        var var948: Int;
        var var954: Float;
        var var965: Bool;
        var cdInst: tool.Cooldown.CdInst;
        this.isSlashing = true;
        var fx2: Fx = this._level.fx;
        var castSpeed: Float = atk.getCastSpeed();
        fx2.playWeaponFx(this, "fxSaberA", castSpeed, null, null, null);
        this._level.fx.dash(this, this.dir, 7628951);
        tool.OnionSkin.fromEntity(this, null, 2654423, cast 1, false);
        var dir2: Int = this.dir;
        if (dir2 == -1) {
            var124 = this.cx - inf.radius;
        } else {
            var124 = this.cx + inf.radius;
        }
        var x: Int = Std.int(var124);
        if (this.get_pf() != null) {
            var var31: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            var dir3: Int = this.dir;
            if (dir3 == -1) {
                var138 = pf.left;
            } else {
                var138 = pf.left + pf.wid - 1;
            }
            x = var31(var138, x);
        }
        var res: HitResult = HitResult.Miss;
        if (this._team == null) {
            e = null;
        } else {
            var var146: tool.Team = this._team;
            e = var146.opponentsIterator.reset(var146);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (atk.getTouchingAreaFor(e1) != null) {
                var var40: Entity = this;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var45 = false;
                } else {
                    if (this._level == null) {
                        var44 = null;
                    } else {
                        var44 = this._level.map;
                    }
                    e1Cx = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var44.wid && e1Cy >= 0 && e1Cy < var44.hei) {
                        wid2 = var44.wid;
                        var45 = var44.collisions[e1Cx + e1Cy * var44.wid] & 1 != 0;
                    } else {
                        var45 = true;
                    }
                }
                if (var45) {
                    var172 = this;
                    e1Cx2 = e1.cx;
                    var175 = e1.cx - 1;
                    e1Cy2 = e1.cy;
                    sightCheckCase2 = var172.sightCheckCase(var175, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var179 = this;
                        e1Cx3 = e1.cx;
                        var182 = e1.cx + 1;
                        e1Cy3 = e1.cy;
                        var187 = var179.sightCheckCase(var182, e1.cy, false, null);
                    } else {
                        var187 = true;
                    }
                    var188 = var187;
                } else {
                    var189 = this;
                    cx2 = var189.cx;
                    cx3 = var189.cx;
                    var192 = this;
                    xr2 = var192.xr;
                    var198 = Std.int((cx3 + var192.xr) * 24.0 / 24.0);
                    var199 = this;
                    cy2 = var199.cy;
                    cy3 = var199.cy;
                    var202 = this;
                    yr2 = var202.yr;
                    var205 = (cy3 + var202.yr) * 24.0;
                    var206 = this;
                    hei2 = var206.hei;
                    var212 = Std.int((var205 - var206.hei * 0.5) / 24.0);
                    e1Cx4 = e1.cx;
                    e1Cx5 = e1.cx;
                    e1Xr = e1.xr;
                    var221 = Std.int((e1Cx5 + e1.xr) * 24.0 / 24.0);
                    e1Cy4 = e1.cy;
                    e1Cy5 = e1.cy;
                    e1Yr = e1.yr;
                    var226 = (e1Cy5 + e1.yr) * 24.0;
                    e1Hei = e1.hei;
                    var232 = Std.int((var226 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var233 = var198;
                        var57 = var212;
                        var58 = var221;
                        var59 = var232;
                        if (var40._level == null) {
                            var235 = null;
                        } else {
                            var235 = var40._level.map;
                        }
                        if (var198 >= 0 && var198 < var235.wid && var212 >= 0 && var212 < var235.hei) {
                            if (var198 >= 0 && var198 < var235.wid && var212 >= 0 && var212 < var235.hei) {
                                wid3 = var235.wid;
                                var254 = var235.collisions[var198 + var212 * var235.wid] & 1 != 0;
                            } else {
                                var254 = true;
                            }
                            if (var254) {
                                wid5 = var235.wid;
                                if (var235.collisions[var198 + var212 * var235.wid] & 4 == 0) {
                                    if (false) {
                                        if (var40._level == null) {
                                            var48 = null;
                                        } else {
                                            var48 = var40._level.map;
                                        }
                                        if (var198 >= 0 && var198 < var48.wid && var212 >= 0 && var212 < var48.hei) {
                                            if (var48.collisions[var198 + var212 * var48.wid] & 8 != 0) {
                                                if (var198 < 0 || var198 >= var48.wid || var212 + 1 < 0 || var212 + 1 >= var48.hei || var48.collisions[var198 + (var212 + 1) * var48.wid] & 1 != 0) {
                                                    var65 = var198 >= 0 && var198 < var48.wid && var212 - 1 >= 0 && var212 - 1 < var48.hei && var48.collisions[var198 + (var212 - 1) * var48.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                var65 = true;
                            }
                        } else {
                            if (false) {
                                if (var40._level == null) {
                                    var48 = null;
                                } else {
                                    var48 = var40._level.map;
                                }
                                if (var198 >= 0 && var198 < var48.wid && var212 >= 0 && var212 < var48.hei) {
                                    if (var48.collisions[var198 + var212 * var48.wid] & 8 != 0) {
                                        if (var198 < 0 || var198 >= var48.wid || var212 + 1 < 0 || var212 + 1 >= var48.hei || var48.collisions[var198 + (var212 + 1) * var48.wid] & 1 != 0) {
                                            var65 = var198 >= 0 && var198 < var48.wid && var212 - 1 >= 0 && var212 - 1 < var48.hei && var48.collisions[var198 + (var212 - 1) * var48.wid] & 512 != 0;
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            } else {
                                var65 = false;
                            }
                        }
                        if (!var65) {
                            if (var40._level == null) {
                                var321 = null;
                            } else {
                                var321 = var40._level.map;
                            }
                            var323 = cast(null, Int);
                            wid6 = var321.wid;
                            var326 = var198 + var212 * var321.wid;
                            if (var326 >= var321.fastSpots.length) {
                                var68 = false;
                            } else {
                                fastSpots2 = var321.fastSpots;
                                var69 = var321.fastSpots[var326];
                                if (var69 != null) {
                                    if (var323 > 31) {
                                        var331 = var69.high;
                                    } else {
                                        var331 = var69.low;
                                    }
                                    var68 = var331 & 1 << var323 != 0;
                                } else {
                                    var68 = false;
                                }
                            }
                        } else {
                            var68 = true;
                        }
                        if (var68) {
                            if (var40._level == null) {
                                var337 = null;
                            } else {
                                var337 = var40._level.map;
                            }
                            if (var221 >= 0 && var221 < var337.wid && var232 >= 0 && var232 < var337.hei) {
                                if (var221 >= 0 && var221 < var337.wid && var232 >= 0 && var232 < var337.hei) {
                                    wid7 = var337.wid;
                                    var359 = var337.collisions[var221 + var232 * var337.wid] & 1 != 0;
                                } else {
                                    var359 = true;
                                }
                                if (var359) {
                                    wid8 = var337.wid;
                                    if (var337.collisions[var221 + var232 * var337.wid] & 4 == 0) {
                                        if (false) {
                                            if (var40._level == null) {
                                                var63 = null;
                                            } else {
                                                var63 = var40._level.map;
                                            }
                                            if (var221 >= 0 && var221 < var63.wid && var232 >= 0 && var232 < var63.hei) {
                                                if (var63.collisions[var221 + var232 * var63.wid] & 8 != 0) {
                                                    if (var221 < 0 || var221 >= var63.wid || var232 + 1 < 0 || var232 + 1 >= var63.hei || var63.collisions[var221 + (var232 + 1) * var63.wid] & 1 != 0) {
                                                        var72 = var221 >= 0 && var221 < var63.wid && var232 - 1 >= 0 && var232 - 1 < var63.hei && var63.collisions[var221 + (var232 - 1) * var63.wid] & 512 != 0;
                                                    } else {
                                                        var72 = true;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    } else {
                                        var72 = true;
                                    }
                                } else {
                                    var72 = true;
                                }
                            } else {
                                if (false) {
                                    if (var40._level == null) {
                                        var63 = null;
                                    } else {
                                        var63 = var40._level.map;
                                    }
                                    if (var221 >= 0 && var221 < var63.wid && var232 >= 0 && var232 < var63.hei) {
                                        if (var63.collisions[var221 + var232 * var63.wid] & 8 != 0) {
                                            if (var221 < 0 || var221 >= var63.wid || var232 + 1 < 0 || var232 + 1 >= var63.hei || var63.collisions[var221 + (var232 + 1) * var63.wid] & 1 != 0) {
                                                var72 = var221 >= 0 && var221 < var63.wid && var232 - 1 >= 0 && var232 - 1 < var63.hei && var63.collisions[var221 + (var232 - 1) * var63.wid] & 512 != 0;
                                            } else {
                                                var72 = true;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    } else {
                                        var72 = false;
                                    }
                                } else {
                                    var72 = false;
                                }
                            }
                            if (!var72) {
                                if (var40._level == null) {
                                    var428 = null;
                                } else {
                                    var428 = var40._level.map;
                                }
                                var430 = cast(null, Int);
                                wid9 = var428.wid;
                                var433 = var221 + var232 * var428.wid;
                                if (var433 >= var428.fastSpots.length) {
                                    var73 = false;
                                } else {
                                    fastSpots3 = var428.fastSpots;
                                    var438 = var428.fastSpots[var433];
                                    if (var438 != null) {
                                        if (var430 > 31) {
                                            var442 = var438.high;
                                        } else {
                                            var442 = var438.low;
                                        }
                                        var73 = var442 & 1 << var430 != 0;
                                    } else {
                                        var73 = false;
                                    }
                                }
                            } else {
                                var73 = true;
                            }
                            var447 = !var73;
                        } else {
                            var447 = true;
                        }
                        if (var447) {
                            var188 = false;
                        } else {
                            var450 = var232 - var212;
                            var451 = var221 - var198;
                            var453 = (var450 < 0 ? -var450 : var450);
                            var455 = (var451 < 0 ? -var451 : var451);
                            var456 = var453 > var455;
                            if (var453 > var455) {
                                var233 = var212;
                                var57 = var198;
                                var58 = var232;
                                var59 = var221;
                            }
                            if (var58 < var233) {
                                var457 = var233;
                                var233 = var58;
                                var58 = var457;
                                var458 = var57;
                                var57 = var59;
                                var59 = var458;
                            }
                            var459 = var58 - var233;
                            var460 = var59 - var57;
                            var462 = Math.floor((var59 - var57 < 0 ? -var460 : var460));
                            var466 = Math.floor(var459 / 2.0);
                            var77 = var57;
                            var78 = (var57 < var59 ? 1 : -1);
                            var467 = true;
                            if (var456) {
                                var80 = var58 + 1;
                                for (var468 in var233...var80) {
                                    if (var40._level == null) {
                                        var470 = null;
                                    } else {
                                        var470 = var40._level.map;
                                    }
                                    if (var77 >= 0 && var77 < var470.wid && var468 >= 0 && var468 < var470.hei) {
                                        if (var77 >= 0 && var77 < var470.wid && var468 >= 0 && var468 < var470.hei) {
                                            wid4 = var470.wid;
                                            var489 = var470.collisions[var77 + var468 * var470.wid] & 1 != 0;
                                        } else {
                                            var489 = true;
                                        }
                                        if (var489) {
                                            wid10 = var470.wid;
                                            if (var470.collisions[var77 + var468 * var470.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var40._level == null) {
                                                        var503 = null;
                                                    } else {
                                                        var503 = var40._level.map;
                                                    }
                                                    if (var77 >= 0 && var77 < var503.wid && var468 >= 0 && var468 < var503.hei) {
                                                        if (var503.collisions[var77 + var468 * var503.wid] & 8 != 0) {
                                                            if (var77 < 0 || var77 >= var503.wid || var468 + 1 < 0 || var468 + 1 >= var503.hei || var503.collisions[var77 + (var468 + 1) * var503.wid] & 1 != 0) {
                                                                var86 = var77 >= 0 && var77 < var503.wid && var468 - 1 >= 0 && var468 - 1 < var503.hei && var503.collisions[var77 + (var468 - 1) * var503.wid] & 512 != 0;
                                                            } else {
                                                                var86 = true;
                                                            }
                                                        } else {
                                                            var86 = false;
                                                        }
                                                    } else {
                                                        var86 = false;
                                                    }
                                                } else {
                                                    var86 = false;
                                                }
                                            } else {
                                                var86 = true;
                                            }
                                        } else {
                                            var86 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var40._level == null) {
                                                var503 = null;
                                            } else {
                                                var503 = var40._level.map;
                                            }
                                            if (var77 >= 0 && var77 < var503.wid && var468 >= 0 && var468 < var503.hei) {
                                                if (var503.collisions[var77 + var468 * var503.wid] & 8 != 0) {
                                                    if (var77 < 0 || var77 >= var503.wid || var468 + 1 < 0 || var468 + 1 >= var503.hei || var503.collisions[var77 + (var468 + 1) * var503.wid] & 1 != 0) {
                                                        var86 = var77 >= 0 && var77 < var503.wid && var468 - 1 >= 0 && var468 - 1 < var503.hei && var503.collisions[var77 + (var468 - 1) * var503.wid] & 512 != 0;
                                                    } else {
                                                        var86 = true;
                                                    }
                                                } else {
                                                    var86 = false;
                                                }
                                            } else {
                                                var86 = false;
                                            }
                                        } else {
                                            var86 = false;
                                        }
                                    }
                                    if (!var86) {
                                        if (var40._level == null) {
                                            var557 = null;
                                        } else {
                                            var557 = var40._level.map;
                                        }
                                        var559 = cast(null, Int);
                                        wid11 = var557.wid;
                                        var562 = var77 + var468 * var557.wid;
                                        if (var562 >= var557.fastSpots.length) {
                                            var88 = false;
                                        } else {
                                            fastSpots4 = var557.fastSpots;
                                            var567 = var557.fastSpots[var562];
                                            if (var567 != null) {
                                                if (var559 > 31) {
                                                    var571 = var567.high;
                                                } else {
                                                    var571 = var567.low;
                                                }
                                                var88 = var571 & 1 << var559 != 0;
                                            } else {
                                                var88 = false;
                                            }
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                    if (!var88) {
                                        var467 = false;
                                        break;
                                    }
                                    var577 = var466 - var462;
                                    var466 = var577;
                                    if (var577 < 0) {
                                        var77 += var78;
                                        var466 += var459;
                                    }
                                }
                            } else {
                                var583 = var58 + 1;
                                for (var584 in var233...var583) {
                                    if (var40._level == null) {
                                        var586 = null;
                                    } else {
                                        var586 = var40._level.map;
                                    }
                                    if (var584 >= 0 && var584 < var586.wid && var77 >= 0 && var77 < var586.hei) {
                                        if (var584 >= 0 && var584 < var586.wid && var77 >= 0 && var77 < var586.hei) {
                                            wid12 = var586.wid;
                                            var608 = var586.collisions[var584 + var77 * var586.wid] & 1 != 0;
                                        } else {
                                            var608 = true;
                                        }
                                        if (var608) {
                                            wid13 = var586.wid;
                                            if (var586.collisions[var584 + var77 * var586.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var40._level == null) {
                                                        var622 = null;
                                                    } else {
                                                        var622 = var40._level.map;
                                                    }
                                                    if (var584 >= 0 && var584 < var622.wid && var77 >= 0 && var77 < var622.hei) {
                                                        if (var622.collisions[var584 + var77 * var622.wid] & 8 != 0) {
                                                            if (var584 < 0 || var584 >= var622.wid || var77 + 1 < 0 || var77 + 1 >= var622.hei || var622.collisions[var584 + (var77 + 1) * var622.wid] & 1 != 0) {
                                                                var677 = var584 >= 0 && var584 < var622.wid && var77 - 1 >= 0 && var77 - 1 < var622.hei && var622.collisions[var584 + (var77 - 1) * var622.wid] & 512 != 0;
                                                            } else {
                                                                var677 = true;
                                                            }
                                                        } else {
                                                            var677 = false;
                                                        }
                                                    } else {
                                                        var677 = false;
                                                    }
                                                } else {
                                                    var677 = false;
                                                }
                                            } else {
                                                var677 = true;
                                            }
                                        } else {
                                            var677 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var40._level == null) {
                                                var622 = null;
                                            } else {
                                                var622 = var40._level.map;
                                            }
                                            if (var584 >= 0 && var584 < var622.wid && var77 >= 0 && var77 < var622.hei) {
                                                if (var622.collisions[var584 + var77 * var622.wid] & 8 != 0) {
                                                    if (var584 < 0 || var584 >= var622.wid || var77 + 1 < 0 || var77 + 1 >= var622.hei || var622.collisions[var584 + (var77 + 1) * var622.wid] & 1 != 0) {
                                                        var677 = var584 >= 0 && var584 < var622.wid && var77 - 1 >= 0 && var77 - 1 < var622.hei && var622.collisions[var584 + (var77 - 1) * var622.wid] & 512 != 0;
                                                    } else {
                                                        var677 = true;
                                                    }
                                                } else {
                                                    var677 = false;
                                                }
                                            } else {
                                                var677 = false;
                                            }
                                        } else {
                                            var677 = false;
                                        }
                                    }
                                    if (!var677) {
                                        if (var40._level == null) {
                                            var679 = null;
                                        } else {
                                            var679 = var40._level.map;
                                        }
                                        var681 = cast(null, Int);
                                        wid14 = var679.wid;
                                        var684 = var584 + var77 * var679.wid;
                                        if (var684 >= var679.fastSpots.length) {
                                            var687 = false;
                                        } else {
                                            fastSpots5 = var679.fastSpots;
                                            var690 = var679.fastSpots[var684];
                                            if (var690 != null) {
                                                if (var681 > 31) {
                                                    var694 = var690.high;
                                                } else {
                                                    var694 = var690.low;
                                                }
                                                var687 = var694 & 1 << var681 != 0;
                                            } else {
                                                var687 = false;
                                            }
                                        }
                                    } else {
                                        var687 = true;
                                    }
                                    if (!var687) {
                                        var467 = false;
                                        break;
                                    }
                                    var700 = var466 - var462;
                                    var466 = var700;
                                    if (var700 < 0) {
                                        var77 += var78;
                                        var466 += var459;
                                    }
                                }
                            }
                            var188 = var467;
                        }
                    } else {
                        var704 = var198;
                        var705 = var212;
                        var706 = var221;
                        var707 = var232;
                        if (false) {
                            var89 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var89 = this.isPositionEmpty;
                        }
                        if (var89(var198, var212) && var89(var221, var232)) {
                            var713 = var232 - var212;
                            var714 = var221 - var198;
                            var716 = (var713 < 0 ? -var713 : var713);
                            var718 = (var714 < 0 ? -var714 : var714);
                            var719 = var716 > var718;
                            if (var716 > var718) {
                                var704 = var212;
                                var705 = var198;
                                var706 = var232;
                                var707 = var221;
                            }
                            if (var706 < var704) {
                                var720 = var704;
                                var704 = var706;
                                var706 = var720;
                                var721 = var705;
                                var705 = var707;
                                var707 = var721;
                            }
                            var722 = var706 - var704;
                            var723 = var707 - var705;
                            var727 = Math.floor((var707 - var705 < 0 ? -var723 : var723));
                            var731 = Math.floor(var722 / 2.0);
                            var732 = var705;
                            var733 = (var705 < var707 ? 1 : -1);
                            var734 = true;
                            if (var719) {
                                var737 = var706 + 1;
                                for (var738 in var704...var737) {
                                    if (!var89(var732, var738)) {
                                        var734 = false;
                                        break;
                                    }
                                    var741 = var731 - var727;
                                    var731 = var741;
                                    if (var741 < 0) {
                                        var732 += var733;
                                        var731 += var722;
                                    }
                                }
                            } else {
                                var747 = var706 + 1;
                                for (var748 in var704...var747) {
                                    if (!var89(var748, var732)) {
                                        var734 = false;
                                        break;
                                    }
                                    var751 = var731 - var727;
                                    var731 = var751;
                                    if (var751 < 0) {
                                        var732 += var733;
                                        var731 += var722;
                                    }
                                }
                            }
                            var188 = var734;
                        } else {
                            var188 = false;
                        }
                    }
                }
            } else {
                var188 = false;
            }
            if (var188) {
                if (this.isTargetReachable(x, e1)) {
                    var758 = this;
                    var759 = inf;
                    power3 = var759.power;
                    a = tool.atk.AttackUtils.createFromMobAndHit(var758, var759.power, null, e1);
                    if (Std.is(e1, en.Hero)) {
                        res = a.hitResult;
                    }
                }
            }
        }
        var dis: Int = Std.int(cast(inf.props.distance, Float));
        switch (res) {
            case Normal, Critical:
                x = this.aTarget.cx + this.dir * dis;
            case Partial, Block:
                x = this.aTarget.cx - this.dir;
            default:
                var var769: Float = inf.radius - dis;
                x = this.cx + this.dir * Std.int(var769);
        }
        if (this.get_pf() != null) {
            var var794: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf2: Platform = this.get_pf();
            var dir4: Int = this.dir;
            if (dir4 == -1) {
                var800 = pf2.left;
            } else {
                var800 = pf2.left + pf2.wid - 1;
            }
            x = var794(var800, x);
        }
        var oldX: Int = this.cx;
        this.setPosCase(x, this.cy, null, null);
        this._level.fx.tailLineFree((oldX + this.dir * 2 + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14483456, 1.0, 2.0, 1.0);
        if (res != HitResult.Block && res != HitResult.Partial) {
            var var874: Float = this.dir * 0.4;
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var881 = (var874 > 0.0 ? 1 : -1);
                var893 = 0.5 + (this.dx + this.bdx + (var874 < 0.0 ? -var874 : var874)) * 5.0;
                if (this.get_pf() == null) {
                    var897 = 0.0;
                } else {
                    var903 = this.cx + this.xr;
                    if (var881 == -1) {
                        var907 = this.get_pf().left;
                    } else {
                        pf3 = this.get_pf();
                        var907 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var917 = var903 - var907;
                    var897 = (var917 < 0.0 ? -var917 : var917);
                }
                if (var893 < var897) {
                    this.bump(var874, 0.0, true);
                }
            }
        }
        var var925: Int = this.cx - oldX;
        var dist: Int = (var925 < 0 ? -var925 : var925);
        var count: Int = 2;
        var var928: Int = dist * count;
        for (dx in 0...var928) {
            var929 = this;
            var930 = var929._level;
            fx3 = var929._level.fx;
            var932 = this;
            var935 = this;
            dir5 = var935.dir;
            fx3.minimothGroundSparks(var932, 16477444, 6, dx * -var935.dir * 24 / count);
        }
        if (followUp != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var948 = this.dir;
            } else {
                var954 = this.cx + this.xr;
                var948 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var954 * 24.0 ? -1 : 1);
            }
            var965 = var948 != this.dir;
        } else {
            var965 = false;
        }
        if (var965) {
            var cd2: tool.Cooldown = this.cd;
            var var976: Float = Math.ffloor(inf.lockAiAfter * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1937768448);
            if (get2 == null || var976 >= get2.frames || !false) {
                if (var976 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var976;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1937768448, var976);
                        cd2.fastCheck.set(1937768448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            var var1000: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var1000, true, null);
        }
        this.isSlashing = false;
        return;
        };
        atk.dynOnChargeComplete = var19;
        return var19;
    };
        initSlash("slash", "backSlash");
        initSlash("backSlash", null);
        this.stanceInf = super.getOldSkillInfos("defensiveStance");
    }

    public function isTargetReachable(x: Int, e: Entity): Bool {
        if (this.dir == 1) {
            return x >= e.cx && e.cx >= this.cx;
        }
        return e.cx >= x && e.cx <= this.cx;
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        var chargingSkill: OldSkill;
        var var81: Float;
        var var18: Bool;
        var var93: Float;
        var var20: Bool;
        var var101: Float;
        var var103: Int;
        var var117: Int;
        var bulletProtec2: en.Bullet;
        var var142: Int;
        var var156: Int;
        var var172: Bool;
        var anim2: AnimManager;
        var anim3: AnimManager;
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed && !super.aiLocked()) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0) {
                    chargingSkill = null;
                    for (s in this.oldSkills) {
                        if (s.chargeF > 0.0) {
                            chargingSkill = s;
                            break;
                        }
                    }
                    for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                        if (b.dir == ((this.cx + this.xr) * 24.0 < (b.cx + b.xr) * 24.0 ? -1 : 1)) {
                            var81 = b.cx + b.xr - (this.cx + this.xr);
                            var18 = (var81 < 0.0 ? -var81 : var81) <= this.stanceInf.radius;
                        } else {
                            var18 = false;
                        }
                        if (var18) {
                            var93 = b.cy + b.yr - (this.cy + this.yr);
                            var20 = (var93 < 0.0 ? -var93 : var93) <= cast(this.stanceInf.props.height, Float);
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (chargingSkill != null) {
                                if (chargingSkill.chargeF > 0.0) {
                                    var101 = chargingSkill.framesToSec(chargingSkill.chargeF);
                                } else {
                                    var101 = 0.0;
                                }
                                if (var101 > 0.32) {
                                    if (chargingSkill != null) {
                                        chargingSkill.interrupt();
                                    }
                                    this.bulletProtec = b;
                                    if (b == null) {
                                        var103 = this.dir;
                                    } else {
                                        var103 = ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                    }
                                    var117 = (var103 >= 0 ? 1 : -1);
                                    if (this.onDirChange != null && this.dir != var117) {
                                        this.onDirChange(var117);
                                    }
                                    this.dir = var117;
                                    this.spr.get_anim().stopWithStateAnims();
                                    super.setAffectS(6, this.stanceInf.coolDown, 0.0, null);
                                    super.lockAiS(this.stanceInf.coolDown);
                                    break;
                                }
                            } else {
                                if (chargingSkill != null) {
                                    chargingSkill.interrupt();
                                }
                                this.bulletProtec = b;
                                if (b == null) {
                                    var103 = this.dir;
                                } else {
                                    var103 = ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var117 = (var103 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var117) {
                                    this.onDirChange(var117);
                                }
                                this.dir = var117;
                                this.spr.get_anim().stopWithStateAnims();
                                super.setAffectS(6, this.stanceInf.coolDown, 0.0, null);
                                super.lockAiS(this.stanceInf.coolDown);
                                break;
                            }
                        }
                    }
                }
            }
        }
        if (this.affects[6].length > 0 && this.bulletProtec != null) {
            if (this.affects[8].length <= 0) {
                bulletProtec2 = this.bulletProtec;
                if (bulletProtec2 == null) {
                    var142 = this.dir;
                } else {
                    var142 = ((bulletProtec2.cx + bulletProtec2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var156 = (var142 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var156) {
                    this.onDirChange(var156);
                }
                this.dir = var156;
            }
        }
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            var172 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            var172 = false;
        }
        if (var172) {
            if (this.dx != 0.0) {
                anim2 = this.spr.get_anim();
                anim2.play("walk", null, null).loop(null);
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    anim2.stack[anim2.stack.length - 1].playDuration = 1.0;
                }
            } else {
                anim3 = this.spr.get_anim();
                anim3.play("idle", null, null).loop(null);
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    anim3.stack[anim3.stack.length - 1].playDuration = 1.0;
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        var var30: Float;
        var var34: Int;
        var var42: Float;
        var var44: Float;
        var var48: Float;
        var var50: Int;
        var pf: Platform;
        var var57: Float;
        super.onTouch(e);
        if (Std.is(e, en.Bullet)) {
            if (this.affects[6].length > 0) {
                var30 = -this.dir * 0.1;
                if (this.life > 0 && !this.destroyed) {
                    var34 = (var30 > 0.0 ? 1 : -1);
                    var42 = 0.5 + (this.dx + this.bdx + (var30 < 0.0 ? -var30 : var30)) * 5.0;
                    if (super.get_pf() == null) {
                        var44 = 0.0;
                    } else {
                        var48 = this.cx + this.xr;
                        if (var34 == -1) {
                            var50 = super.get_pf().left;
                        } else {
                            pf = super.get_pf();
                            var50 = pf.left + pf.wid - 1 + 1;
                        }
                        var57 = var48 - var50;
                        var44 = (var57 < 0.0 ? -var57 : var57);
                    }
                    if (var42 < var44) {
                        super.bump(var30, 0.0, true);
                    }
                }
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (this.life <= 0 && this.isSlashing && a.hasTag(13)) {
            super.setPosCase(this.aTarget.cx - this.dir, this.cy, null, null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var var5: Int;
        var var8: Bool;
        var var13: Bool;
        super.onCooldownEnd(k, subIndex);
        if (k == "turnAround" && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var5 = this.dir;
            } else {
                var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var8 = var5 == -this.dir;
        } else {
            var8 = false;
        }
        if (var8) {
            var aTarget3: Entity = this.aTarget;
            var var36: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
            var13 = (var36 < 0.0 ? -var36 : var36) <= super.getOldSkillInfos("backSlash").radius;
        } else {
            var13 = false;
        }
        if (var13) {
            var var43: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var43) {
                this.onDirChange(var43);
            }
            this.dir = var43;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Samurai.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Samurai.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.bulletProtec);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bulletProtec");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Bullet"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Samurai.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.bulletProtec = (cast __ctx.getRef(en.Bullet, en.Bullet.__clid) : en.Bullet);
    }
}
