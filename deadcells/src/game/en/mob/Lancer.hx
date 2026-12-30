// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

enum __ClosureCtx_13332 {
    Ctx(arg0: Array<Dynamic>, arg1: OldSkill, arg2: en.mob.Lancer);
}

enum __ClosureCtx_13335 {
    Ctx(arg0: OldSkill, arg1: en.mob.Lancer);
}

enum __ClosureCtx_13337 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: OldSkill, arg2: en.mob.Lancer);
}

class Lancer extends en.Mob {
    public static var __eclids: Array<Int> = [11727, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Lancer);

    public var areaHor: tool.Area;
    public var areaVertUp: tool.Area;
    public var areaVertBot: tool.Area;
    public var rangeVert: Float;
    public var bumpCCHor: Float;
    public var atkFx: HParticle;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.bumpCCHor = 0.3;
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 19.200000000000003;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Lancer {
        var e: en.mob.Lancer = new en.mob.Lancer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function getKind(): String {
        return "Lancer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/lancer.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/lancer_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, 0.5, null, true, null, this.getNormalMap());
        var spr2: HSprite = this.spr;
        var var25: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var25;
        spr2.posChanged = true;
        spr2.scaleY = var25;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
            var var18: Bool;
            if (this._level != null) {
                var var10: LevelMap = (this._level == null ? null : this._level.map);
                if (var10 != null) {
                    var var41: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var var44: Int = this.cy + 1;
                    if (var41.hasColl(cx2, var44) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var68: LevelMap = (this._level == null ? null : this._level.map);
                        var var70: Int = this.cx;
                        var var71: Int = this.cy;
                        var18 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            if (var18) {
                return false;
            }
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
            var var18: Bool;
            if (this._level != null) {
                var var10: LevelMap = (this._level == null ? null : this._level.map);
                if (var10 != null) {
                    var var41: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var var44: Int = this.cy + 1;
                    if (var41.hasColl(cx2, var44) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var68: LevelMap = (this._level == null ? null : this._level.map);
                        var var70: Int = this.cx;
                        var var71: Int = this.cy;
                        var18 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            var var21: Bool;
            if (var18) {
                var21 = (this.dx < 0.0 ? -this.dx : this.dx) >= 0.03;
            } else {
                var21 = false;
            }
            if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
                return !this.aiLocked();
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkUpLoad", "idleAtkUpLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkBotLoad", "idleAtkBotLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkUp", "idle", "atkUpIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkBot", "idle", "atkBotIdle", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkUpLoad", "idleAtkUpLoad", null, null, null);
        this.spr.get_anim().registerTransition("walk", "atkBotLoad", "idleAtkBotLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "walk", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkUp", "walk", "atkUpIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkBot", "walk", "atkBotIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        if (this.areaHor == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaHor = new tool.Area(cast(this._infos.props.range, Float) * 24.0, 18.0);
            this.areaHor.setRelativePos(this, this.areaHor.widPx * 0.5, -10.0);
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.rangeVert = cast(this._infos.props.range, Float);
        this.atkFx = null;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc1");
        var announced=false;
        var atk: OldSkill = super.createOldSkill("cc1", null);
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        announced = false;
        return;
    };
        atk.dynOnCharging = function(__lam0: Float): Void {
            var var6: Bool = announced;
            if (!var6) {
                var chargeF2: Float = atk.chargeF;
                var var18: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (var18 <= 0.32) {
                    announced = true;
                    this._level.fx.attackAnnounce(this);
                }
            }
        };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            var fx2: Fx = this._level.fx;
            var var25: Float = this.cx + this.xr;
            var var32: Float = this.cy + this.yr;
            var dir2: Int = this.dir;
            var castSpeed: Float = atk.getCastSpeed();
            this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", var25 * 24.0, var32 * 24.0, dir2, cast 1, castSpeed, null);
        };
        atk.dynOnExecute = function(__lam0: Float): Void {
            atk.playReleaseSfx(null, null);
            var var58: Float = this.dir * this.bumpCCHor;
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var var62: Int = (var58 > 0.0 ? 1 : -1);
                var var72: Float = 0.5 + (this.dx + this.bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
                var var75: Float;
                if (this.get_pf() == null) {
                    var75 = 0.0;
                } else {
                    var var81: Float = this.cx + this.xr;
                    var var84: Int;
                    if (var62 == -1) {
                        var84 = this.get_pf().left;
                    } else {
                        var pf: Platform = this.get_pf();
                        var84 = pf.left + pf.wid - 1 + 1;
                    }
                    var var92: Float = var81 - var84;
                    var75 = (var92 < 0.0 ? -var92 : var92);
                }
                if (var72 < var75) {
                    this.bump(var58, 0.0, true);
                }
            }
            this.lockAiS(inf.lockAiAfter);
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var101: tool.Team = this._team;
                o = var101.opponentsIterator.reset(var101);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var areaHor2: tool.Area = this.areaHor;
                var var109: Bool;
                if (o1.life <= 0 || o1.destroyed) {
                    var109 = false;
                } else {
                    if (o1.useRectHitbox) {
                        if (areaHor2.isCircle) {
                            var var112: Float;
                            if (areaHor2.relativeTo == null) {
                                var112 = areaHor2.x;
                            } else {
                                var relativeTo2: Entity = areaHor2.relativeTo;
                                var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var var34: Bool;
                            if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var143: Float;
                                if (areaHor2.relativeTo == null) {
                                    var143 = areaHor2.x;
                                } else {
                                    var relativeTo3: Entity = areaHor2.relativeTo;
                                    var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                            var var38: Bool;
                            if (var34) {
                                var var175: Float;
                                if (areaHor2.relativeTo == null) {
                                    var175 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = areaHor2.relativeTo;
                                        var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo5: Entity = areaHor2.relativeTo;
                                        var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                var var232: Float;
                                if (areaHor2.relativeTo == null) {
                                    var232 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = areaHor2.relativeTo;
                                        var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo7: Entity = areaHor2.relativeTo;
                                        var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var109 = false;
                            }
                        } else {
                            var var294: Float;
                            if (areaHor2.relativeTo == null) {
                                var294 = areaHor2.x;
                            } else {
                                var relativeTo8: Entity = areaHor2.relativeTo;
                                var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var var345: Bool;
                            if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                                var var320: Float;
                                if (areaHor2.relativeTo == null) {
                                    var320 = areaHor2.x;
                                } else {
                                    var relativeTo9: Entity = areaHor2.relativeTo;
                                    var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                            } else {
                                var345 = false;
                            }
                            var var400: Bool;
                            if (var345) {
                                var var347: Float;
                                if (areaHor2.relativeTo == null) {
                                    var347 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = areaHor2.relativeTo;
                                        var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo11: Entity = areaHor2.relativeTo;
                                        var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                            } else {
                                var400 = false;
                            }
                            if (var400) {
                                var var402: Float;
                                if (areaHor2.relativeTo == null) {
                                    var402 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = areaHor2.relativeTo;
                                        var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo13: Entity = areaHor2.relativeTo;
                                        var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                            } else {
                                var109 = false;
                            }
                        }
                    } else {
                        if (areaHor2.isCircle) {
                            var var460: Float;
                            if (areaHor2.relativeTo == null) {
                                var460 = areaHor2.x;
                            } else {
                                var relativeTo14: Entity = areaHor2.relativeTo;
                                var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var var476: Float;
                            if (areaHor2.relativeTo == null) {
                                var476 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = areaHor2.relativeTo;
                                    var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo16: Entity = areaHor2.relativeTo;
                                    var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var var518: Float = (o1.cx + o1.xr) * 24.0;
                            var var528: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var557: Float;
                            if (areaHor2.relativeTo == null) {
                                var557 = areaHor2.x;
                            } else {
                                var relativeTo17: Entity = areaHor2.relativeTo;
                                var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var var615: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var557 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                                var var587: Float;
                                if (areaHor2.relativeTo == null) {
                                    var587 = areaHor2.x;
                                } else {
                                    var relativeTo18: Entity = areaHor2.relativeTo;
                                    var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var615 = false;
                            }
                            var var673: Bool;
                            if (var615) {
                                var var618: Float;
                                if (areaHor2.relativeTo == null) {
                                    var618 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = areaHor2.relativeTo;
                                        var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo20: Entity = areaHor2.relativeTo;
                                        var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var673 = false;
                            }
                            if (var673) {
                                var var676: Float;
                                if (areaHor2.relativeTo == null) {
                                    var676 = areaHor2.y;
                                } else {
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = areaHor2.relativeTo;
                                        var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo22: Entity = areaHor2.relativeTo;
                                        var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var109 = false;
                            }
                        }
                    }
                }
                if (var109) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, o1);
                }
            }
            var var738: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
            var var43: { var e: Int; var s: Int; } = null;
            var areaHor5: tool.Area = this.areaHor;
            var var741: Float;
            if (areaHor5.relativeTo == null) {
                var741 = areaHor5.x;
            } else {
                var relativeTo23: Entity = areaHor5.relativeTo;
                var741 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
            }
            var rpStart = Std.int(var741 - areaHor5.widPx * 0.5);
                    var areaHor3: tool.Area = this.areaHor;
            var var761: Float;
            if (areaHor3.relativeTo == null) {
                var761 = areaHor3.x;
            } else {
                var relativeTo24: Entity = areaHor3.relativeTo;
                var761 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
            }
            var var778: Int = Std.int(var761 + areaHor3.widPx * 0.5);
            for (var779 in rpStart...var778) {
                var var45: LevelMap = (this._level == null ? null : this._level.map);
                var var783: Int = Std.int(var779 / 24);
                var areaHor4: tool.Area = this.areaHor;
                var var786: Float;
                if (areaHor4.relativeTo == null) {
                    var786 = areaHor4.y;
                } else {
                    if (areaHor4.relativeTo.affects[0].length > 0) {
                        var relativeTo25: Entity = areaHor4.relativeTo;
                        var786 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                    } else {
                        var relativeTo26: Entity = areaHor4.relativeTo;
                        var786 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                    }
                }
                var var821: Int = Std.int(var786 / 24.0);
                if (var45.hasCollEq(var783, var821, 225, 1)) {
                    if (var43 == null) {
                        var var54: { var e: Int; var s: Int; };
                        var54 = { s: var779, e: 0 };
                        var43 = var54;
                        var738.push(var54);
                    } else {
                        var43.e = var779;
                    }
                } else {
                    var43 = null;
                }
            }
            for (var841 in var738) {
                var areaHor6: tool.Area = this.areaHor;
                var var848: Float;
                if (areaHor6.relativeTo == null) {
                    var848 = areaHor6.y;
                } else {
                    if (areaHor6.relativeTo.affects[0].length > 0) {
                        var relativeTo27: Entity = areaHor6.relativeTo;
                        var848 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                    } else {
                        var relativeTo28: Entity = areaHor6.relativeTo;
                        var848 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                    }
                }
                var var885: en.mob.Lancer = this;
                var var886: pr.Level = var885._level;
                var fx2: Fx = var885._level.fx;
                var var890: Float = var841.s - 4;
                var var894: Float = var841.e + 4;
                var var895: en.mob.Lancer = this;
                var areaHor7: tool.Area = var895.areaHor;
                fx2.lancerGoThroughWall(var890, var894, var848, var895.areaHor.heiPx * 0.25, this.dir);
            }
            this.getOldSkill("cc2").prepare(null);
        };
        atk.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        var atk1: OldSkill = super.createOldSkill("cc2", null);
        atk1.setTimers(inf1.charge, inf1.coolDown, null);
        atk1.hitFrame = inf1.hitFrame * 2;
        atk1.useSoundsFromMob(inf1);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnCharging = (r) -> {};
        atk1.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
        this.atkFx = this._level.fx.playEnmAnimTop("lancerFxAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, cast 2, null);
    };
        atk1.dynOnExecute = (inf) -> {
        var pf: Platform;
        var o: tool.Team.TeamIterator;

        var relativeTo2: Entity;
        var relativeTo3: Entity;
        var var33: Bool;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var37: Bool;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var relativeTo17: Entity;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        atk1.playReleaseSfx(null, null);
        var var43: Float = this.dir * this.bumpCCHor;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var47: Int = (var43 > 0.0 ? 1 : -1);
            var var57: Float = 0.5 + (this.dx + this.bdx + (var43 < 0.0 ? -var43 : var43)) * 5.0;
            var var60: Float;
            if (this.get_pf() == null) {
                var60 = 0.0;
            } else {
                var var66: Float = this.cx + this.xr;
                var var69: Int;
                if (var47 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var69 = pf.left + pf.wid - 1 + 1;
                }
                var var77: Float = var66 - var69;
                var60 = (var77 < 0.0 ? -var77 : var77);
            }
            if (var57 < var60) {
                this.bump(var43, 0.0, true);
            }
        }
        this.lockAiS(inf1.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var var86: tool.Team = this._team;
            o = var86.opponentsIterator.reset(var86);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var var109: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                var109 = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var var112: Float;
                        if (areaHor2.relativeTo == null) {
                            var112 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var143: Float;
                            if (areaHor2.relativeTo == null) {
                                var143 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var38: Bool;
                        if (var34) {
                            var var175: Float;
                            if (areaHor2.relativeTo == null) {
                                var175 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaHor2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo5: Entity = areaHor2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var232: Float;
                            if (areaHor2.relativeTo == null) {
                                var232 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaHor2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo7: Entity = areaHor2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        var var294: Float;
                        if (areaHor2.relativeTo == null) {
                            var294 = areaHor2.x;
                        } else {
                            var relativeTo8: Entity = areaHor2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var345: Bool;
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            var var320: Float;
                            if (areaHor2.relativeTo == null) {
                                var320 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        var var400: Bool;
                        if (var345) {
                            var var347: Float;
                            if (areaHor2.relativeTo == null) {
                                var347 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaHor2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo11: Entity = areaHor2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            var var402: Float;
                            if (areaHor2.relativeTo == null) {
                                var402 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaHor2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo13: Entity = areaHor2.relativeTo;
                                    var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            var109 = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        var var460: Float;
                        if (areaHor2.relativeTo == null) {
                            var460 = areaHor2.x;
                        } else {
                            var relativeTo14: Entity = areaHor2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var476: Float;
                        if (areaHor2.relativeTo == null) {
                            var476 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaHor2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                var relativeTo16: Entity = areaHor2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var var518: Float = (o1.cx + o1.xr) * 24.0;
                        var var528: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var557: Float;
                        if (areaHor2.relativeTo == null) {
                            var557 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var615: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            var var587: Float;
                            if (areaHor2.relativeTo == null) {
                                var587 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        var var673: Bool;
                        if (var615) {
                            var var618: Float;
                            if (areaHor2.relativeTo == null) {
                                var618 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaHor2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo20: Entity = areaHor2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            var var676: Float;
                            if (areaHor2.relativeTo == null) {
                                var676 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaHor2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo22: Entity = areaHor2.relativeTo;
                                    var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var109 = false;
                        }
                    }
                }
            }
            if (var109) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, o1);
            }
        }
        this.getOldSkill("cc3").prepare(null);
        return;
    };
        atk1.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc3");
        var atk2: OldSkill = super.createOldSkill("cc3", null);
        atk2.setTimers(inf2.charge, inf2.coolDown, null);
        atk2.hitFrame = inf2.hitFrame * 2;
        atk2.useSoundsFromMob(inf2);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk2.playChargeSfx(null, null);
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        return;
    };
        atk2.dynOnCharging = (r) -> {};
        atk2.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atk", null, null);
        var fx2: Fx = this._level.fx;
        var var25: Float = this.cx + this.xr;
        var var32: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var castSpeed: Float = atk2.getCastSpeed();
        this.atkFx = fx2.playEnmAnimTop("lancerFxAtk", var25 * 24.0, var32 * 24.0, dir2, cast 1, castSpeed, null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var pf: Platform;
        var o: tool.Team.TeamIterator;

        var var109: Float;
        var relativeTo2: Entity;
        var relativeTo3: Entity;
        var var33: Bool;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var37: Bool;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var relativeTo17: Entity;
        var relativeTo18: Entity;
        var var615: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var673: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var45: LevelMap;

        var areaHor4: tool.Area;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var var54: { var e: Int; var s: Int; };
        var areaHor6: tool.Area;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var fx2: Fx;


        var areaHor7: tool.Area;
        atk2.playReleaseSfx(null, null);
        var var57: Float = this.dir * this.bumpCCHor;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var61: Int = (var57 > 0.0 ? 1 : -1);
            var var71: Float = 0.5 + (this.dx + this.bdx + (var57 < 0.0 ? -var57 : var57)) * 5.0;
            var var74: Float;
            if (this.get_pf() == null) {
                var74 = 0.0;
            } else {
                var var80: Float = this.cx + this.xr;
                var var83: Int;
                if (var61 == -1) {
                    var83 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var83 = pf.left + pf.wid - 1 + 1;
                }
                var var91: Float = var80 - var83;
                var74 = (var91 < 0.0 ? -var91 : var91);
            }
            if (var71 < var74) {
                this.bump(var57, 0.0, true);
            }
        }
        if (this._team == null) {
            o = null;
        } else {
            var var98: tool.Team = this._team;
            o = var98.opponentsIterator.reset(var98);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaHor2: tool.Area = this.areaHor;
            var var109: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                var109 = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var var112: Float;
                        if (areaHor2.relativeTo == null) {
                            var112 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity = areaHor2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var143: Float;
                            if (areaHor2.relativeTo == null) {
                                var143 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity = areaHor2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var38: Bool;
                        if (var34) {
                            var var175: Float;
                            if (areaHor2.relativeTo == null) {
                                var175 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaHor2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo5: Entity = areaHor2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var232: Float;
                            if (areaHor2.relativeTo == null) {
                                var232 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaHor2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo7: Entity = areaHor2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        var var294: Float;
                        if (areaHor2.relativeTo == null) {
                            var294 = areaHor2.x;
                        } else {
                            var relativeTo8: Entity = areaHor2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var345: Bool;
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            var var320: Float;
                            if (areaHor2.relativeTo == null) {
                                var320 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity = areaHor2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        var var400: Bool;
                        if (var345) {
                            var var347: Float;
                            if (areaHor2.relativeTo == null) {
                                var347 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaHor2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo11: Entity = areaHor2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            var var402: Float;
                            if (areaHor2.relativeTo == null) {
                                var402 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaHor2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo13: Entity = areaHor2.relativeTo;
                                    var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            var109 = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        var var460: Float;
                        if (areaHor2.relativeTo == null) {
                            var460 = areaHor2.x;
                        } else {
                            var relativeTo14: Entity = areaHor2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var476: Float;
                        if (areaHor2.relativeTo == null) {
                            var476 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaHor2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                var relativeTo16: Entity = areaHor2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var var518: Float = (o1.cx + o1.xr) * 24.0;
                        var var528: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var557: Float;
                        if (areaHor2.relativeTo == null) {
                            var557 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity = areaHor2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var615: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            var var587: Float;
                            if (areaHor2.relativeTo == null) {
                                var587 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity = areaHor2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        var var673: Bool;
                        if (var615) {
                            var var618: Float;
                            if (areaHor2.relativeTo == null) {
                                var618 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaHor2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo20: Entity = areaHor2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            var var676: Float;
                            if (areaHor2.relativeTo == null) {
                                var676 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaHor2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo22: Entity = areaHor2.relativeTo;
                                    var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var109 = false;
                        }
                    }
                }
            }
            if (var109) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, o1);
            }
        }
        var var734: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
        var var43: { var e: Int; var s: Int; } = null;
        var areaHor5: tool.Area = this.areaHor;
        var var737: Float;
        if (areaHor5.relativeTo == null) {
            var737 = areaHor5.x;
        } else {
            var relativeTo23: Entity = areaHor5.relativeTo;
            var737 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
        }
        var rpStart = Std.int(var737 - areaHor5.widPx * 0.5);
                    var areaHor3: tool.Area = this.areaHor;
        var var757: Float;
        if (areaHor3.relativeTo == null) {
            var757 = areaHor3.x;
        } else {
            var relativeTo24: Entity = areaHor3.relativeTo;
            var757 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
        }
        var var774: Int = Std.int(var757 + areaHor3.widPx * 0.5);
        for (var775 in rpStart...var774) {
            if (this._level == null) {
                var45 = null;
            } else {
                var45 = this._level.map;
            }
            var var779 = Std.int(var775 / 24);
            areaHor4 = this.areaHor;
            var var782: Float;
            if (areaHor4.relativeTo == null) {
                var782 = areaHor4.y;
            } else {
                if (areaHor4.relativeTo.affects[0].length > 0) {
                    relativeTo25 = areaHor4.relativeTo;
                    var782 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                } else {
                    relativeTo26 = areaHor4.relativeTo;
                    var782 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                }
            }
            var var817: Int = Std.int(var782 / 24.0);
            if (var45.hasCollEq(var779, var817, 225, 1)) {
                if (var43 == null) {
                    var54 = { s: var775, e: 0 };
                    var43 = var54;
                    var734.push(var54);
                } else {
                    var43.e = var775;
                }
            } else {
                var43 = null;
            }
        }
        for (var837 in var734) {
            areaHor6 = this.areaHor;
            var var844: Float;
            if (areaHor6.relativeTo == null) {
                var844 = areaHor6.y;
            } else {
                if (areaHor6.relativeTo.affects[0].length > 0) {
                    relativeTo27 = areaHor6.relativeTo;
                    var844 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                } else {
                    relativeTo28 = areaHor6.relativeTo;
                    var844 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                }
            }
            var var881: en.mob.Lancer = this;
            var var882: pr.Level = var881._level;
            fx2 = var881._level.fx;
            var var886 = var837.s - 4;
            var var890 = var837.e + 4;
            var var891: en.mob.Lancer = this;
            areaHor7 = var891.areaHor;
            fx2.lancerGoThroughWall(var886, var890, var844, var891.areaHor.heiPx * 0.25, this.dir);
        }
        return;
    };
        atk2.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        if (this.areaVertUp == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaVertUp = new tool.Area(18.0, cast(this._infos.props.range, Float) * 24.0);
            this.areaVertUp.setRelativePos(this, 15.0, -this.areaVertUp.heiPx * 0.5);
        }
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccTop");
        var atk3: OldSkill = super.createOldSkill("ccTop", null);
        var announced1=false;
        atk3.setTimers(inf3.charge, inf3.coolDown, null);
        atk3.hitFrame = inf3.hitFrame * 2;
        atk3.useSoundsFromMob(inf3);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkUpLoad", null, null).loop(null);
        atk3.playChargeSfx(null, null);
        announced1 = false;
        return;
    };
        atk3.dynOnCharging = (atk) -> {
        var var28: Float;
        var var30: Array<Dynamic>;
        var var39: Float;
        var var53: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var6: Bool = announced1;
        if (!var6) {
            var chargeF2: Float = atk3.chargeF;
            if (chargeF2 > 0.0) {
                var28 = atk3.framesToSec(atk3.chargeF);
            } else {
                var28 = 0.0;
            }
            if (var28 <= 0.32) {
                announced1 = true;
                this._level.fx.attackAnnounce(this);
            }
        }
        var areaVertUp2: tool.Area = this.areaVertUp;
        if (areaVertUp2.relativeTo == null) {
            var39 = areaVertUp2.x;
        } else {
            var relativeTo2: Entity = areaVertUp2.relativeTo;
            var39 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
        }
        var areaVertUp3: tool.Area = this.areaVertUp;
        if (areaVertUp3.relativeTo == null) {
            var53 = areaVertUp3.y;
        } else {
            if (areaVertUp3.relativeTo.affects[0].length > 0) {
                relativeTo3 = areaVertUp3.relativeTo;
                var53 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - areaVertUp3.relativeTo.hei * 0.5 + areaVertUp3.y;
            } else {
                relativeTo4 = areaVertUp3.relativeTo;
                var53 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + areaVertUp3.y;
            }
        }
        this._level.fx.warningLancer(this, var39, var53 - this.areaVertUp.heiPx * 0.5, false, atk, 11408113);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var var23: Float = this.cx + this.xr;
        var var30: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var castSpeed: Float = atk3.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkUp", var23 * 24.0, var30 * 24.0, dir2, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkUp", null, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;

        var var16: Float;
        var relativeTo2: Entity;
        var var68: Float;
        var relativeTo3: Entity;
        var var21: Bool;
        var var99: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var26: Bool;
        var var156: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var38: Bool;
        var var218: Float;
        var relativeTo8: Entity;
        var var244: Float;
        var relativeTo9: Entity;
        var var269: Bool;
        var var271: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var324: Bool;
        var var326: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var384: Float;
        var relativeTo14: Entity;
        var var400: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;


        var var480: Float;
        var relativeTo17: Entity;
        var var510: Float;
        var relativeTo18: Entity;
        var var538: Bool;
        var var541: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var596: Bool;
        var var599: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.lockAiS(inf3.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var var33: tool.Team = this._team;
            o = var33.opponentsIterator.reset(var33);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaVertUp2: tool.Area = this.areaVertUp;
            var var109: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                var109 = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        var var112: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var112 = areaVertUp2.x;
                        } else {
                            var relativeTo2: Entity = areaVertUp2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var143: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var143 = areaVertUp2.x;
                            } else {
                                var relativeTo3: Entity = areaVertUp2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var38: Bool;
                        if (var34) {
                            var var175: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var175 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaVertUp2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo5: Entity = areaVertUp2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var232: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var232 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaVertUp2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo7: Entity = areaVertUp2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        var var294: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var294 = areaVertUp2.x;
                        } else {
                            var relativeTo8: Entity = areaVertUp2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var345: Bool;
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                            var var320: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var320 = areaVertUp2.x;
                            } else {
                                var relativeTo9: Entity = areaVertUp2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        var var400: Bool;
                        if (var345) {
                            var var347: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var347 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaVertUp2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo11: Entity = areaVertUp2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            var var402: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var402 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaVertUp2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo13: Entity = areaVertUp2.relativeTo;
                                    var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.heiPx * 0.5;
                        } else {
                            var109 = false;
                        }
                    }
                } else {
                    if (areaVertUp2.isCircle) {
                        var var460: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var460 = areaVertUp2.x;
                        } else {
                            var relativeTo14: Entity = areaVertUp2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var476: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var476 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaVertUp2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                var relativeTo16: Entity = areaVertUp2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var var518: Float = (o1.cx + o1.xr) * 24.0;
                        var var528: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var557: Float;
                        if (areaVertUp2.relativeTo == null) {
                            var557 = areaVertUp2.x;
                        } else {
                            var relativeTo17: Entity = areaVertUp2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        var var615: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                            var var587: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var587 = areaVertUp2.x;
                            } else {
                                var relativeTo18: Entity = areaVertUp2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaVertUp2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        var var673: Bool;
                        if (var615) {
                            var var618: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var618 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaVertUp2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo20: Entity = areaVertUp2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaVertUp2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            var var676: Float;
                            if (areaVertUp2.relativeTo == null) {
                                var676 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaVertUp2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    var relativeTo22: Entity = areaVertUp2.relativeTo;
                                    var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaVertUp2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var109 = false;
                        }
                    }
                }
            }
            if (var109) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
            }
        }
        return;
    };
        atk3.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        if (this.areaVertBot == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.areaVertBot = new tool.Area(18.0, cast(this._infos.props.range, Float) * 24.0);
            this.areaVertBot.setRelativePos(this, 15.0, this.areaVertUp.heiPx * 0.5);
        }
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccBot");
        var atk4: OldSkill = super.createOldSkill("ccBot", null);
        var announced2=false;
        atk4.setTimers(inf4.charge, inf4.coolDown, null);
        atk4.hitFrame = inf4.hitFrame * 2;
        atk4.useSoundsFromMob(inf4);
        atk4.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkBotLoad", null, null).loop(null);
        atk4.playChargeSfx(null, null);
        announced2 = false;
        return;
    };
        atk4.dynOnCharging = (atk) -> {
        var var28: Float;
        var var30: Array<Dynamic>;
        var var39: Float;
        var var53: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var6: Bool = announced2;
        if (!var6) {
            var chargeF2: Float = atk4.chargeF;
            if (chargeF2 > 0.0) {
                var28 = atk4.framesToSec(atk4.chargeF);
            } else {
                var28 = 0.0;
            }
            if (var28 <= 0.32) {
                announced2 = true;
                this._level.fx.attackAnnounce(this);
            }
        }
        var areaVertBot2: tool.Area = this.areaVertBot;
        if (areaVertBot2.relativeTo == null) {
            var39 = areaVertBot2.x;
        } else {
            var relativeTo2: Entity = areaVertBot2.relativeTo;
            var39 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
        }
        var areaVertBot3: tool.Area = this.areaVertBot;
        if (areaVertBot3.relativeTo == null) {
            var53 = areaVertBot3.y;
        } else {
            if (areaVertBot3.relativeTo.affects[0].length > 0) {
                relativeTo3 = areaVertBot3.relativeTo;
                var53 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - areaVertBot3.relativeTo.hei * 0.5 + areaVertBot3.y;
            } else {
                relativeTo4 = areaVertBot3.relativeTo;
                var53 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + areaVertBot3.y;
            }
        }
        this._level.fx.warningLancer(this, var39, var53 + this.areaVertBot.heiPx * 0.5, false, atk, 11408113);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var var23: Float = this.cx + this.xr;
        var var30: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var castSpeed: Float = atk4.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("lancerFxAtkBot", var23 * 24.0, var30 * 24.0, dir2, cast 1, castSpeed, null);
        this.spr.get_anim().play("atkBot", null, null);
        return;
    };
        atk4.dynOnChargeComplete = function(): Void { atk4.playReleaseSfx(null, null); };
        atk4.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;

        var var16: Float;
        var relativeTo2: Entity;
        var var68: Float;
        var relativeTo3: Entity;
        var var21: Bool;
        var var99: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var26: Bool;
        var var156: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var38: Bool;
        var var218: Float;
        var relativeTo8: Entity;
        var var244: Float;
        var relativeTo9: Entity;
        var var269: Bool;
        var var271: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var324: Bool;
        var var326: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var384: Float;
        var relativeTo14: Entity;
        var var400: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;


        var var480: Float;
        var relativeTo17: Entity;
        var var510: Float;
        var relativeTo18: Entity;
        var var538: Bool;
        var var541: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var596: Bool;
        var var599: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.lockAiS(inf4.lockAiAfter);
        if (this._team == null) {
            o = null;
        } else {
            var var33: tool.Team = this._team;
            o = var33.opponentsIterator.reset(var33);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var areaVertBot2: tool.Area = this.areaVertBot;
            var var109: Bool;
            if (o1.life <= 0 || o1.destroyed) {
                var109 = false;
            } else {
                if (o1.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        var var112: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var112 = areaVertBot2.x;
                        } else {
                            var relativeTo2: Entity = areaVertBot2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var143: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var143 = areaVertBot2.x;
                            } else {
                                var relativeTo3: Entity = areaVertBot2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var38: Bool;
                        if (var34) {
                            var var175: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var175 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = areaVertBot2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo5: Entity = areaVertBot2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var232: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var232 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = areaVertBot2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo7: Entity = areaVertBot2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        var var294: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var294 = areaVertBot2.x;
                        } else {
                            var relativeTo8: Entity = areaVertBot2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var345: Bool;
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx * 0.5) {
                            var var320: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var320 = areaVertBot2.x;
                            } else {
                                var relativeTo9: Entity = areaVertBot2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        var var400: Bool;
                        if (var345) {
                            var var347: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var347 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = areaVertBot2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo11: Entity = areaVertBot2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            var var402: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var402 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = areaVertBot2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo13: Entity = areaVertBot2.relativeTo;
                                    var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.heiPx * 0.5;
                        } else {
                            var109 = false;
                        }
                    }
                } else {
                    if (areaVertBot2.isCircle) {
                        var var460: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var460 = areaVertBot2.x;
                        } else {
                            var relativeTo14: Entity = areaVertBot2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var476: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var476 = areaVertBot2.y;
                        } else {
                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = areaVertBot2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                            } else {
                                var relativeTo16: Entity = areaVertBot2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot2.y;
                            }
                        }
                        var var518: Float = (o1.cx + o1.xr) * 24.0;
                        var var528: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var557: Float;
                        if (areaVertBot2.relativeTo == null) {
                            var557 = areaVertBot2.x;
                        } else {
                            var relativeTo17: Entity = areaVertBot2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        var var615: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaVertBot2.widPx * 0.5 - o1.radius * 0.75) {
                            var var587: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var587 = areaVertBot2.x;
                            } else {
                                var relativeTo18: Entity = areaVertBot2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaVertBot2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        var var673: Bool;
                        if (var615) {
                            var var618: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var618 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = areaVertBot2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo20: Entity = areaVertBot2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaVertBot2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            var var676: Float;
                            if (areaVertBot2.relativeTo == null) {
                                var676 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = areaVertBot2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    var relativeTo22: Entity = areaVertBot2.relativeTo;
                                    var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaVertBot2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var109 = false;
                        }
                    }
                }
            }
            if (var109) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
            }
        }
        return;
    };
        atk4.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 23 && isActive && this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (!super.hasSkillCharging() && this.queuedOldSkill == null) {
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var38: tool.Team;
                var38 = this._team;
                o = var38.opponentsIterator.reset(var38);
            }
            while (o.hasNext()) {
                var o1: Entity;
                o1 = o.next();
                var inSanctuaryRoom2: Bool;
                inSanctuaryRoom2 = o1.inSanctuaryRoom(this);
                if (inSanctuaryRoom2) {
                    var var9: Room;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var var11: LevelMap = (this._level == null ? null : this._level.map);
                        var9 = var11.getRoomAt(this.cx, this.cy);
                    }
                    var var14: Room;
                    if (o1._level == null) {
                        var14 = null;
                    } else {
                        var var47: LevelMap = (o1._level == null ? null : o1._level.map);
                        var14 = var47.getRoomAt(o1.cx, o1.cy);
                    }
                    if (var9 != var14) {
                        continue;
                    }
                }
                if (o1.affects[76].length > 0) {
                    continue;
                }
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("cc1");
                var isReady2: Bool;
                isReady2 = oldSkill.isReady();
                var var60: Bool;
                if (isReady2) {
                    var areaHor2: tool.Area;
                    areaHor2 = this.areaHor;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaHor2.isCircle) {
                                var var23: Float;
                                if (areaHor2.relativeTo == null) {
                                    var23 = areaHor2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = areaHor2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var var68: Float;
                                    var68 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = areaHor2.relativeTo;
                                    var23 = var68 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var o1Cx: Int;
                                o1Cx = o1.cx;
                                var o1Cx2: Float;
                                o1Cx2 = o1.cx;
                                var o1Xr: Float;
                                o1Xr = o1.xr;
                                var var77: Float;
                                var77 = (o1Cx2 + o1.xr) * 24.0;
                                var o1Radius: Float;
                                o1Radius = o1.radius;
                                var var79: Float;
                                var79 = var77 - o1.radius;
                                var widPx2: Float;
                                widPx2 = areaHor2.widPx;
                                var var28: Bool;
                                if (var23 >= var79 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var90: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var90 = areaHor2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = areaHor2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var var97: Float;
                                        var97 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = areaHor2.relativeTo;
                                        var90 = var97 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    var o1Cx3: Int;
                                    o1Cx3 = o1.cx;
                                    var o1Cx4: Float;
                                    o1Cx4 = o1.cx;
                                    var o1Xr2: Float;
                                    o1Xr2 = o1.xr;
                                    var var108: Float;
                                    var108 = (o1Cx4 + o1.xr) * 24.0;
                                    var o1Radius2: Float;
                                    o1Radius2 = o1.radius;
                                    var var110: Float;
                                    var110 = var108 + o1.radius;
                                    var widPx3: Float;
                                    widPx3 = areaHor2.widPx;
                                    var28 = var90 < var110 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var28 = false;
                                }
                                var var30: Bool;
                                if (var28) {
                                    var var121: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var121 = areaHor2.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = areaHor2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var var137: Float;
                                            var137 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = areaHor2.relativeTo;
                                            var121 = var137 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = areaHor2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var var150: Float;
                                            var150 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            var121 = var150 - relativeTo9.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy: Int;
                                    o1Cy = o1.cy;
                                    var o1Cy2: Float;
                                    o1Cy2 = o1.cy;
                                    var o1Yr: Float;
                                    o1Yr = o1.yr;
                                    var var161: Float;
                                    var161 = (o1Cy2 + o1.yr) * 24.0;
                                    var o1Hei: Float;
                                    o1Hei = o1.hei;
                                    var var165: Float;
                                    var165 = var161 - o1.hei * 0.5;
                                    var o1Hei2: Float;
                                    o1Hei2 = o1.hei;
                                    var var169: Float;
                                    var169 = var165 - o1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = areaHor2.widPx;
                                    var30 = var121 >= var169 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var30 = false;
                                }
                                if (var30) {
                                    var var181: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var181 = areaHor2.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = areaHor2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var var197: Float;
                                            var197 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = areaHor2.relativeTo;
                                            var181 = var197 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = areaHor2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var var210: Float;
                                            var210 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            var181 = var210 - relativeTo13.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy3: Int;
                                    o1Cy3 = o1.cy;
                                    var o1Cy4: Float;
                                    o1Cy4 = o1.cy;
                                    var o1Yr2: Float;
                                    o1Yr2 = o1.yr;
                                    var var221: Float;
                                    var221 = (o1Cy4 + o1.yr) * 24.0;
                                    var o1Hei3: Float;
                                    o1Hei3 = o1.hei;
                                    var var225: Float;
                                    var225 = var221 - o1.hei * 0.5;
                                    var o1Hei4: Float;
                                    o1Hei4 = o1.hei;
                                    var var229: Float;
                                    var229 = var225 + o1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = areaHor2.widPx;
                                    var60 = var181 < var229 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var60 = false;
                                }
                            } else {
                                var var243: Float;
                                if (areaHor2.relativeTo == null) {
                                    var243 = areaHor2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = areaHor2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var var250: Float;
                                    var250 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = areaHor2.relativeTo;
                                    var243 = var250 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var o1Cx5: Int;
                                o1Cx5 = o1.cx;
                                var o1Cx6: Float;
                                o1Cx6 = o1.cx;
                                var o1Xr3: Float;
                                o1Xr3 = o1.xr;
                                var var261: Float;
                                var261 = (o1Cx6 + o1.xr) * 24.0;
                                var o1Radius3: Float;
                                o1Radius3 = o1.radius;
                                var var263: Float;
                                var263 = var261 - o1.radius;
                                var widPx6: Float;
                                widPx6 = areaHor2.widPx;
                                var var294: Bool;
                                if (var243 >= var263 - areaHor2.widPx * 0.5) {
                                    var var269: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var269 = areaHor2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = areaHor2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var var276: Float;
                                        var276 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = areaHor2.relativeTo;
                                        var269 = var276 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    var o1Cx7: Int;
                                    o1Cx7 = o1.cx;
                                    var o1Cx8: Float;
                                    o1Cx8 = o1.cx;
                                    var o1Xr4: Float;
                                    o1Xr4 = o1.xr;
                                    var var287: Float;
                                    var287 = (o1Cx8 + o1.xr) * 24.0;
                                    var o1Radius4: Float;
                                    o1Radius4 = o1.radius;
                                    var var289: Float;
                                    var289 = var287 + o1.radius;
                                    var widPx7: Float;
                                    widPx7 = areaHor2.widPx;
                                    var294 = var269 < var289 + areaHor2.widPx * 0.5;
                                } else {
                                    var294 = false;
                                }
                                var var349: Bool;
                                if (var294) {
                                    var var296: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var296 = areaHor2.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = areaHor2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var var312: Float;
                                            var312 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = areaHor2.relativeTo;
                                            var296 = var312 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = areaHor2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var var325: Float;
                                            var325 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            var296 = var325 - relativeTo21.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy5: Int;
                                    o1Cy5 = o1.cy;
                                    var o1Cy6: Float;
                                    o1Cy6 = o1.cy;
                                    var o1Yr3: Float;
                                    o1Yr3 = o1.yr;
                                    var var336: Float;
                                    var336 = (o1Cy6 + o1.yr) * 24.0;
                                    var o1Hei5: Float;
                                    o1Hei5 = o1.hei;
                                    var var340: Float;
                                    var340 = var336 - o1.hei * 0.5;
                                    var o1Hei6: Float;
                                    o1Hei6 = o1.hei;
                                    var var344: Float;
                                    var344 = var340 - o1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = areaHor2.heiPx;
                                    var349 = var296 >= var344 - areaHor2.heiPx * 0.5;
                                } else {
                                    var349 = false;
                                }
                                if (var349) {
                                    var var351: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var351 = areaHor2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = areaHor2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var var367: Float;
                                            var367 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = areaHor2.relativeTo;
                                            var351 = var367 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = areaHor2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var var380: Float;
                                            var380 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            var351 = var380 - relativeTo25.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy7: Int;
                                    o1Cy7 = o1.cy;
                                    var o1Cy8: Float;
                                    o1Cy8 = o1.cy;
                                    var o1Yr4: Float;
                                    o1Yr4 = o1.yr;
                                    var var391: Float;
                                    var391 = (o1Cy8 + o1.yr) * 24.0;
                                    var o1Hei7: Float;
                                    o1Hei7 = o1.hei;
                                    var var395: Float;
                                    var395 = var391 - o1.hei * 0.5;
                                    var o1Hei8: Float;
                                    o1Hei8 = o1.hei;
                                    var var399: Float;
                                    var399 = var395 + o1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = areaHor2.heiPx;
                                    var60 = var351 < var399 + areaHor2.heiPx * 0.5;
                                } else {
                                    var60 = false;
                                }
                            }
                        } else {
                            if (areaHor2.isCircle) {
                                var var22: Float;
                                if (areaHor2.relativeTo == null) {
                                    var22 = areaHor2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = areaHor2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var var413: Float;
                                    var413 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = areaHor2.relativeTo;
                                    var22 = var413 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var var424: Float;
                                if (areaHor2.relativeTo == null) {
                                    var424 = areaHor2.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = areaHor2.relativeTo;
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = areaHor2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var var438: Float;
                                        var438 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = areaHor2.relativeTo;
                                        var424 = var438 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = areaHor2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var var452: Float;
                                        var452 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        var424 = var452 * 24.0 - relativeTo31.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                var o1Cx9: Int;
                                o1Cx9 = o1.cx;
                                var o1Cx10: Float;
                                o1Cx10 = o1.cx;
                                var o1Xr5: Float;
                                o1Xr5 = o1.xr;
                                var var466: Float;
                                var466 = (o1Cx10 + o1.xr) * 24.0;
                                var o1Cy9: Int;
                                o1Cy9 = o1.cy;
                                var o1Cy10: Float;
                                o1Cy10 = o1.cy;
                                var o1Yr5: Float;
                                o1Yr5 = o1.yr;
                                var var472: Float;
                                var472 = (o1Cy10 + o1.yr) * 24.0;
                                var o1Hei9: Float;
                                o1Hei9 = o1.hei;
                                var var476: Float;
                                var476 = var472 - o1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = areaHor2.widPx;
                                var var489: Float;
                                var489 = areaHor2.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius5: Float;
                                o1Radius5 = o1.radius;
                                var var491: Float;
                                var491 = var489 + o1.radius;
                                var widPx9: Float;
                                widPx9 = areaHor2.widPx;
                                var var493: Float;
                                var493 = areaHor2.widPx / 24.0;
                                var o1Radius6: Float;
                                o1Radius6 = o1.radius;
                                var60 = (var22 - var466) * (var22 - var466) + (var424 - var476) * (var424 - var476) <= var491 * (var493 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var504: Float;
                                if (areaHor2.relativeTo == null) {
                                    var504 = areaHor2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = areaHor2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var var509: Float;
                                    var509 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = areaHor2.relativeTo;
                                    var504 = var509 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                var o1Cx11: Int;
                                o1Cx11 = o1.cx;
                                var o1Cx12: Float;
                                o1Cx12 = o1.cx;
                                var o1Xr6: Float;
                                o1Xr6 = o1.xr;
                                var var523: Float;
                                var523 = (o1Cx12 + o1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = areaHor2.widPx;
                                var var527: Float;
                                var527 = var504 - areaHor2.widPx * 0.5;
                                var o1Radius7: Float;
                                o1Radius7 = o1.radius;
                                var var562: Bool;
                                if (var523 >= var527 - o1.radius * 0.75) {
                                    var var534: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var534 = areaHor2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = areaHor2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var var539: Float;
                                        var539 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = areaHor2.relativeTo;
                                        var534 = var539 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    var o1Cx13: Int;
                                    o1Cx13 = o1.cx;
                                    var o1Cx14: Float;
                                    o1Cx14 = o1.cx;
                                    var o1Xr7: Float;
                                    o1Xr7 = o1.xr;
                                    var var551: Float;
                                    var551 = o1Cx14 + o1.xr;
                                    var widPx11: Float;
                                    widPx11 = areaHor2.widPx;
                                    var var557: Float;
                                    var557 = var534 + areaHor2.widPx * 0.5;
                                    var o1Radius8: Float;
                                    o1Radius8 = o1.radius;
                                    var562 = var551 * 24.0 < var557 + o1.radius * 0.75;
                                } else {
                                    var562 = false;
                                }
                                var var620: Bool;
                                if (var562) {
                                    var var565: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var565 = areaHor2.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = areaHor2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var var579: Float;
                                            var579 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = areaHor2.relativeTo;
                                            var565 = var579 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = areaHor2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var var593: Float;
                                            var593 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            var565 = var593 * 24.0 - relativeTo39.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy11: Int;
                                    o1Cy11 = o1.cy;
                                    var o1Cy12: Float;
                                    o1Cy12 = o1.cy;
                                    var o1Yr6: Float;
                                    o1Yr6 = o1.yr;
                                    var var607: Float;
                                    var607 = (o1Cy12 + o1.yr) * 24.0;
                                    var o1Hei10: Float;
                                    o1Hei10 = o1.hei;
                                    var var611: Float;
                                    var611 = var607 - o1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = areaHor2.heiPx;
                                    var var615: Float;
                                    var615 = var565 - areaHor2.heiPx * 0.5;
                                    var o1Radius9: Float;
                                    o1Radius9 = o1.radius;
                                    var620 = var611 >= var615 - o1.radius * 0.75;
                                } else {
                                    var620 = false;
                                }
                                if (var620) {
                                    var var623: Float;
                                    if (areaHor2.relativeTo == null) {
                                        var623 = areaHor2.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = areaHor2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var var637: Float;
                                            var637 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = areaHor2.relativeTo;
                                            var623 = var637 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = areaHor2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var var651: Float;
                                            var651 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            var623 = var651 * 24.0 - relativeTo43.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    var o1Cy13: Int;
                                    o1Cy13 = o1.cy;
                                    var o1Cy14: Float;
                                    o1Cy14 = o1.cy;
                                    var o1Yr7: Float;
                                    o1Yr7 = o1.yr;
                                    var var665: Float;
                                    var665 = (o1Cy14 + o1.yr) * 24.0;
                                    var o1Hei11: Float;
                                    o1Hei11 = o1.hei;
                                    var var669: Float;
                                    var669 = var665 - o1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = areaHor2.heiPx;
                                    var var673: Float;
                                    var673 = var623 + areaHor2.heiPx * 0.5;
                                    var o1Radius10: Float;
                                    o1Radius10 = o1.radius;
                                    var60 = var669 < var673 + o1.radius * 0.75;
                                } else {
                                    var60 = false;
                                }
                            }
                        }
                    } else {
                        var60 = false;
                    }
                } else {
                    var60 = false;
                }
                if (var60 && o1.canBeHitBy(this) && o1.canBeDetected()) {
                    var oldSkill2: OldSkill;
                    oldSkill2 = super.getOldSkill("cc1");
                    oldSkill2.prepare(null);
                    break;
                }
                var oldSkill3: OldSkill;
                oldSkill3 = super.getOldSkill("ccTop");
                var isReady3: Bool;
                isReady3 = oldSkill3.isReady();
                var var694: Bool;
                if (isReady3) {
                    var areaVertUp2: tool.Area;
                    areaVertUp2 = this.areaVertUp;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertUp2.isCircle) {
                                var var698: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var698 = areaVertUp2.x;
                                } else {
                                    var relativeTo44: Entity;
                                    relativeTo44 = areaVertUp2.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo44.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo44.cx;
                                    var xr9: Float;
                                    xr9 = relativeTo44.xr;
                                    var var705: Float;
                                    var705 = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity;
                                    relativeTo45 = areaVertUp2.relativeTo;
                                    var698 = var705 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                var o1Cx15: Int;
                                o1Cx15 = o1.cx;
                                var o1Cx16: Float;
                                o1Cx16 = o1.cx;
                                var o1Xr8: Float;
                                o1Xr8 = o1.xr;
                                var var716: Float;
                                var716 = (o1Cx16 + o1.xr) * 24.0;
                                var o1Radius11: Float;
                                o1Radius11 = o1.radius;
                                var var718: Float;
                                var718 = var716 - o1.radius;
                                var widPx12: Float;
                                widPx12 = areaVertUp2.widPx;
                                var var761: Bool;
                                if (var698 >= var718 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var730: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var730 = areaVertUp2.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = areaVertUp2.relativeTo;
                                        var cx18: Int;
                                        cx18 = relativeTo46.cx;
                                        var cx19: Float;
                                        cx19 = relativeTo46.cx;
                                        var xr10: Float;
                                        xr10 = relativeTo46.xr;
                                        var var737: Float;
                                        var737 = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = areaVertUp2.relativeTo;
                                        var730 = var737 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx17: Int;
                                    o1Cx17 = o1.cx;
                                    var o1Cx18: Float;
                                    o1Cx18 = o1.cx;
                                    var o1Xr9: Float;
                                    o1Xr9 = o1.xr;
                                    var var748: Float;
                                    var748 = (o1Cx18 + o1.xr) * 24.0;
                                    var o1Radius12: Float;
                                    o1Radius12 = o1.radius;
                                    var var750: Float;
                                    var750 = var748 + o1.radius;
                                    var widPx13: Float;
                                    widPx13 = areaVertUp2.widPx;
                                    var761 = var730 < var750 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var761 = false;
                                }
                                var var34: Bool;
                                if (var761) {
                                    var var763: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var763 = areaVertUp2.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = areaVertUp2.relativeTo;
                                            var cy30: Int;
                                            cy30 = relativeTo49.cy;
                                            var cy31: Float;
                                            cy31 = relativeTo49.cy;
                                            var yr16: Float;
                                            yr16 = relativeTo49.yr;
                                            var var779: Float;
                                            var779 = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = areaVertUp2.relativeTo;
                                            var763 = var779 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = areaVertUp2.relativeTo;
                                            var cy32: Int;
                                            cy32 = relativeTo51.cy;
                                            var cy33: Float;
                                            cy33 = relativeTo51.cy;
                                            var yr17: Float;
                                            yr17 = relativeTo51.yr;
                                            var var792: Float;
                                            var792 = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = relativeTo51.hei;
                                            var763 = var792 - relativeTo51.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy15: Int;
                                    o1Cy15 = o1.cy;
                                    var o1Cy16: Float;
                                    o1Cy16 = o1.cy;
                                    var o1Yr8: Float;
                                    o1Yr8 = o1.yr;
                                    var var803: Float;
                                    var803 = (o1Cy16 + o1.yr) * 24.0;
                                    var o1Hei12: Float;
                                    o1Hei12 = o1.hei;
                                    var var807: Float;
                                    var807 = var803 - o1.hei * 0.5;
                                    var o1Hei13: Float;
                                    o1Hei13 = o1.hei;
                                    var var811: Float;
                                    var811 = var807 - o1.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = areaVertUp2.widPx;
                                    var34 = var763 >= var811 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                if (var34) {
                                    var var823: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var823 = areaVertUp2.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = areaVertUp2.relativeTo;
                                            var cy34: Int;
                                            cy34 = relativeTo53.cy;
                                            var cy35: Float;
                                            cy35 = relativeTo53.cy;
                                            var yr18: Float;
                                            yr18 = relativeTo53.yr;
                                            var var839: Float;
                                            var839 = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = areaVertUp2.relativeTo;
                                            var823 = var839 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = areaVertUp2.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo55.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo55.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo55.yr;
                                            var var852: Float;
                                            var852 = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = relativeTo55.hei;
                                            var823 = var852 - relativeTo55.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy17: Int;
                                    o1Cy17 = o1.cy;
                                    var o1Cy18: Float;
                                    o1Cy18 = o1.cy;
                                    var o1Yr9: Float;
                                    o1Yr9 = o1.yr;
                                    var var863: Float;
                                    var863 = (o1Cy18 + o1.yr) * 24.0;
                                    var o1Hei14: Float;
                                    o1Hei14 = o1.hei;
                                    var var867: Float;
                                    var867 = var863 - o1.hei * 0.5;
                                    var o1Hei15: Float;
                                    o1Hei15 = o1.hei;
                                    var var871: Float;
                                    var871 = var867 + o1.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = areaVertUp2.widPx;
                                    var694 = var823 < var871 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var694 = false;
                                }
                            } else {
                                var var885: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var885 = areaVertUp2.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = areaVertUp2.relativeTo;
                                    var cx20: Int;
                                    cx20 = relativeTo56.cx;
                                    var cx21: Float;
                                    cx21 = relativeTo56.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo56.xr;
                                    var var892: Float;
                                    var892 = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = areaVertUp2.relativeTo;
                                    var885 = var892 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                var o1Cx19: Int;
                                o1Cx19 = o1.cx;
                                var o1Cx20: Float;
                                o1Cx20 = o1.cx;
                                var o1Xr10: Float;
                                o1Xr10 = o1.xr;
                                var var903: Float;
                                var903 = (o1Cx20 + o1.xr) * 24.0;
                                var o1Radius13: Float;
                                o1Radius13 = o1.radius;
                                var var905: Float;
                                var905 = var903 - o1.radius;
                                var widPx16: Float;
                                widPx16 = areaVertUp2.widPx;
                                var var936: Bool;
                                if (var885 >= var905 - areaVertUp2.widPx * 0.5) {
                                    var var911: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var911 = areaVertUp2.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = areaVertUp2.relativeTo;
                                        var cx22: Int;
                                        cx22 = relativeTo58.cx;
                                        var cx23: Float;
                                        cx23 = relativeTo58.cx;
                                        var xr12: Float;
                                        xr12 = relativeTo58.xr;
                                        var var918: Float;
                                        var918 = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = areaVertUp2.relativeTo;
                                        var911 = var918 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx21: Int;
                                    o1Cx21 = o1.cx;
                                    var o1Cx22: Float;
                                    o1Cx22 = o1.cx;
                                    var o1Xr11: Float;
                                    o1Xr11 = o1.xr;
                                    var var929: Float;
                                    var929 = (o1Cx22 + o1.xr) * 24.0;
                                    var o1Radius14: Float;
                                    o1Radius14 = o1.radius;
                                    var var931: Float;
                                    var931 = var929 + o1.radius;
                                    var widPx17: Float;
                                    widPx17 = areaVertUp2.widPx;
                                    var936 = var911 < var931 + areaVertUp2.widPx * 0.5;
                                } else {
                                    var936 = false;
                                }
                                var var991: Bool;
                                if (var936) {
                                    var var938: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var938 = areaVertUp2.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = areaVertUp2.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo61.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo61.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo61.yr;
                                            var var954: Float;
                                            var954 = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = areaVertUp2.relativeTo;
                                            var938 = var954 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = areaVertUp2.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo63.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo63.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo63.yr;
                                            var var967: Float;
                                            var967 = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = relativeTo63.hei;
                                            var938 = var967 - relativeTo63.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy19: Int;
                                    o1Cy19 = o1.cy;
                                    var o1Cy20: Float;
                                    o1Cy20 = o1.cy;
                                    var o1Yr10: Float;
                                    o1Yr10 = o1.yr;
                                    var var978: Float;
                                    var978 = (o1Cy20 + o1.yr) * 24.0;
                                    var o1Hei16: Float;
                                    o1Hei16 = o1.hei;
                                    var var982: Float;
                                    var982 = var978 - o1.hei * 0.5;
                                    var o1Hei17: Float;
                                    o1Hei17 = o1.hei;
                                    var var986: Float;
                                    var986 = var982 - o1.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = areaVertUp2.heiPx;
                                    var991 = var938 >= var986 - areaVertUp2.heiPx * 0.5;
                                } else {
                                    var991 = false;
                                }
                                if (var991) {
                                    var var993: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var993 = areaVertUp2.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = areaVertUp2.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo65.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo65.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo65.yr;
                                            var var1009: Float;
                                            var1009 = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = areaVertUp2.relativeTo;
                                            var993 = var1009 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = areaVertUp2.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo67.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo67.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo67.yr;
                                            var var1022: Float;
                                            var1022 = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo67.hei;
                                            var993 = var1022 - relativeTo67.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy21: Int;
                                    o1Cy21 = o1.cy;
                                    var o1Cy22: Float;
                                    o1Cy22 = o1.cy;
                                    var o1Yr11: Float;
                                    o1Yr11 = o1.yr;
                                    var var1033: Float;
                                    var1033 = (o1Cy22 + o1.yr) * 24.0;
                                    var o1Hei18: Float;
                                    o1Hei18 = o1.hei;
                                    var var1037: Float;
                                    var1037 = var1033 - o1.hei * 0.5;
                                    var o1Hei19: Float;
                                    o1Hei19 = o1.hei;
                                    var var1041: Float;
                                    var1041 = var1037 + o1.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = areaVertUp2.heiPx;
                                    var694 = var993 < var1041 + areaVertUp2.heiPx * 0.5;
                                } else {
                                    var694 = false;
                                }
                            }
                        } else {
                            if (areaVertUp2.isCircle) {
                                var var1051: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var1051 = areaVertUp2.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = areaVertUp2.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo68.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo68.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo68.xr;
                                    var var1056: Float;
                                    var1056 = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = areaVertUp2.relativeTo;
                                    var1051 = var1056 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                var var1067: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var1067 = areaVertUp2.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = areaVertUp2.relativeTo;
                                    if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = areaVertUp2.relativeTo;
                                        var cy46: Int;
                                        cy46 = relativeTo71.cy;
                                        var cy47: Float;
                                        cy47 = relativeTo71.cy;
                                        var yr24: Float;
                                        yr24 = relativeTo71.yr;
                                        var var1081: Float;
                                        var1081 = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = areaVertUp2.relativeTo;
                                        var1067 = var1081 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = areaVertUp2.relativeTo;
                                        var cy48: Int;
                                        cy48 = relativeTo73.cy;
                                        var cy49: Float;
                                        cy49 = relativeTo73.cy;
                                        var yr25: Float;
                                        yr25 = relativeTo73.yr;
                                        var var1095: Float;
                                        var1095 = cy49 + relativeTo73.yr;
                                        var hei13: Float;
                                        hei13 = relativeTo73.hei;
                                        var1067 = var1095 * 24.0 - relativeTo73.hei * 0.5 + areaVertUp2.y;
                                    }
                                }
                                var o1Cx23: Int;
                                o1Cx23 = o1.cx;
                                var o1Cx24: Float;
                                o1Cx24 = o1.cx;
                                var o1Xr12: Float;
                                o1Xr12 = o1.xr;
                                var var1109: Float;
                                var1109 = (o1Cx24 + o1.xr) * 24.0;
                                var o1Cy23: Int;
                                o1Cy23 = o1.cy;
                                var o1Cy24: Float;
                                o1Cy24 = o1.cy;
                                var o1Yr12: Float;
                                o1Yr12 = o1.yr;
                                var var1115: Float;
                                var1115 = (o1Cy24 + o1.yr) * 24.0;
                                var o1Hei20: Float;
                                o1Hei20 = o1.hei;
                                var var1119: Float;
                                var1119 = var1115 - o1.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = areaVertUp2.widPx;
                                var var1133: Float;
                                var1133 = areaVertUp2.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius15: Float;
                                o1Radius15 = o1.radius;
                                var var1135: Float;
                                var1135 = var1133 + o1.radius;
                                var widPx19: Float;
                                widPx19 = areaVertUp2.widPx;
                                var var1138: Float;
                                var1138 = areaVertUp2.widPx / 24.0;
                                var o1Radius16: Float;
                                o1Radius16 = o1.radius;
                                var694 = (var1051 - var1109) * (var1051 - var1109) + (var1067 - var1119) * (var1067 - var1119) <= var1135 * (var1138 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var1149: Float;
                                if (areaVertUp2.relativeTo == null) {
                                    var1149 = areaVertUp2.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = areaVertUp2.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo74.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo74.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo74.xr;
                                    var var1154: Float;
                                    var1154 = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = areaVertUp2.relativeTo;
                                    var1149 = var1154 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                var o1Cx25: Int;
                                o1Cx25 = o1.cx;
                                var o1Cx26: Float;
                                o1Cx26 = o1.cx;
                                var o1Xr13: Float;
                                o1Xr13 = o1.xr;
                                var var1168: Float;
                                var1168 = (o1Cx26 + o1.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = areaVertUp2.widPx;
                                var var1172: Float;
                                var1172 = var1149 - areaVertUp2.widPx * 0.5;
                                var o1Radius17: Float;
                                o1Radius17 = o1.radius;
                                var var1207: Bool;
                                if (var1168 >= var1172 - o1.radius * 0.75) {
                                    var var1179: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var1179 = areaVertUp2.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = areaVertUp2.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo76.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo76.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo76.xr;
                                        var var1184: Float;
                                        var1184 = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = areaVertUp2.relativeTo;
                                        var1179 = var1184 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    var o1Cx27: Int;
                                    o1Cx27 = o1.cx;
                                    var o1Cx28: Float;
                                    o1Cx28 = o1.cx;
                                    var o1Xr14: Float;
                                    o1Xr14 = o1.xr;
                                    var var1196: Float;
                                    var1196 = o1Cx28 + o1.xr;
                                    var widPx21: Float;
                                    widPx21 = areaVertUp2.widPx;
                                    var var1202: Float;
                                    var1202 = var1179 + areaVertUp2.widPx * 0.5;
                                    var o1Radius18: Float;
                                    o1Radius18 = o1.radius;
                                    var1207 = var1196 * 24.0 < var1202 + o1.radius * 0.75;
                                } else {
                                    var1207 = false;
                                }
                                var var1265: Bool;
                                if (var1207) {
                                    var var1210: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var1210 = areaVertUp2.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = areaVertUp2.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo79.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo79.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo79.yr;
                                            var var1224: Float;
                                            var1224 = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = areaVertUp2.relativeTo;
                                            var1210 = var1224 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = areaVertUp2.relativeTo;
                                            var cy52: Int;
                                            cy52 = relativeTo81.cy;
                                            var cy53: Float;
                                            cy53 = relativeTo81.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo81.yr;
                                            var var1238: Float;
                                            var1238 = cy53 + relativeTo81.yr;
                                            var hei14: Float;
                                            hei14 = relativeTo81.hei;
                                            var1210 = var1238 * 24.0 - relativeTo81.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy25: Int;
                                    o1Cy25 = o1.cy;
                                    var o1Cy26: Float;
                                    o1Cy26 = o1.cy;
                                    var o1Yr13: Float;
                                    o1Yr13 = o1.yr;
                                    var var1252: Float;
                                    var1252 = (o1Cy26 + o1.yr) * 24.0;
                                    var o1Hei21: Float;
                                    o1Hei21 = o1.hei;
                                    var var1256: Float;
                                    var1256 = var1252 - o1.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = areaVertUp2.heiPx;
                                    var var1260: Float;
                                    var1260 = var1210 - areaVertUp2.heiPx * 0.5;
                                    var o1Radius19: Float;
                                    o1Radius19 = o1.radius;
                                    var1265 = var1256 >= var1260 - o1.radius * 0.75;
                                } else {
                                    var1265 = false;
                                }
                                if (var1265) {
                                    var var1268: Float;
                                    if (areaVertUp2.relativeTo == null) {
                                        var1268 = areaVertUp2.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = areaVertUp2.relativeTo;
                                            var cy54: Int;
                                            cy54 = relativeTo83.cy;
                                            var cy55: Float;
                                            cy55 = relativeTo83.cy;
                                            var yr28: Float;
                                            yr28 = relativeTo83.yr;
                                            var var1282: Float;
                                            var1282 = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = areaVertUp2.relativeTo;
                                            var1268 = var1282 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = areaVertUp2.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo85.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo85.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo85.yr;
                                            var var1296: Float;
                                            var1296 = cy57 + relativeTo85.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo85.hei;
                                            var1268 = var1296 * 24.0 - relativeTo85.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    var o1Cy27: Int;
                                    o1Cy27 = o1.cy;
                                    var o1Cy28: Float;
                                    o1Cy28 = o1.cy;
                                    var o1Yr14: Float;
                                    o1Yr14 = o1.yr;
                                    var var1310: Float;
                                    var1310 = (o1Cy28 + o1.yr) * 24.0;
                                    var o1Hei22: Float;
                                    o1Hei22 = o1.hei;
                                    var var1314: Float;
                                    var1314 = var1310 - o1.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = areaVertUp2.heiPx;
                                    var var1318: Float;
                                    var1318 = var1268 + areaVertUp2.heiPx * 0.5;
                                    var o1Radius20: Float;
                                    o1Radius20 = o1.radius;
                                    var694 = var1314 < var1318 + o1.radius * 0.75;
                                } else {
                                    var694 = false;
                                }
                            }
                        }
                    } else {
                        var694 = false;
                    }
                } else {
                    var694 = false;
                }
                if (var694 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && o1.get_pf() != super.get_pf()) {
                    var oldSkill4: OldSkill;
                    oldSkill4 = super.getOldSkill("ccTop");
                    oldSkill4.prepare(null);
                    break;
                }
                var oldSkill5: OldSkill;
                oldSkill5 = super.getOldSkill("ccBot");
                var isReady4: Bool;
                isReady4 = oldSkill5.isReady();
                var var1341: Bool;
                if (isReady4) {
                    var areaVertBot2: tool.Area;
                    areaVertBot2 = this.areaVertBot;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertBot2.isCircle) {
                                var var1345: Float;
                                if (areaVertBot2.relativeTo == null) {
                                    var1345 = areaVertBot2.x;
                                } else {
                                    var relativeTo86: Entity;
                                    relativeTo86 = areaVertBot2.relativeTo;
                                    var cx30: Int;
                                    cx30 = relativeTo86.cx;
                                    var cx31: Float;
                                    cx31 = relativeTo86.cx;
                                    var xr16: Float;
                                    xr16 = relativeTo86.xr;
                                    var var1352: Float;
                                    var1352 = (cx31 + relativeTo86.xr) * 24.0;
                                    var relativeTo87: Entity;
                                    relativeTo87 = areaVertBot2.relativeTo;
                                    var1345 = var1352 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                var o1Cx29: Int;
                                o1Cx29 = o1.cx;
                                var o1Cx30: Float;
                                o1Cx30 = o1.cx;
                                var o1Xr15: Float;
                                o1Xr15 = o1.xr;
                                var var1363: Float;
                                var1363 = (o1Cx30 + o1.xr) * 24.0;
                                var o1Radius21: Float;
                                o1Radius21 = o1.radius;
                                var var1365: Float;
                                var1365 = var1363 - o1.radius;
                                var widPx22: Float;
                                widPx22 = areaVertBot2.widPx;
                                var var1408: Bool;
                                if (var1345 >= var1365 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var1377: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1377 = areaVertBot2.x;
                                    } else {
                                        var relativeTo88: Entity;
                                        relativeTo88 = areaVertBot2.relativeTo;
                                        var cx32: Int;
                                        cx32 = relativeTo88.cx;
                                        var cx33: Float;
                                        cx33 = relativeTo88.cx;
                                        var xr17: Float;
                                        xr17 = relativeTo88.xr;
                                        var var1384: Float;
                                        var1384 = (cx33 + relativeTo88.xr) * 24.0;
                                        var relativeTo89: Entity;
                                        relativeTo89 = areaVertBot2.relativeTo;
                                        var1377 = var1384 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx31: Int;
                                    o1Cx31 = o1.cx;
                                    var o1Cx32: Float;
                                    o1Cx32 = o1.cx;
                                    var o1Xr16: Float;
                                    o1Xr16 = o1.xr;
                                    var var1395: Float;
                                    var1395 = (o1Cx32 + o1.xr) * 24.0;
                                    var o1Radius22: Float;
                                    o1Radius22 = o1.radius;
                                    var var1397: Float;
                                    var1397 = var1395 + o1.radius;
                                    var widPx23: Float;
                                    widPx23 = areaVertBot2.widPx;
                                    var1408 = var1377 < var1397 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1408 = false;
                                }
                                var var37: Bool;
                                if (var1408) {
                                    var var1410: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1410 = areaVertBot2.y;
                                    } else {
                                        var relativeTo90: Entity;
                                        relativeTo90 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo91: Entity;
                                            relativeTo91 = areaVertBot2.relativeTo;
                                            var cy58: Int;
                                            cy58 = relativeTo91.cy;
                                            var cy59: Float;
                                            cy59 = relativeTo91.cy;
                                            var yr30: Float;
                                            yr30 = relativeTo91.yr;
                                            var var1426: Float;
                                            var1426 = (cy59 + relativeTo91.yr) * 24.0;
                                            var relativeTo92: Entity;
                                            relativeTo92 = areaVertBot2.relativeTo;
                                            var1410 = var1426 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo93: Entity;
                                            relativeTo93 = areaVertBot2.relativeTo;
                                            var cy60: Int;
                                            cy60 = relativeTo93.cy;
                                            var cy61: Float;
                                            cy61 = relativeTo93.cy;
                                            var yr31: Float;
                                            yr31 = relativeTo93.yr;
                                            var var1439: Float;
                                            var1439 = (cy61 + relativeTo93.yr) * 24.0;
                                            var hei16: Float;
                                            hei16 = relativeTo93.hei;
                                            var1410 = var1439 - relativeTo93.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy29: Int;
                                    o1Cy29 = o1.cy;
                                    var o1Cy30: Float;
                                    o1Cy30 = o1.cy;
                                    var o1Yr15: Float;
                                    o1Yr15 = o1.yr;
                                    var var1450: Float;
                                    var1450 = (o1Cy30 + o1.yr) * 24.0;
                                    var o1Hei23: Float;
                                    o1Hei23 = o1.hei;
                                    var var1454: Float;
                                    var1454 = var1450 - o1.hei * 0.5;
                                    var o1Hei24: Float;
                                    o1Hei24 = o1.hei;
                                    var var1458: Float;
                                    var1458 = var1454 - o1.hei * 0.5;
                                    var widPx24: Float;
                                    widPx24 = areaVertBot2.widPx;
                                    var37 = var1410 >= var1458 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var37 = false;
                                }
                                if (var37) {
                                    var var1470: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1470 = areaVertBot2.y;
                                    } else {
                                        var relativeTo94: Entity;
                                        relativeTo94 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo95: Entity;
                                            relativeTo95 = areaVertBot2.relativeTo;
                                            var cy62: Int;
                                            cy62 = relativeTo95.cy;
                                            var cy63: Float;
                                            cy63 = relativeTo95.cy;
                                            var yr32: Float;
                                            yr32 = relativeTo95.yr;
                                            var var1486: Float;
                                            var1486 = (cy63 + relativeTo95.yr) * 24.0;
                                            var relativeTo96: Entity;
                                            relativeTo96 = areaVertBot2.relativeTo;
                                            var1470 = var1486 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo97: Entity;
                                            relativeTo97 = areaVertBot2.relativeTo;
                                            var cy64: Int;
                                            cy64 = relativeTo97.cy;
                                            var cy65: Float;
                                            cy65 = relativeTo97.cy;
                                            var yr33: Float;
                                            yr33 = relativeTo97.yr;
                                            var var1499: Float;
                                            var1499 = (cy65 + relativeTo97.yr) * 24.0;
                                            var hei17: Float;
                                            hei17 = relativeTo97.hei;
                                            var1470 = var1499 - relativeTo97.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy31: Int;
                                    o1Cy31 = o1.cy;
                                    var o1Cy32: Float;
                                    o1Cy32 = o1.cy;
                                    var o1Yr16: Float;
                                    o1Yr16 = o1.yr;
                                    var var1510: Float;
                                    var1510 = (o1Cy32 + o1.yr) * 24.0;
                                    var o1Hei25: Float;
                                    o1Hei25 = o1.hei;
                                    var var1514: Float;
                                    var1514 = var1510 - o1.hei * 0.5;
                                    var o1Hei26: Float;
                                    o1Hei26 = o1.hei;
                                    var var1518: Float;
                                    var1518 = var1514 + o1.hei * 0.5;
                                    var widPx25: Float;
                                    widPx25 = areaVertBot2.widPx;
                                    var1341 = var1470 < var1518 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1341 = false;
                                }
                            } else {
                                var var1532: Float;
                                if (areaVertBot2.relativeTo == null) {
                                    var1532 = areaVertBot2.x;
                                } else {
                                    var relativeTo98: Entity;
                                    relativeTo98 = areaVertBot2.relativeTo;
                                    var cx34: Int;
                                    cx34 = relativeTo98.cx;
                                    var cx35: Float;
                                    cx35 = relativeTo98.cx;
                                    var xr18: Float;
                                    xr18 = relativeTo98.xr;
                                    var var1539: Float;
                                    var1539 = (cx35 + relativeTo98.xr) * 24.0;
                                    var relativeTo99: Entity;
                                    relativeTo99 = areaVertBot2.relativeTo;
                                    var1532 = var1539 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                var o1Cx33: Int;
                                o1Cx33 = o1.cx;
                                var o1Cx34: Float;
                                o1Cx34 = o1.cx;
                                var o1Xr17: Float;
                                o1Xr17 = o1.xr;
                                var var1550: Float;
                                var1550 = (o1Cx34 + o1.xr) * 24.0;
                                var o1Radius23: Float;
                                o1Radius23 = o1.radius;
                                var var1552: Float;
                                var1552 = var1550 - o1.radius;
                                var widPx26: Float;
                                widPx26 = areaVertBot2.widPx;
                                var var1583: Bool;
                                if (var1532 >= var1552 - areaVertBot2.widPx * 0.5) {
                                    var var1558: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1558 = areaVertBot2.x;
                                    } else {
                                        var relativeTo100: Entity;
                                        relativeTo100 = areaVertBot2.relativeTo;
                                        var cx36: Int;
                                        cx36 = relativeTo100.cx;
                                        var cx37: Float;
                                        cx37 = relativeTo100.cx;
                                        var xr19: Float;
                                        xr19 = relativeTo100.xr;
                                        var var1565: Float;
                                        var1565 = (cx37 + relativeTo100.xr) * 24.0;
                                        var relativeTo101: Entity;
                                        relativeTo101 = areaVertBot2.relativeTo;
                                        var1558 = var1565 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx35: Int;
                                    o1Cx35 = o1.cx;
                                    var o1Cx36: Float;
                                    o1Cx36 = o1.cx;
                                    var o1Xr18: Float;
                                    o1Xr18 = o1.xr;
                                    var var1576: Float;
                                    var1576 = (o1Cx36 + o1.xr) * 24.0;
                                    var o1Radius24: Float;
                                    o1Radius24 = o1.radius;
                                    var var1578: Float;
                                    var1578 = var1576 + o1.radius;
                                    var widPx27: Float;
                                    widPx27 = areaVertBot2.widPx;
                                    var1583 = var1558 < var1578 + areaVertBot2.widPx * 0.5;
                                } else {
                                    var1583 = false;
                                }
                                var var1638: Bool;
                                if (var1583) {
                                    var var1585: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1585 = areaVertBot2.y;
                                    } else {
                                        var relativeTo102: Entity;
                                        relativeTo102 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo103: Entity;
                                            relativeTo103 = areaVertBot2.relativeTo;
                                            var cy66: Int;
                                            cy66 = relativeTo103.cy;
                                            var cy67: Float;
                                            cy67 = relativeTo103.cy;
                                            var yr34: Float;
                                            yr34 = relativeTo103.yr;
                                            var var1601: Float;
                                            var1601 = (cy67 + relativeTo103.yr) * 24.0;
                                            var relativeTo104: Entity;
                                            relativeTo104 = areaVertBot2.relativeTo;
                                            var1585 = var1601 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo105: Entity;
                                            relativeTo105 = areaVertBot2.relativeTo;
                                            var cy68: Int;
                                            cy68 = relativeTo105.cy;
                                            var cy69: Float;
                                            cy69 = relativeTo105.cy;
                                            var yr35: Float;
                                            yr35 = relativeTo105.yr;
                                            var var1614: Float;
                                            var1614 = (cy69 + relativeTo105.yr) * 24.0;
                                            var hei18: Float;
                                            hei18 = relativeTo105.hei;
                                            var1585 = var1614 - relativeTo105.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy33: Int;
                                    o1Cy33 = o1.cy;
                                    var o1Cy34: Float;
                                    o1Cy34 = o1.cy;
                                    var o1Yr17: Float;
                                    o1Yr17 = o1.yr;
                                    var var1625: Float;
                                    var1625 = (o1Cy34 + o1.yr) * 24.0;
                                    var o1Hei27: Float;
                                    o1Hei27 = o1.hei;
                                    var var1629: Float;
                                    var1629 = var1625 - o1.hei * 0.5;
                                    var o1Hei28: Float;
                                    o1Hei28 = o1.hei;
                                    var var1633: Float;
                                    var1633 = var1629 - o1.hei * 0.5;
                                    var heiPx10: Float;
                                    heiPx10 = areaVertBot2.heiPx;
                                    var1638 = var1585 >= var1633 - areaVertBot2.heiPx * 0.5;
                                } else {
                                    var1638 = false;
                                }
                                if (var1638) {
                                    var var1640: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1640 = areaVertBot2.y;
                                    } else {
                                        var relativeTo106: Entity;
                                        relativeTo106 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo107: Entity;
                                            relativeTo107 = areaVertBot2.relativeTo;
                                            var cy70: Int;
                                            cy70 = relativeTo107.cy;
                                            var cy71: Float;
                                            cy71 = relativeTo107.cy;
                                            var yr36: Float;
                                            yr36 = relativeTo107.yr;
                                            var var1656: Float;
                                            var1656 = (cy71 + relativeTo107.yr) * 24.0;
                                            var relativeTo108: Entity;
                                            relativeTo108 = areaVertBot2.relativeTo;
                                            var1640 = var1656 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo109: Entity;
                                            relativeTo109 = areaVertBot2.relativeTo;
                                            var cy72: Int;
                                            cy72 = relativeTo109.cy;
                                            var cy73: Float;
                                            cy73 = relativeTo109.cy;
                                            var yr37: Float;
                                            yr37 = relativeTo109.yr;
                                            var var1669: Float;
                                            var1669 = (cy73 + relativeTo109.yr) * 24.0;
                                            var hei19: Float;
                                            hei19 = relativeTo109.hei;
                                            var1640 = var1669 - relativeTo109.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy35: Int;
                                    o1Cy35 = o1.cy;
                                    var o1Cy36: Float;
                                    o1Cy36 = o1.cy;
                                    var o1Yr18: Float;
                                    o1Yr18 = o1.yr;
                                    var var1680: Float;
                                    var1680 = (o1Cy36 + o1.yr) * 24.0;
                                    var o1Hei29: Float;
                                    o1Hei29 = o1.hei;
                                    var var1684: Float;
                                    var1684 = var1680 - o1.hei * 0.5;
                                    var o1Hei30: Float;
                                    o1Hei30 = o1.hei;
                                    var var1688: Float;
                                    var1688 = var1684 + o1.hei * 0.5;
                                    var heiPx11: Float;
                                    heiPx11 = areaVertBot2.heiPx;
                                    var1341 = var1640 < var1688 + areaVertBot2.heiPx * 0.5;
                                } else {
                                    var1341 = false;
                                }
                            }
                        } else {
                            if (areaVertBot2.isCircle) {
                                var var1698: Float;
                                if (areaVertBot2.relativeTo == null) {
                                    var1698 = areaVertBot2.x;
                                } else {
                                    var relativeTo110: Entity;
                                    relativeTo110 = areaVertBot2.relativeTo;
                                    var cx38: Int;
                                    cx38 = relativeTo110.cx;
                                    var cx39: Float;
                                    cx39 = relativeTo110.cx;
                                    var xr20: Float;
                                    xr20 = relativeTo110.xr;
                                    var var1703: Float;
                                    var1703 = cx39 + relativeTo110.xr;
                                    var relativeTo111: Entity;
                                    relativeTo111 = areaVertBot2.relativeTo;
                                    var1698 = var1703 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                var var1714: Float;
                                if (areaVertBot2.relativeTo == null) {
                                    var1714 = areaVertBot2.y;
                                } else {
                                    var relativeTo112: Entity;
                                    relativeTo112 = areaVertBot2.relativeTo;
                                    if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                        var relativeTo113: Entity;
                                        relativeTo113 = areaVertBot2.relativeTo;
                                        var cy74: Int;
                                        cy74 = relativeTo113.cy;
                                        var cy75: Float;
                                        cy75 = relativeTo113.cy;
                                        var yr38: Float;
                                        yr38 = relativeTo113.yr;
                                        var var1728: Float;
                                        var1728 = cy75 + relativeTo113.yr;
                                        var relativeTo114: Entity;
                                        relativeTo114 = areaVertBot2.relativeTo;
                                        var1714 = var1728 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                    } else {
                                        var relativeTo115: Entity;
                                        relativeTo115 = areaVertBot2.relativeTo;
                                        var cy76: Int;
                                        cy76 = relativeTo115.cy;
                                        var cy77: Float;
                                        cy77 = relativeTo115.cy;
                                        var yr39: Float;
                                        yr39 = relativeTo115.yr;
                                        var var1742: Float;
                                        var1742 = cy77 + relativeTo115.yr;
                                        var hei20: Float;
                                        hei20 = relativeTo115.hei;
                                        var1714 = var1742 * 24.0 - relativeTo115.hei * 0.5 + areaVertBot2.y;
                                    }
                                }
                                var o1Cx37: Int;
                                o1Cx37 = o1.cx;
                                var o1Cx38: Float;
                                o1Cx38 = o1.cx;
                                var o1Xr19: Float;
                                o1Xr19 = o1.xr;
                                var var1756: Float;
                                var1756 = (o1Cx38 + o1.xr) * 24.0;
                                var o1Cy37: Int;
                                o1Cy37 = o1.cy;
                                var o1Cy38: Float;
                                o1Cy38 = o1.cy;
                                var o1Yr19: Float;
                                o1Yr19 = o1.yr;
                                var var1762: Float;
                                var1762 = (o1Cy38 + o1.yr) * 24.0;
                                var o1Hei31: Float;
                                o1Hei31 = o1.hei;
                                var var1766: Float;
                                var1766 = var1762 - o1.hei * 0.5;
                                var widPx28: Float;
                                widPx28 = areaVertBot2.widPx;
                                var var1780: Float;
                                var1780 = areaVertBot2.widPx / 24.0 * 24.0 * 0.5;
                                var o1Radius25: Float;
                                o1Radius25 = o1.radius;
                                var var1782: Float;
                                var1782 = var1780 + o1.radius;
                                var widPx29: Float;
                                widPx29 = areaVertBot2.widPx;
                                var var1785: Float;
                                var1785 = areaVertBot2.widPx / 24.0;
                                var o1Radius26: Float;
                                o1Radius26 = o1.radius;
                                var1341 = (var1698 - var1756) * (var1698 - var1756) + (var1714 - var1766) * (var1714 - var1766) <= var1782 * (var1785 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var1796: Float;
                                if (areaVertBot2.relativeTo == null) {
                                    var1796 = areaVertBot2.x;
                                } else {
                                    var relativeTo116: Entity;
                                    relativeTo116 = areaVertBot2.relativeTo;
                                    var cx40: Int;
                                    cx40 = relativeTo116.cx;
                                    var cx41: Float;
                                    cx41 = relativeTo116.cx;
                                    var xr21: Float;
                                    xr21 = relativeTo116.xr;
                                    var var1801: Float;
                                    var1801 = cx41 + relativeTo116.xr;
                                    var relativeTo117: Entity;
                                    relativeTo117 = areaVertBot2.relativeTo;
                                    var1796 = var1801 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                var o1Cx39: Int;
                                o1Cx39 = o1.cx;
                                var o1Cx40: Float;
                                o1Cx40 = o1.cx;
                                var o1Xr20: Float;
                                o1Xr20 = o1.xr;
                                var var1815: Float;
                                var1815 = (o1Cx40 + o1.xr) * 24.0;
                                var widPx30: Float;
                                widPx30 = areaVertBot2.widPx;
                                var var1819: Float;
                                var1819 = var1796 - areaVertBot2.widPx * 0.5;
                                var o1Radius27: Float;
                                o1Radius27 = o1.radius;
                                var var1854: Bool;
                                if (var1815 >= var1819 - o1.radius * 0.75) {
                                    var var1826: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1826 = areaVertBot2.x;
                                    } else {
                                        var relativeTo118: Entity;
                                        relativeTo118 = areaVertBot2.relativeTo;
                                        var cx42: Int;
                                        cx42 = relativeTo118.cx;
                                        var cx43: Float;
                                        cx43 = relativeTo118.cx;
                                        var xr22: Float;
                                        xr22 = relativeTo118.xr;
                                        var var1831: Float;
                                        var1831 = cx43 + relativeTo118.xr;
                                        var relativeTo119: Entity;
                                        relativeTo119 = areaVertBot2.relativeTo;
                                        var1826 = var1831 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    var o1Cx41: Int;
                                    o1Cx41 = o1.cx;
                                    var o1Cx42: Float;
                                    o1Cx42 = o1.cx;
                                    var o1Xr21: Float;
                                    o1Xr21 = o1.xr;
                                    var var1843: Float;
                                    var1843 = o1Cx42 + o1.xr;
                                    var widPx31: Float;
                                    widPx31 = areaVertBot2.widPx;
                                    var var1849: Float;
                                    var1849 = var1826 + areaVertBot2.widPx * 0.5;
                                    var o1Radius28: Float;
                                    o1Radius28 = o1.radius;
                                    var1854 = var1843 * 24.0 < var1849 + o1.radius * 0.75;
                                } else {
                                    var1854 = false;
                                }
                                var var1912: Bool;
                                if (var1854) {
                                    var var1857: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1857 = areaVertBot2.y;
                                    } else {
                                        var relativeTo120: Entity;
                                        relativeTo120 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo121: Entity;
                                            relativeTo121 = areaVertBot2.relativeTo;
                                            var cy78: Int;
                                            cy78 = relativeTo121.cy;
                                            var cy79: Float;
                                            cy79 = relativeTo121.cy;
                                            var yr40: Float;
                                            yr40 = relativeTo121.yr;
                                            var var1871: Float;
                                            var1871 = cy79 + relativeTo121.yr;
                                            var relativeTo122: Entity;
                                            relativeTo122 = areaVertBot2.relativeTo;
                                            var1857 = var1871 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo123: Entity;
                                            relativeTo123 = areaVertBot2.relativeTo;
                                            var cy80: Int;
                                            cy80 = relativeTo123.cy;
                                            var cy81: Float;
                                            cy81 = relativeTo123.cy;
                                            var yr41: Float;
                                            yr41 = relativeTo123.yr;
                                            var var1885: Float;
                                            var1885 = cy81 + relativeTo123.yr;
                                            var hei21: Float;
                                            hei21 = relativeTo123.hei;
                                            var1857 = var1885 * 24.0 - relativeTo123.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy39: Int;
                                    o1Cy39 = o1.cy;
                                    var o1Cy40: Float;
                                    o1Cy40 = o1.cy;
                                    var o1Yr20: Float;
                                    o1Yr20 = o1.yr;
                                    var var1899: Float;
                                    var1899 = (o1Cy40 + o1.yr) * 24.0;
                                    var o1Hei32: Float;
                                    o1Hei32 = o1.hei;
                                    var var1903: Float;
                                    var1903 = var1899 - o1.hei * 0.5;
                                    var heiPx12: Float;
                                    heiPx12 = areaVertBot2.heiPx;
                                    var var1907: Float;
                                    var1907 = var1857 - areaVertBot2.heiPx * 0.5;
                                    var o1Radius29: Float;
                                    o1Radius29 = o1.radius;
                                    var1912 = var1903 >= var1907 - o1.radius * 0.75;
                                } else {
                                    var1912 = false;
                                }
                                if (var1912) {
                                    var var1915: Float;
                                    if (areaVertBot2.relativeTo == null) {
                                        var1915 = areaVertBot2.y;
                                    } else {
                                        var relativeTo124: Entity;
                                        relativeTo124 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            var relativeTo125: Entity;
                                            relativeTo125 = areaVertBot2.relativeTo;
                                            var cy82: Int;
                                            cy82 = relativeTo125.cy;
                                            var cy83: Float;
                                            cy83 = relativeTo125.cy;
                                            var yr42: Float;
                                            yr42 = relativeTo125.yr;
                                            var var1929: Float;
                                            var1929 = cy83 + relativeTo125.yr;
                                            var relativeTo126: Entity;
                                            relativeTo126 = areaVertBot2.relativeTo;
                                            var1915 = var1929 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            var relativeTo127: Entity;
                                            relativeTo127 = areaVertBot2.relativeTo;
                                            var cy84: Int;
                                            cy84 = relativeTo127.cy;
                                            var cy85: Float;
                                            cy85 = relativeTo127.cy;
                                            var yr43: Float;
                                            yr43 = relativeTo127.yr;
                                            var var1943: Float;
                                            var1943 = cy85 + relativeTo127.yr;
                                            var hei22: Float;
                                            hei22 = relativeTo127.hei;
                                            var1915 = var1943 * 24.0 - relativeTo127.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    var o1Cy41: Int;
                                    o1Cy41 = o1.cy;
                                    var o1Cy42: Float;
                                    o1Cy42 = o1.cy;
                                    var o1Yr21: Float;
                                    o1Yr21 = o1.yr;
                                    var var1957: Float;
                                    var1957 = (o1Cy42 + o1.yr) * 24.0;
                                    var o1Hei33: Float;
                                    o1Hei33 = o1.hei;
                                    var var1961: Float;
                                    var1961 = var1957 - o1.hei * 0.5;
                                    var heiPx13: Float;
                                    heiPx13 = areaVertBot2.heiPx;
                                    var var1965: Float;
                                    var1965 = var1915 + areaVertBot2.heiPx * 0.5;
                                    var o1Radius30: Float;
                                    o1Radius30 = o1.radius;
                                    var1341 = var1961 < var1965 + o1.radius * 0.75;
                                } else {
                                    var1341 = false;
                                }
                            }
                        }
                    } else {
                        var1341 = false;
                    }
                } else {
                    var1341 = false;
                }
                if (var1341 && o1.canBeHitBy(this) && o1.canBeDetected() && o1.get_pf() != null && o1.get_pf() != super.get_pf()) {
                    var oldSkill6: OldSkill;
                    oldSkill6 = super.getOldSkill("ccBot");
                    oldSkill6.prepare(null);
                    break;
                }
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Lancer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Lancer.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.bumpCCHor = 0.3;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_28174(r: __ClosureCtx_13332, announced: Float): Void {
        var var6: Bool = (switch (r) { case __ClosureCtx_13332.Ctx(__param, _, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).chargeF;
            var var18: Float = (chargeF2 > 0.0 ? (switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).framesToSec((switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).chargeF) : 0.0);
            if (var18 <= 0.32) {
                var var20: Array<Dynamic>;
                var20 = (switch (r) { case __ClosureCtx_13332.Ctx(__param, _, _): __param; });
                var20[0] = true;
                (switch (r) { case __ClosureCtx_13332.Ctx(_, _, __param): __param; })._level.fx.attackAnnounce((switch (r) { case __ClosureCtx_13332.Ctx(_, _, __param): __param; }));
            }
        }
    }

    public static function __anon_28175(atk: __ClosureCtx_13335): Void {
        (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        var fx2: Fx = (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; })._level.fx;
        var var25: Float = (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).xr;
        var var32: Float = (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).yr;
        var dir2: Int = (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).dir;
        var castSpeed: Float = (switch (atk) { case __ClosureCtx_13335.Ctx(__param, _): __param; }).getCastSpeed();
        (switch (atk) { case __ClosureCtx_13335.Ctx(_, __param): __param; }).atkFx = fx2.playEnmAnimTop("lancerFxAtk", var25 * 24.0, var32 * 24.0, dir2, cast 1, castSpeed, null);
    }

    public static function __anon_28176(inf: __ClosureCtx_13337, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        var var58: Float = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dir * (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bumpCCHor;
        var life2: Int = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).life;
        if (life2 > 0 && !(switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).destroyed) {
            var var62: Int = (var58 > 0.0 ? 1 : -1);
            var var72: Float = 0.5 + ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dx + (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            var var75: Float;
            if ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf() == null) {
                var75 = 0.0;
            } else {
                var var81: Float;
                var81 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).xr;
                var var84: Int;
                if (var62 == -1) {
                    var84 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf().left;
                } else {
                    var pf: Platform;
                    pf = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf();
                    var84 = pf.left + pf.wid - 1 + 1;
                }
                var var92: Float;
                var92 = var81 - var84;
                var75 = (var92 < 0.0 ? -var92 : var92);
            }
            if (var72 < var75) {
                (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bump(var58, 0.0, true);
            }
        }
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).lockAiS((switch (inf) { case __ClosureCtx_13337.Ctx(__param, _, _): __param; }).lockAiAfter);
        var o: tool.Team.TeamIterator;
        if ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._team == null) {
            o = null;
        } else {
            var var101: tool.Team = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._team;
            o = var101.opponentsIterator.reset(var101);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var areaHor2: tool.Area = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            var var109: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        var var112: Float;
                        if (areaHor2.relativeTo == null) {
                            var112 = areaHor2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = areaHor2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var143: Float;
                            if (areaHor2.relativeTo == null) {
                                var143 = areaHor2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = areaHor2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var38: Bool;
                        if (var34) {
                            var var175: Float;
                            if (areaHor2.relativeTo == null) {
                                var175 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = areaHor2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = areaHor2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            var var232: Float;
                            if (areaHor2.relativeTo == null) {
                                var232 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = areaHor2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = areaHor2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        var var294: Float;
                        if (areaHor2.relativeTo == null) {
                            var294 = areaHor2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = areaHor2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var345: Bool;
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            var var320: Float;
                            if (areaHor2.relativeTo == null) {
                                var320 = areaHor2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = areaHor2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        var var400: Bool;
                        if (var345) {
                            var var347: Float;
                            if (areaHor2.relativeTo == null) {
                                var347 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = areaHor2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = areaHor2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            var var402: Float;
                            if (areaHor2.relativeTo == null) {
                                var402 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = areaHor2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = areaHor2.relativeTo;
                                    var402 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var402 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            var109 = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        var var460: Float;
                        if (areaHor2.relativeTo == null) {
                            var460 = areaHor2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = areaHor2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var476: Float;
                        if (areaHor2.relativeTo == null) {
                            var476 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = areaHor2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = areaHor2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var var518: Float;
                        var518 = (o1.cx + o1.xr) * 24.0;
                        var var528: Float;
                        var528 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var557: Float;
                        if (areaHor2.relativeTo == null) {
                            var557 = areaHor2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = areaHor2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        var var615: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            var var587: Float;
                            if (areaHor2.relativeTo == null) {
                                var587 = areaHor2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = areaHor2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        var var673: Bool;
                        if (var615) {
                            var var618: Float;
                            if (areaHor2.relativeTo == null) {
                                var618 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = areaHor2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = areaHor2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            var var676: Float;
                            if (areaHor2.relativeTo == null) {
                                var676 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = areaHor2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = areaHor2.relativeTo;
                                    var676 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var676 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var109 = false;
                        }
                    }
                }
            } else {
                var109 = false;
            }
            if (var109) {
                tool.atk.AttackUtils.createFromMobAndHit((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_13337.Ctx(__param, _, _): __param; }).power, null, o1);
            }
        }
        var var738: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
        var var43: { var e: Int; var s: Int; } = null;
        var areaHor5: tool.Area = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
        var var741: Float;
        if (areaHor5.relativeTo == null) {
            var741 = areaHor5.x;
        } else {
            var relativeTo23: Entity = areaHor5.relativeTo;
            var741 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
        }
        var areaHor3: tool.Area = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
        var var761: Float;
        if (areaHor3.relativeTo == null) {
            var761 = areaHor3.x;
        } else {
            var relativeTo24: Entity = areaHor3.relativeTo;
            var761 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
        }
        var var778: Int = Std.int(var761 + areaHor3.widPx * 0.5);
        for (var779 in Std.int(var741 - areaHor5.widPx * 0.5)...var778) {
            var var45: LevelMap = ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._level == null ? null : (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._level.map);
            var var783: Int;
            var783 = Std.int(var779 / 24);
            var areaHor4: tool.Area;
            areaHor4 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            var var786: Float;
            if (areaHor4.relativeTo == null) {
                var786 = areaHor4.y;
            } else {
                if (areaHor4.relativeTo.affects[0].length > 0) {
                    var relativeTo25: Entity;
                    relativeTo25 = areaHor4.relativeTo;
                    var786 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                } else {
                    var relativeTo26: Entity;
                    relativeTo26 = areaHor4.relativeTo;
                    var786 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                }
            }
            var var821: Int;
            var821 = Std.int(var786 / 24.0);
            if (var45.hasCollEq(var783, var821, 225, 1)) {
                if (var43 == null) {
                    var var54: { var e: Int; var s: Int; };
                    var54 = { s: var779, e: 0 };
                    var43 = var54;
                    var738.push(var54);
                } else {
                    var43.e = var779;
                }
            } else {
                var43 = null;
            }
        }
        for (var841 in var738) {
            var areaHor6: tool.Area;
            areaHor6 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            var var848: Float;
            if (areaHor6.relativeTo == null) {
                var848 = areaHor6.y;
            } else {
                if (areaHor6.relativeTo.affects[0].length > 0) {
                    var relativeTo27: Entity;
                    relativeTo27 = areaHor6.relativeTo;
                    var848 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                } else {
                    var relativeTo28: Entity;
                    relativeTo28 = areaHor6.relativeTo;
                    var848 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                }
            }
            var var885: en.mob.Lancer;
            var885 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; });
            var var886: pr.Level;
            var886 = var885._level;
            var fx2: Fx;
            fx2 = var885._level.fx;
            var var890: Float;
            var890 = var841.s - 4;
            var var894: Float;
            var894 = var841.e + 4;
            var var895: en.mob.Lancer;
            var895 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; });
            var areaHor7: tool.Area;
            areaHor7 = var895.areaHor;
            fx2.lancerGoThroughWall(var890, var894, var848, var895.areaHor.heiPx * 0.25, (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dir);
        }
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).getOldSkill("cc2").prepare(null);
    }

}
