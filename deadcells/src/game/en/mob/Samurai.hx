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
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Samurai {
        var e: en.mob.Samurai = new en.mob.Samurai(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [18133, 32068, 38538];
    public var stanceInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var isSlashing: Bool;
    public var bulletProtec: en.Bullet;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Samurai", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 18.0;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Samurai);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Samurai0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("loadParry", 15, null, () -> this.affects[6].length > 0);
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
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var118_src = ["idle", "walk", "atkA"];
        var var29: Array<String> = ["loadAtkA"];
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
        atk.playChargeSfx(null, null);
        var lineX1: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var lineX2: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(lineX1, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lineX2, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 56831, 1.0, 1.0, 0.5);
        return;
        };
        atk.dynOnAnnounce = function(): Void {
        var lineX1: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var lineX2: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(lineX1, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lineX2, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16768256, 1.0, 1.0, 0.5);
        };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        return;
        };
        var var19: (Void -> Void) = function(): Void {
        var e: tool.Team.TeamIterator;
        var var45: Bool;
        var var44: LevelMap;
        var var188: Bool;
        var var235: LevelMap;
        var var254: Bool;
        var var48: LevelMap;
        var var65: Bool;
        var var321: LevelMap;
        var var68: Bool;
        var var331: Int;
        var var337: LevelMap;
        var var359: Bool;
        var var63: LevelMap;
        var var72: Bool;
        var var428: LevelMap;
        var var73: Bool;
        var var442: Int;
        var var447: Bool;
        var var470: LevelMap;
        var var489: Bool;
        var var503: LevelMap;
        var var86: Bool;
        var var557: LevelMap;
        var var88: Bool;
        var var571: Int;
        var var586: LevelMap;
        var var608: Bool;
        var var622: LevelMap;
        var var677: Bool;
        var var679: LevelMap;
        var var687: Bool;
        var var694: Int;
        var var89: ((Int, Int) -> Bool);
        var var759: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var897: Float;
        var var907: Int;
        var var954: Float;
        var var965: Bool;
        this.isSlashing = true;
        this._level.fx.playWeaponFx(this, "fxSaberA", (atk.getCastSpeed()), null, null, null);
        this._level.fx.dash(this, this.dir, 7628951);
        tool.OnionSkin.fromEntity(this, null, 2654423, 1, false);
        var x: Int = Std.int((this.dir == -1 ? this.cx - inf.radius : this.cx + inf.radius));
        if (this.get_pf() != null) {
            var var31: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = var31((this.dir == -1 ? pf.left : pf.left + pf.wid - 1), x);
        }
        var res: HitResult = HitResult.Miss;
        if (this._team == null) {
            e = null;
        } else {
            var var146: tool.Team = this._team;
            e = var146.opponentsIterator.reset(var146);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (atk.getTouchingAreaFor(e1) != null) {
                var rtFlag0:Bool = false;
                var rtLimit0:Null<Int> = null;
                var var40: Entity = this;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        var44 = null;
                    } else {
                        var44 = this._level.map;
                    }
                    var e1Cx: Int = e1.cx;
                    var e1Cy: Int = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var44.wid && e1Cy >= 0 && e1Cy < var44.hei) {
                        var45 = var44.collisions[e1Cx + e1Cy * var44.wid] & 1 != 0;
                    } else {
                        var45 = true;
                    }
                } else {
                    var45 = false;
                }
                if (var45) {
                    var188 = (!this.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) ? this.sightCheckCase((e1.cx + 1), e1.cy, (null : Null<Int>)) : true);
                } else {
                    var var198: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var cy3: Float = this.cy;
                    var var202: en.mob.Samurai = this;
                    var var205: Float = (cy3 + var202.yr) * 24.0;
                    var var206: en.mob.Samurai = this;
                    var var212: Int = Std.int((var205 - var206.hei * 0.5) / 24.0);
                    var e1Cx5: Float = e1.cx;
                    var var221: Int = Std.int((e1Cx5 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Float = e1.cy;
                    var var226: Float = (e1Cy5 + e1.yr) * 24.0;
                    var var232: Int = Std.int((var226 - e1.hei * 0.5) / 24.0);
                    if (rtLimit0 != null) {
                        var var233: Int = var198;
                        var var57: Int = var212;
                        var var58: Int = var221;
                        var var59: Int = var232;
                        if (var40._level == null) {
                            var235 = null;
                        } else {
                            var235 = var40._level.map;
                        }
                        var65 = var198 >= 0 && var198 < var235.wid && var212 >= 0 && var212 < var235.hei && (!var235.hasColl(var198, var212) || var235.collisions[var198 + var212 * var235.wid] & 4 != 0) || rtFlag0 && ({
                            var oneWayMap: LevelMap = (var40._level == null ? null : var40._level.map);
                            var198 >= 0 && var198 < oneWayMap.wid && var212 >= 0 && var212 < oneWayMap.hei && oneWayMap.collisions[var198 + var212 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(var198, var212 + 1) || ({ var probeY: Int = var212 - 1; var198 >= 0 && var198 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[var198 + probeY * oneWayMap.wid] & 512 != 0; }));
                        });
                        if (!var65) {
                            if (var40._level == null) {
                                var321 = null;
                            } else {
                                var321 = var40._level.map;
                            }
                            var var323: Int = cast(rtLimit0, Int);
                            var var326: Int = var198 + var212 * var321.wid;
                            if (var326 >= var321.fastSpots.length) {
                                var68 = false;
                            } else {
                                var var69: SpotFlags = var321.fastSpots[var326];
                                if (var69 != null && (var323 > 31 ? var69.high : var69.low) & 1 << var323 != 0) { var68 = true; } else { var68 = false; }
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
                            var72 = var221 >= 0 && var221 < var337.wid && var232 >= 0 && var232 < var337.hei && (!var337.hasColl(var221, var232) || var337.collisions[var221 + var232 * var337.wid] & 4 != 0) || rtFlag0 && ({
                                var oneWayMap: LevelMap = (var40._level == null ? null : var40._level.map);
                                var221 >= 0 && var221 < oneWayMap.wid && var232 >= 0 && var232 < oneWayMap.hei && oneWayMap.collisions[var221 + var232 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(var221, var232 + 1) || ({ var probeY: Int = var232 - 1; var221 >= 0 && var221 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[var221 + probeY * oneWayMap.wid] & 512 != 0; }));
                            });
                            if (!var72) {
                                if (var40._level == null) {
                                    var428 = null;
                                } else {
                                    var428 = var40._level.map;
                                }
                                var var430: Int = cast(rtLimit0, Int);
                                var var433: Int = var221 + var232 * var428.wid;
                                if (var433 >= var428.fastSpots.length) {
                                    var73 = false;
                                } else {
                                    var var438: SpotFlags = var428.fastSpots[var433];
                                    if (var438 != null && (var430 > 31 ? var438.high : var438.low) & 1 << var430 != 0) { var73 = true; } else { var73 = false; }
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
                            var var450: Int = var232 - var212;
                            var var451: Int = var221 - var198;
                            var var453: Int = (var450 < 0 ? -var450 : var450);
                            var var455: Int = (var451 < 0 ? -var451 : var451);
                            var var456: Bool = var453 > var455;
                            if (var456) {
                                var233 = var212;
                                var57 = var198;
                                var58 = var232;
                                var59 = var221;
                            }
                            if (var58 < var233) {
                                var var457: Int = var233;
                                var233 = var58;
                                var58 = var457;
                                var var458: Int = var57;
                                var57 = var59;
                                var59 = var458;
                            }
                            var var459: Int = var58 - var233;
                            var var460: Int = var59 - var57;
                            var var462: Int = Math.floor(((var460 < 0 ? -var460 : var460) : Int));
                            var var466: Int = Math.floor(var459 / 2.0);
                            var var77: Int = var57;
                            var var78: Int = (var57 < var59 ? 1 : -1);
                            var var467: Bool = true;
                            if (var456) {
                                for (var468 in var233...var58 + 1) {
                                    if (var40._level == null) {
                                        var470 = null;
                                    } else {
                                        var470 = var40._level.map;
                                    }
                                    var86 = var77 >= 0 && var77 < var470.wid && var468 >= 0 && var468 < var470.hei && (!var470.hasColl(var77, var468) || var470.collisions[var77 + var468 * var470.wid] & 4 != 0) || rtFlag0 && ({
                                        var oneWayMap: LevelMap = (var40._level == null ? null : var40._level.map);
                                        var77 >= 0 && var77 < oneWayMap.wid && var468 >= 0 && var468 < oneWayMap.hei && oneWayMap.collisions[var77 + var468 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(var77, var468 + 1) || ({ var probeY: Int = var468 - 1; var77 >= 0 && var77 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[var77 + probeY * oneWayMap.wid] & 512 != 0; }));
                                    });
                                    if (!var86) {
                                        if (var40._level == null) {
                                            var557 = null;
                                        } else {
                                            var557 = var40._level.map;
                                        }
                                        var var559: Int = cast(rtLimit0, Int);
                                        var var562: Int = var77 + var468 * var557.wid;
                                        if (var562 >= var557.fastSpots.length) {
                                            var88 = false;
                                        } else {
                                            var var567: SpotFlags = var557.fastSpots[var562];
                                            if (var567 != null && (var559 > 31 ? var567.high : var567.low) & 1 << var559 != 0) { var88 = true; } else { var88 = false; }
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                    if (!var88) {
                                        var467 = false;
                                        break;
                                    }
                                    var var577: Int = var466 - var462;
                                    var466 = var577;
                                    if (var577 < 0) {
                                        var77 += var78;
                                        var466 += var459;
                                    }
                                }
                            } else {
                                for (var584 in var233...var58 + 1) {
                                    if (var40._level == null) {
                                        var586 = null;
                                    } else {
                                        var586 = var40._level.map;
                                    }
                                    var677 = var584 >= 0 && var584 < var586.wid && var77 >= 0 && var77 < var586.hei && (!var586.hasColl(var584, var77) || var586.collisions[var584 + var77 * var586.wid] & 4 != 0) || rtFlag0 && ({
                                        var oneWayMap: LevelMap = (var40._level == null ? null : var40._level.map);
                                        var584 >= 0 && var584 < oneWayMap.wid && var77 >= 0 && var77 < oneWayMap.hei && oneWayMap.collisions[var584 + var77 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(var584, var77 + 1) || ({ var probeY: Int = var77 - 1; var584 >= 0 && var584 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[var584 + probeY * oneWayMap.wid] & 512 != 0; }));
                                    });
                                    if (!var677) {
                                        if (var40._level == null) {
                                            var679 = null;
                                        } else {
                                            var679 = var40._level.map;
                                        }
                                        var var681: Int = cast(rtLimit0, Int);
                                        var var684: Int = var584 + var77 * var679.wid;
                                        if (var684 >= var679.fastSpots.length) {
                                            var687 = false;
                                        } else {
                                            var var690: SpotFlags = var679.fastSpots[var684];
                                            if (var690 != null && (var681 > 31 ? var690.high : var690.low) & 1 << var681 != 0) { var687 = true; } else { var687 = false; }
                                        }
                                    } else {
                                        var687 = true;
                                    }
                                    if (!var687) {
                                        var467 = false;
                                        break;
                                    }
                                    var var700: Int = var466 - var462;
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
                        var var704: Int = var198;
                        var var705: Int = var212;
                        var var706: Int = var221;
                        var var707: Int = var232;
                        if (rtFlag0) {
                            var89 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var89 = this.isPositionEmpty;
                        }
                        if (var89(var198, var212) && var89(var221, var232)) {
                            var var713: Int = var232 - var212;
                            var var714: Int = var221 - var198;
                            var var716: Int = (var713 < 0 ? -var713 : var713);
                            var var718: Int = (var714 < 0 ? -var714 : var714);
                            var var719: Bool = var716 > var718;
                            if (var719) {
                                var704 = var212;
                                var705 = var198;
                                var706 = var232;
                                var707 = var221;
                            }
                            if (var706 < var704) {
                                var var720: Int = var704;
                                var704 = var706;
                                var706 = var720;
                                var var721: Int = var705;
                                var705 = var707;
                                var707 = var721;
                            }
                            var var722: Int = var706 - var704;
                            var var723: Int = var707 - var705;
                            var var727: Int = Math.floor(((var723 < 0 ? -var723 : var723) : Int));
                            var var731: Int = Math.floor(var722 / 2.0);
                            var var732: Int = var705;
                            var var733: Int = (var705 < var707 ? 1 : -1);
                            var var734: Bool = true;
                            if (var719) {
                                for (var738 in var704...var706 + 1) {
                                    if (!var89(var732, var738)) {
                                        var734 = false;
                                        break;
                                    }
                                    var var741: Int = var731 - var727;
                                    var731 = var741;
                                    if (var741 < 0) {
                                        var732 += var733;
                                        var731 += var722;
                                    }
                                }
                            } else {
                                for (var748 in var704...var706 + 1) {
                                    if (!var89(var748, var732)) {
                                        var734 = false;
                                        break;
                                    }
                                    var var751: Int = var731 - var727;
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
                    var var758: en.mob.Samurai = this;
                    var759 = inf;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(var758, var759.power, null, e1);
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
                x = this.cx + this.dir * Std.int((inf.radius - dis : Float));
        }
        if (this.get_pf() != null) {
            var var794: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf2: Platform = this.get_pf();
            x = var794((this.dir == -1 ? pf2.left : pf2.left + pf2.wid - 1), x);
        }
        var oldX: Int = this.cx;
        this.setPosCase(x, this.cy, null, null);
        this._level.fx.tailLineFree((oldX + this.dir * 2 + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14483456, 1.0, 2.0, 1.0);
        if (res != HitResult.Block && res != HitResult.Partial) {
            var var874: Float = this.dir * 0.4;
            if (this.life > 0 && !this.destroyed) {
                var var881: Int = (var874 > 0.0 ? 1 : -1);
                var var893: Float = 0.5 + (this.dx + this.bdx + (var874 < 0.0 ? -var874 : var874)) * 5.0;
                if (this.get_pf() == null) {
                    var897 = 0.0;
                } else {
                    var var903: Float = this.cx + this.xr;
                    if (var881 == -1) {
                        var907 = this.get_pf().left;
                    } else {
                        var pf3: Platform = this.get_pf();
                        var907 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var897 = hxd.Math.abs((var903 - var907 : Float));
                }
                if (var893 < var897) {
                    this.bump(var874, 0.0, true);
                }
            }
        }
        var var925: Int = this.cx - oldX;
        var dist: Int = (var925 < 0 ? -var925 : var925);
        var count: Int = 2;
        for (dx in 0...dist * count) {
            var fx3: Fx = this._level.fx;
            var var932: en.mob.Samurai = this;
            var var935: en.mob.Samurai = this;
            fx3.minimothGroundSparks(var932, 16477444, 6, dx * -var935.dir * 24 / count);
        }
        if (followUp != null) {
            var aTarget2: Entity = this.aTarget;
            var965 = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) != this.dir;
        } else {
            var965 = false;
        }
        if (var965) {
            this.cd._setF(1937768448, inf.lockAiAfter * this.cd.baseFps, false);
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            this.queueAttack((Std.downcast(oldSkill, tool.skill.OldMobSkill)), true, null);
        }
        this.isSlashing = false;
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
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed && !super.aiLocked()) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0) {
                    var chargingSkill: OldSkill;
                    chargingSkill = null;
                    for (s in this.oldSkills) {
                        if (s.chargeF > 0.0) {
                            chargingSkill = s;
                            break;
                        }
                    }
                    for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                        var var18: Bool;
                        if (b.dir == ((b.cx + b.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1)) {
                            var var81: Float;
                            var81 = b.cx + b.xr - (this.cx + this.xr);
                            var18 = (var81 < 0.0 ? -var81 : var81) <= this.stanceInf.radius;
                        } else {
                            var18 = false;
                        }
                        var var20: Bool;
                        if (var18) {
                            var var93: Float;
                            var93 = b.cy + b.yr - (this.cy + this.yr);
                            var20 = (var93 < 0.0 ? -var93 : var93) <= cast(this.stanceInf.props.height, Float);
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (chargingSkill == null || (chargingSkill.chargeF > 0.0 ? chargingSkill.framesToSec(chargingSkill.chargeF) : 0.0) > 0.32) {
                                if (chargingSkill != null) {
                                    chargingSkill.interrupt();
                                }
                                this.bulletProtec = b;
                                var dirToBullet: Int = (b == null ? this.dir : ((this.cx + this.xr) * 24.0 > (b.cx + b.xr) * 24.0 ? -1 : 1));
                                var newDir: Int = (dirToBullet >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != newDir) {
                                    this.onDirChange(newDir);
                                }
                                this.dir = newDir;
                                this.spr.get_anim().stopWithStateAnims();
                                super.setAffectS(6, this.stanceInf.coolDown);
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
                var bulletProtec2: en.Bullet;
                bulletProtec2 = this.bulletProtec;
                var dirToBullet2: Int = (bulletProtec2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (bulletProtec2.cx + bulletProtec2.xr) * 24.0 ? -1 : 1));
                var newDir2: Int = (dirToBullet2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != newDir2) {
                    this.onDirChange(newDir2);
                }
                this.dir = newDir2;
            }
        }
        var var172: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            var172 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            var172 = false;
        }
        if (var172) {
            if (this.dx != 0.0) {
                var anim2: AnimManager;
                anim2 = this.spr.get_anim();
                anim2.play("walk", null, null).loop(null);
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    anim2.stack[anim2.stack.length - 1].playDuration = 1.0;
                }
            } else {
                var anim3: AnimManager;
                anim3 = this.spr.get_anim();
                anim3.play("idle", null, null).loop(null);
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    anim3.stack[anim3.stack.length - 1].playDuration = 1.0;
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.Bullet)) {
            if (this.affects[6].length > 0) {
                var var30: Float;
                var30 = -this.dir * 0.1;
                if (this.life > 0 && !this.destroyed) {
                    var var34: Int;
                    var34 = (var30 > 0.0 ? 1 : -1);
                    var var42: Float;
                    var42 = 0.5 + (this.dx + this.bdx + (var30 < 0.0 ? -var30 : var30)) * 5.0;
                    var var44: Float;
                    if (!(super.get_pf() == null)) {
                        var var48: Float;
                        var48 = this.cx + this.xr;
                        var var50: Int;
                        if (var34 == -1) {
                            var50 = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            var50 = pf.left + pf.wid - 1 + 1;
                        }
                        var var57: Float;
                        var57 = var48 - var50;
                        var44 = (var57 < 0.0 ? -var57 : var57);
                    } else {
                        var44 = 0.0;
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
        super.onCooldownEnd(k, subIndex);
        var var8: Bool;
        if (k == "turnAround" && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var var5: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var8 = var5 == -this.dir;
        } else {
            var8 = false;
        }
        var var13: Bool;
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
