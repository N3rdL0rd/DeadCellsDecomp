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
        return ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/lancer_n.png", hxd.res.Image) : hxd.res.Image));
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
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
        var var21: Bool;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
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
        var announced: Array<Dynamic> = [false];
        var atk: OldSkill = super.createOldSkill("cc1", null);
        atk.setTimers(inf.charge, inf.coolDown, null);
        atk.hitFrame = inf.hitFrame * 2;
        atk.useSoundsFromMob(inf);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var14: Array<Dynamic> = announced;
        var14[0] = false;
        return;
    };
        atk.dynOnCharging = (__anon_28174).bind(__ClosureCtx_13332.Ctx(announced, atk, this), _);
        atk.dynOnAttackAnim = (__anon_28175).bind(__ClosureCtx_13335.Ctx(atk, this));
        atk.dynOnExecute = (__anon_28176).bind(__ClosureCtx_13337.Ctx(inf, atk, this), _);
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
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnCharging = __anon_28179;
        atk1.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
        this.atkFx = this._level.fx.playEnmAnimTop("lancerFxAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, cast 2, null);
    };
        atk1.dynOnExecute = (inf) -> {
        var var60: Float;
        var var66: Float;
        var var69: Int;
        var pf: Platform;
        var var77: Float;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var97: Float;
        var relativeTo2: Entity;
        var var128: Float;
        var relativeTo3: Entity;
        var var33: Bool;
        var var160: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var37: Bool;
        var var217: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var94: Bool;
        var var279: Float;
        var relativeTo8: Entity;
        var var305: Float;
        var relativeTo9: Entity;
        var var330: Bool;
        var var332: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var385: Bool;
        var var387: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var445: Float;
        var relativeTo14: Entity;
        var var461: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var503: Float;
        var var513: Float;
        var var542: Float;
        var relativeTo17: Entity;
        var var572: Float;
        var relativeTo18: Entity;
        var var600: Bool;
        var var603: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var658: Bool;
        var var661: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var var43: Float = this.dir * this.bumpCCHor;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var47: Int = (var43 > 0.0 ? 1 : -1);
            var var57: Float = 0.5 + (this.dx + this.bdx + (var43 < 0.0 ? -var43 : var43)) * 5.0;
            if (this.get_pf() == null) {
                var60 = 0.0;
            } else {
                var66 = this.cx + this.xr;
                if (var47 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var69 = pf.left + pf.wid - 1 + 1;
                }
                var77 = var66 - var69;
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
            o1 = o.next();
            var areaHor2: tool.Area = this.areaHor;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        if (areaHor2.relativeTo == null) {
                            var97 = areaHor2.x;
                        } else {
                            relativeTo2 = areaHor2.relativeTo;
                            var97 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var97 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var128 = areaHor2.x;
                            } else {
                                relativeTo3 = areaHor2.relativeTo;
                                var128 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var33 = var128 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var33 = false;
                        }
                        if (var33) {
                            if (areaHor2.relativeTo == null) {
                                var160 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaHor2.relativeTo;
                                    var160 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo5 = areaHor2.relativeTo;
                                    var160 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var37 = var160 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var37 = false;
                        }
                        if (var37) {
                            if (areaHor2.relativeTo == null) {
                                var217 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaHor2.relativeTo;
                                    var217 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo7 = areaHor2.relativeTo;
                                    var217 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var94 = var217 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var94 = false;
                        }
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var279 = areaHor2.x;
                        } else {
                            relativeTo8 = areaHor2.relativeTo;
                            var279 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var279 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            if (areaHor2.relativeTo == null) {
                                var305 = areaHor2.x;
                            } else {
                                relativeTo9 = areaHor2.relativeTo;
                                var305 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var330 = var305 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var330 = false;
                        }
                        if (var330) {
                            if (areaHor2.relativeTo == null) {
                                var332 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaHor2.relativeTo;
                                    var332 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo11 = areaHor2.relativeTo;
                                    var332 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var385 = var332 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var385 = false;
                        }
                        if (var385) {
                            if (areaHor2.relativeTo == null) {
                                var387 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaHor2.relativeTo;
                                    var387 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo13 = areaHor2.relativeTo;
                                    var387 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var94 = var387 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            var94 = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        if (areaHor2.relativeTo == null) {
                            var445 = areaHor2.x;
                        } else {
                            relativeTo14 = areaHor2.relativeTo;
                            var445 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (areaHor2.relativeTo == null) {
                            var461 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaHor2.relativeTo;
                                var461 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                relativeTo16 = areaHor2.relativeTo;
                                var461 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var503 = (o1.cx + o1.xr) * 24.0;
                        var513 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var94 = (var445 - var503) * (var445 - var503) + (var461 - var513) * (var461 - var513) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var542 = areaHor2.x;
                        } else {
                            relativeTo17 = areaHor2.relativeTo;
                            var542 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var542 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var572 = areaHor2.x;
                            } else {
                                relativeTo18 = areaHor2.relativeTo;
                                var572 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var600 = (o1.cx + o1.xr) * 24.0 < var572 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var600 = false;
                        }
                        if (var600) {
                            if (areaHor2.relativeTo == null) {
                                var603 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaHor2.relativeTo;
                                    var603 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo20 = areaHor2.relativeTo;
                                    var603 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var658 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var603 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var658 = false;
                        }
                        if (var658) {
                            if (areaHor2.relativeTo == null) {
                                var661 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaHor2.relativeTo;
                                    var661 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo22 = areaHor2.relativeTo;
                                    var661 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var94 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var661 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var94 = false;
                        }
                    }
                }
            } else {
                var94 = false;
            }
            if (var94) {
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
        atk2.playChargeSfx(null, null, false, 0.0, null);
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        return;
    };
        atk2.dynOnCharging = __anon_28184;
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
        var var74: Float;
        var var80: Float;
        var var83: Int;
        var pf: Platform;
        var var91: Float;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var109: Float;
        var relativeTo2: Entity;
        var var140: Float;
        var relativeTo3: Entity;
        var var33: Bool;
        var var172: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var37: Bool;
        var var229: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var106: Bool;
        var var291: Float;
        var relativeTo8: Entity;
        var var317: Float;
        var relativeTo9: Entity;
        var var342: Bool;
        var var344: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var397: Bool;
        var var399: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var457: Float;
        var relativeTo14: Entity;
        var var473: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var515: Float;
        var var525: Float;
        var var554: Float;
        var relativeTo17: Entity;
        var var584: Float;
        var relativeTo18: Entity;
        var var612: Bool;
        var var615: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var670: Bool;
        var var673: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var737: Float;
        var var757: Float;
        var var45: LevelMap;
        var var779: Int;
        var areaHor4: tool.Area;
        var var782: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var var817: Int;
        var var54: { var e: Int; var s: Int; };
        var areaHor6: tool.Area;
        var var844: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var var881: en.mob.Lancer;
        var var882: pr.Level;
        var fx2: Fx;
        var var886: Float;
        var var890: Float;
        var var891: en.mob.Lancer;
        var areaHor7: tool.Area;
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        var var57: Float = this.dir * this.bumpCCHor;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var61: Int = (var57 > 0.0 ? 1 : -1);
            var var71: Float = 0.5 + (this.dx + this.bdx + (var57 < 0.0 ? -var57 : var57)) * 5.0;
            if (this.get_pf() == null) {
                var74 = 0.0;
            } else {
                var80 = this.cx + this.xr;
                if (var61 == -1) {
                    var83 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var83 = pf.left + pf.wid - 1 + 1;
                }
                var91 = var80 - var83;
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
            o1 = o.next();
            var areaHor2: tool.Area = this.areaHor;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        if (areaHor2.relativeTo == null) {
                            var109 = areaHor2.x;
                        } else {
                            relativeTo2 = areaHor2.relativeTo;
                            var109 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var109 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var140 = areaHor2.x;
                            } else {
                                relativeTo3 = areaHor2.relativeTo;
                                var140 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var33 = var140 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var33 = false;
                        }
                        if (var33) {
                            if (areaHor2.relativeTo == null) {
                                var172 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaHor2.relativeTo;
                                    var172 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo5 = areaHor2.relativeTo;
                                    var172 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var37 = var172 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var37 = false;
                        }
                        if (var37) {
                            if (areaHor2.relativeTo == null) {
                                var229 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaHor2.relativeTo;
                                    var229 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo7 = areaHor2.relativeTo;
                                    var229 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var106 = var229 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var106 = false;
                        }
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var291 = areaHor2.x;
                        } else {
                            relativeTo8 = areaHor2.relativeTo;
                            var291 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var291 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            if (areaHor2.relativeTo == null) {
                                var317 = areaHor2.x;
                            } else {
                                relativeTo9 = areaHor2.relativeTo;
                                var317 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var342 = var317 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var342 = false;
                        }
                        if (var342) {
                            if (areaHor2.relativeTo == null) {
                                var344 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaHor2.relativeTo;
                                    var344 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo11 = areaHor2.relativeTo;
                                    var344 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var397 = var344 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var397 = false;
                        }
                        if (var397) {
                            if (areaHor2.relativeTo == null) {
                                var399 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaHor2.relativeTo;
                                    var399 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo13 = areaHor2.relativeTo;
                                    var399 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var106 = var399 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.heiPx * 0.5;
                        } else {
                            var106 = false;
                        }
                    }
                } else {
                    if (areaHor2.isCircle) {
                        if (areaHor2.relativeTo == null) {
                            var457 = areaHor2.x;
                        } else {
                            relativeTo14 = areaHor2.relativeTo;
                            var457 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (areaHor2.relativeTo == null) {
                            var473 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaHor2.relativeTo;
                                var473 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                relativeTo16 = areaHor2.relativeTo;
                                var473 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var515 = (o1.cx + o1.xr) * 24.0;
                        var525 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var106 = (var457 - var515) * (var457 - var515) + (var473 - var525) * (var473 - var525) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var554 = areaHor2.x;
                        } else {
                            relativeTo17 = areaHor2.relativeTo;
                            var554 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var554 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var584 = areaHor2.x;
                            } else {
                                relativeTo18 = areaHor2.relativeTo;
                                var584 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var612 = (o1.cx + o1.xr) * 24.0 < var584 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var612 = false;
                        }
                        if (var612) {
                            if (areaHor2.relativeTo == null) {
                                var615 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaHor2.relativeTo;
                                    var615 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo20 = areaHor2.relativeTo;
                                    var615 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var670 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var615 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var670 = false;
                        }
                        if (var670) {
                            if (areaHor2.relativeTo == null) {
                                var673 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaHor2.relativeTo;
                                    var673 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo22 = areaHor2.relativeTo;
                                    var673 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var106 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var673 + areaHor2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var106 = false;
                        }
                    }
                }
            } else {
                var106 = false;
            }
            if (var106) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, o1);
            }
        }
        var var734: Array<{ var e: Int; var s: Int; }> = ([] : Array<{ var e: Int; var s: Int; }>);
        var var43: { var e: Int; var s: Int; } = null;
        var areaHor5: tool.Area = this.areaHor;
        if (areaHor5.relativeTo == null) {
            var737 = areaHor5.x;
        } else {
            var relativeTo23: Entity = areaHor5.relativeTo;
            var737 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
        }
        var areaHor3: tool.Area = this.areaHor;
        if (areaHor3.relativeTo == null) {
            var757 = areaHor3.x;
        } else {
            var relativeTo24: Entity = areaHor3.relativeTo;
            var757 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
        }
        var var774: Int = Std.int(var757 + areaHor3.widPx * 0.5);
        for (var775 in Std.int(var737 - areaHor5.widPx * 0.5)...var774) {
            if (this._level == null) {
                var45 = null;
            } else {
                var45 = this._level.map;
            }
            var779 = Std.int(var775 / 24);
            areaHor4 = this.areaHor;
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
            var817 = Std.int(var782 / 24.0);
            if (var779 < 0 || var779 >= var45.wid || var817 < 0 || var817 >= var45.hei || var45.collisions[var779 + var817 * var45.wid] & 225 == 1) {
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
            var881 = this;
            var882 = var881._level;
            fx2 = var881._level.fx;
            var886 = var837.s - 4;
            var890 = var837.e + 4;
            var891 = this;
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
        var announced1: Array<Dynamic> = [false];
        atk3.setTimers(inf3.charge, inf3.coolDown, null);
        atk3.hitFrame = inf3.hitFrame * 2;
        atk3.useSoundsFromMob(inf3);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkUpLoad", null, null).loop(null);
        atk3.playChargeSfx(null, null, false, 0.0, null);
        var var14: Array<Dynamic> = announced1;
        var14[0] = false;
        return;
    };
        atk3.dynOnCharging = (atk) -> {
        var var28: Float;
        var var30: Array<Dynamic>;
        var var39: Float;
        var var53: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var6: Bool = announced1[0];
        if (!var6) {
            var chargeF2: Float = atk3.chargeF;
            if (chargeF2 > 0.0) {
                var28 = atk3.framesToSec(atk3.chargeF);
            } else {
                var28 = 0.0;
            }
            if (var28 <= 0.32) {
                var30 = announced1;
                var30[0] = true;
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
        atk3.dynOnChargeComplete = () -> atk3.playReleaseSfx(null, null, false, 0.0, null);
        atk3.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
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
        var var442: Float;
        var var452: Float;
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
            o1 = o.next();
            var areaVertUp2: tool.Area = this.areaVertUp;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var16 = areaVertUp2.x;
                        } else {
                            relativeTo2 = areaVertUp2.relativeTo;
                            var16 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var16 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var68 = areaVertUp2.x;
                            } else {
                                relativeTo3 = areaVertUp2.relativeTo;
                                var68 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var21 = var68 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var21 = false;
                        }
                        if (var21) {
                            if (areaVertUp2.relativeTo == null) {
                                var99 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaVertUp2.relativeTo;
                                    var99 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo5 = areaVertUp2.relativeTo;
                                    var99 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var26 = var99 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            if (areaVertUp2.relativeTo == null) {
                                var156 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaVertUp2.relativeTo;
                                    var156 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo7 = areaVertUp2.relativeTo;
                                    var156 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = var156 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var218 = areaVertUp2.x;
                        } else {
                            relativeTo8 = areaVertUp2.relativeTo;
                            var218 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (var218 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertUp2.widPx * 0.5) {
                            if (areaVertUp2.relativeTo == null) {
                                var244 = areaVertUp2.x;
                            } else {
                                relativeTo9 = areaVertUp2.relativeTo;
                                var244 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var269 = var244 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertUp2.widPx * 0.5;
                        } else {
                            var269 = false;
                        }
                        if (var269) {
                            if (areaVertUp2.relativeTo == null) {
                                var271 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaVertUp2.relativeTo;
                                    var271 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo11 = areaVertUp2.relativeTo;
                                    var271 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var324 = var271 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertUp2.heiPx * 0.5;
                        } else {
                            var324 = false;
                        }
                        if (var324) {
                            if (areaVertUp2.relativeTo == null) {
                                var326 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaVertUp2.relativeTo;
                                    var326 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo13 = areaVertUp2.relativeTo;
                                    var326 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = var326 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertUp2.heiPx * 0.5;
                        } else {
                            var38 = false;
                        }
                    }
                } else {
                    if (areaVertUp2.isCircle) {
                        if (areaVertUp2.relativeTo == null) {
                            var384 = areaVertUp2.x;
                        } else {
                            relativeTo14 = areaVertUp2.relativeTo;
                            var384 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if (areaVertUp2.relativeTo == null) {
                            var400 = areaVertUp2.y;
                        } else {
                            if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaVertUp2.relativeTo;
                                var400 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                            } else {
                                relativeTo16 = areaVertUp2.relativeTo;
                                var400 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertUp2.y;
                            }
                        }
                        var442 = (o1.cx + o1.xr) * 24.0;
                        var452 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var38 = (var384 - var442) * (var384 - var442) + (var400 - var452) * (var400 - var452) <= (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertUp2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaVertUp2.relativeTo == null) {
                            var480 = areaVertUp2.x;
                        } else {
                            relativeTo17 = areaVertUp2.relativeTo;
                            var480 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var480 - areaVertUp2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaVertUp2.relativeTo == null) {
                                var510 = areaVertUp2.x;
                            } else {
                                relativeTo18 = areaVertUp2.relativeTo;
                                var510 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                            }
                            var538 = (o1.cx + o1.xr) * 24.0 < var510 + areaVertUp2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var538 = false;
                        }
                        if (var538) {
                            if (areaVertUp2.relativeTo == null) {
                                var541 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaVertUp2.relativeTo;
                                    var541 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo20 = areaVertUp2.relativeTo;
                                    var541 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var596 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var541 - areaVertUp2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var596 = false;
                        }
                        if (var596) {
                            if (areaVertUp2.relativeTo == null) {
                                var599 = areaVertUp2.y;
                            } else {
                                if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaVertUp2.relativeTo;
                                    var599 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                } else {
                                    relativeTo22 = areaVertUp2.relativeTo;
                                    var599 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertUp2.y;
                                }
                            }
                            var38 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var599 + areaVertUp2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var38 = false;
                        }
                    }
                }
            } else {
                var38 = false;
            }
            if (var38) {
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
        var announced2: Array<Dynamic> = [false];
        atk4.setTimers(inf4.charge, inf4.coolDown, null);
        atk4.hitFrame = inf4.hitFrame * 2;
        atk4.useSoundsFromMob(inf4);
        atk4.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkBotLoad", null, null).loop(null);
        atk4.playChargeSfx(null, null, false, 0.0, null);
        var var14: Array<Dynamic> = announced2;
        var14[0] = false;
        return;
    };
        atk4.dynOnCharging = (atk) -> {
        var var28: Float;
        var var30: Array<Dynamic>;
        var var39: Float;
        var var53: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var6: Bool = announced2[0];
        if (!var6) {
            var chargeF2: Float = atk4.chargeF;
            if (chargeF2 > 0.0) {
                var28 = atk4.framesToSec(atk4.chargeF);
            } else {
                var28 = 0.0;
            }
            if (var28 <= 0.32) {
                var30 = announced2;
                var30[0] = true;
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
        atk4.dynOnChargeComplete = () -> atk4.playReleaseSfx(null, null, false, 0.0, null);
        atk4.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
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
        var var442: Float;
        var var452: Float;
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
            o1 = o.next();
            var areaVertBot2: tool.Area = this.areaVertBot;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaVertBot2.isCircle) {
                        if (areaVertBot2.relativeTo == null) {
                            var16 = areaVertBot2.x;
                        } else {
                            relativeTo2 = areaVertBot2.relativeTo;
                            var16 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (var16 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaVertBot2.relativeTo == null) {
                                var68 = areaVertBot2.x;
                            } else {
                                relativeTo3 = areaVertBot2.relativeTo;
                                var68 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var21 = var68 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var21 = false;
                        }
                        if (var21) {
                            if (areaVertBot2.relativeTo == null) {
                                var99 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaVertBot2.relativeTo;
                                    var99 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo5 = areaVertBot2.relativeTo;
                                    var99 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var26 = var99 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            if (areaVertBot2.relativeTo == null) {
                                var156 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaVertBot2.relativeTo;
                                    var156 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo7 = areaVertBot2.relativeTo;
                                    var156 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = var156 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                    } else {
                        if (areaVertBot2.relativeTo == null) {
                            var218 = areaVertBot2.x;
                        } else {
                            relativeTo8 = areaVertBot2.relativeTo;
                            var218 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (var218 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaVertBot2.widPx * 0.5) {
                            if (areaVertBot2.relativeTo == null) {
                                var244 = areaVertBot2.x;
                            } else {
                                relativeTo9 = areaVertBot2.relativeTo;
                                var244 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var269 = var244 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaVertBot2.widPx * 0.5;
                        } else {
                            var269 = false;
                        }
                        if (var269) {
                            if (areaVertBot2.relativeTo == null) {
                                var271 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaVertBot2.relativeTo;
                                    var271 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo11 = areaVertBot2.relativeTo;
                                    var271 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var324 = var271 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaVertBot2.heiPx * 0.5;
                        } else {
                            var324 = false;
                        }
                        if (var324) {
                            if (areaVertBot2.relativeTo == null) {
                                var326 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaVertBot2.relativeTo;
                                    var326 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo13 = areaVertBot2.relativeTo;
                                    var326 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = var326 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaVertBot2.heiPx * 0.5;
                        } else {
                            var38 = false;
                        }
                    }
                } else {
                    if (areaVertBot2.isCircle) {
                        if (areaVertBot2.relativeTo == null) {
                            var384 = areaVertBot2.x;
                        } else {
                            relativeTo14 = areaVertBot2.relativeTo;
                            var384 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if (areaVertBot2.relativeTo == null) {
                            var400 = areaVertBot2.y;
                        } else {
                            if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaVertBot2.relativeTo;
                                var400 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                            } else {
                                relativeTo16 = areaVertBot2.relativeTo;
                                var400 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaVertBot2.y;
                            }
                        }
                        var442 = (o1.cx + o1.xr) * 24.0;
                        var452 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var38 = (var384 - var442) * (var384 - var442) + (var400 - var452) * (var400 - var452) <= (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaVertBot2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaVertBot2.relativeTo == null) {
                            var480 = areaVertBot2.x;
                        } else {
                            relativeTo17 = areaVertBot2.relativeTo;
                            var480 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var480 - areaVertBot2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaVertBot2.relativeTo == null) {
                                var510 = areaVertBot2.x;
                            } else {
                                relativeTo18 = areaVertBot2.relativeTo;
                                var510 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                            }
                            var538 = (o1.cx + o1.xr) * 24.0 < var510 + areaVertBot2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var538 = false;
                        }
                        if (var538) {
                            if (areaVertBot2.relativeTo == null) {
                                var541 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaVertBot2.relativeTo;
                                    var541 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo20 = areaVertBot2.relativeTo;
                                    var541 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var596 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var541 - areaVertBot2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var596 = false;
                        }
                        if (var596) {
                            if (areaVertBot2.relativeTo == null) {
                                var599 = areaVertBot2.y;
                            } else {
                                if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaVertBot2.relativeTo;
                                    var599 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                } else {
                                    relativeTo22 = areaVertBot2.relativeTo;
                                    var599 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + areaVertBot2.y;
                                }
                            }
                            var38 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var599 + areaVertBot2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var38 = false;
                        }
                    }
                }
            } else {
                var38 = false;
            }
            if (var38) {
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
        var o: tool.Team.TeamIterator;
        var var38: tool.Team;
        var o1: Entity;
        var inSanctuaryRoom2: Bool;
        var var9: Room;
        var var11: LevelMap;
        var var14: Room;
        var var47: LevelMap;
        var o1Affects: Array<Dynamic>;
        var oldSkill: OldSkill;
        var isReady2: Bool;
        var areaHor2: tool.Area;
        var var23: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var68: Float;
        var relativeTo2: Entity;
        var o1Cx: Int;
        var o1Cx2: Float;
        var o1Xr: Float;
        var var77: Float;
        var o1Radius: Float;
        var var79: Float;
        var widPx2: Float;
        var var90: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var97: Float;
        var relativeTo5: Entity;
        var o1Cx3: Int;
        var o1Cx4: Float;
        var o1Xr2: Float;
        var var108: Float;
        var o1Radius2: Float;
        var var110: Float;
        var widPx3: Float;
        var var28: Bool;
        var var121: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var137: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var150: Float;
        var hei2: Float;
        var o1Cy: Int;
        var o1Cy2: Float;
        var o1Yr: Float;
        var var161: Float;
        var o1Hei: Float;
        var var165: Float;
        var o1Hei2: Float;
        var var169: Float;
        var widPx4: Float;
        var var30: Bool;
        var var181: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var197: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var210: Float;
        var hei3: Float;
        var o1Cy3: Int;
        var o1Cy4: Float;
        var o1Yr2: Float;
        var var221: Float;
        var o1Hei3: Float;
        var var225: Float;
        var o1Hei4: Float;
        var var229: Float;
        var widPx5: Float;
        var var60: Bool;
        var var243: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var250: Float;
        var relativeTo15: Entity;
        var o1Cx5: Int;
        var o1Cx6: Float;
        var o1Xr3: Float;
        var var261: Float;
        var o1Radius3: Float;
        var var263: Float;
        var widPx6: Float;
        var var269: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var276: Float;
        var relativeTo17: Entity;
        var o1Cx7: Int;
        var o1Cx8: Float;
        var o1Xr4: Float;
        var var287: Float;
        var o1Radius4: Float;
        var var289: Float;
        var widPx7: Float;
        var var294: Bool;
        var var296: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var312: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var325: Float;
        var hei4: Float;
        var o1Cy5: Int;
        var o1Cy6: Float;
        var o1Yr3: Float;
        var var336: Float;
        var o1Hei5: Float;
        var var340: Float;
        var o1Hei6: Float;
        var var344: Float;
        var heiPx2: Float;
        var var349: Bool;
        var var351: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var367: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var380: Float;
        var hei5: Float;
        var o1Cy7: Int;
        var o1Cy8: Float;
        var o1Yr4: Float;
        var var391: Float;
        var o1Hei7: Float;
        var var395: Float;
        var o1Hei8: Float;
        var var399: Float;
        var heiPx3: Float;
        var var22: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var413: Float;
        var relativeTo27: Entity;
        var var424: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var438: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var452: Float;
        var hei6: Float;
        var o1Cx9: Int;
        var o1Cx10: Float;
        var o1Xr5: Float;
        var var466: Float;
        var o1Cy9: Int;
        var o1Cy10: Float;
        var o1Yr5: Float;
        var var472: Float;
        var o1Hei9: Float;
        var var476: Float;
        var widPx8: Float;
        var var489: Float;
        var o1Radius5: Float;
        var var491: Float;
        var widPx9: Float;
        var var493: Float;
        var o1Radius6: Float;
        var var504: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var509: Float;
        var relativeTo33: Entity;
        var o1Cx11: Int;
        var o1Cx12: Float;
        var o1Xr6: Float;
        var var523: Float;
        var widPx10: Float;
        var var527: Float;
        var o1Radius7: Float;
        var var534: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var539: Float;
        var relativeTo35: Entity;
        var o1Cx13: Int;
        var o1Cx14: Float;
        var o1Xr7: Float;
        var var551: Float;
        var widPx11: Float;
        var var557: Float;
        var o1Radius8: Float;
        var var562: Bool;
        var var565: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var579: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var593: Float;
        var hei7: Float;
        var o1Cy11: Int;
        var o1Cy12: Float;
        var o1Yr6: Float;
        var var607: Float;
        var o1Hei10: Float;
        var var611: Float;
        var heiPx4: Float;
        var var615: Float;
        var o1Radius9: Float;
        var var620: Bool;
        var var623: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var637: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var651: Float;
        var hei8: Float;
        var o1Cy13: Int;
        var o1Cy14: Float;
        var o1Yr7: Float;
        var var665: Float;
        var o1Hei11: Float;
        var var669: Float;
        var heiPx5: Float;
        var var673: Float;
        var o1Radius10: Float;
        var oldSkill2: OldSkill;
        var oldSkill3: OldSkill;
        var isReady3: Bool;
        var areaVertUp2: tool.Area;
        var var698: Float;
        var relativeTo44: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var705: Float;
        var relativeTo45: Entity;
        var o1Cx15: Int;
        var o1Cx16: Float;
        var o1Xr8: Float;
        var var716: Float;
        var o1Radius11: Float;
        var var718: Float;
        var widPx12: Float;
        var var730: Float;
        var relativeTo46: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var737: Float;
        var relativeTo47: Entity;
        var o1Cx17: Int;
        var o1Cx18: Float;
        var o1Xr9: Float;
        var var748: Float;
        var o1Radius12: Float;
        var var750: Float;
        var widPx13: Float;
        var var761: Bool;
        var var763: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var779: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var792: Float;
        var hei9: Float;
        var o1Cy15: Int;
        var o1Cy16: Float;
        var o1Yr8: Float;
        var var803: Float;
        var o1Hei12: Float;
        var var807: Float;
        var o1Hei13: Float;
        var var811: Float;
        var widPx14: Float;
        var var34: Bool;
        var var823: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var839: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var852: Float;
        var hei10: Float;
        var o1Cy17: Int;
        var o1Cy18: Float;
        var o1Yr9: Float;
        var var863: Float;
        var o1Hei14: Float;
        var var867: Float;
        var o1Hei15: Float;
        var var871: Float;
        var widPx15: Float;
        var var694: Bool;
        var var885: Float;
        var relativeTo56: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var892: Float;
        var relativeTo57: Entity;
        var o1Cx19: Int;
        var o1Cx20: Float;
        var o1Xr10: Float;
        var var903: Float;
        var o1Radius13: Float;
        var var905: Float;
        var widPx16: Float;
        var var911: Float;
        var relativeTo58: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var918: Float;
        var relativeTo59: Entity;
        var o1Cx21: Int;
        var o1Cx22: Float;
        var o1Xr11: Float;
        var var929: Float;
        var o1Radius14: Float;
        var var931: Float;
        var widPx17: Float;
        var var936: Bool;
        var var938: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var954: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var967: Float;
        var hei11: Float;
        var o1Cy19: Int;
        var o1Cy20: Float;
        var o1Yr10: Float;
        var var978: Float;
        var o1Hei16: Float;
        var var982: Float;
        var o1Hei17: Float;
        var var986: Float;
        var heiPx6: Float;
        var var991: Bool;
        var var993: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1009: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1022: Float;
        var hei12: Float;
        var o1Cy21: Int;
        var o1Cy22: Float;
        var o1Yr11: Float;
        var var1033: Float;
        var o1Hei18: Float;
        var var1037: Float;
        var o1Hei19: Float;
        var var1041: Float;
        var heiPx7: Float;
        var var1051: Float;
        var relativeTo68: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1056: Float;
        var relativeTo69: Entity;
        var var1067: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1081: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1095: Float;
        var hei13: Float;
        var o1Cx23: Int;
        var o1Cx24: Float;
        var o1Xr12: Float;
        var var1109: Float;
        var o1Cy23: Int;
        var o1Cy24: Float;
        var o1Yr12: Float;
        var var1115: Float;
        var o1Hei20: Float;
        var var1119: Float;
        var widPx18: Float;
        var var1133: Float;
        var o1Radius15: Float;
        var var1135: Float;
        var widPx19: Float;
        var var1138: Float;
        var o1Radius16: Float;
        var var1149: Float;
        var relativeTo74: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1154: Float;
        var relativeTo75: Entity;
        var o1Cx25: Int;
        var o1Cx26: Float;
        var o1Xr13: Float;
        var var1168: Float;
        var widPx20: Float;
        var var1172: Float;
        var o1Radius17: Float;
        var var1179: Float;
        var relativeTo76: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1184: Float;
        var relativeTo77: Entity;
        var o1Cx27: Int;
        var o1Cx28: Float;
        var o1Xr14: Float;
        var var1196: Float;
        var widPx21: Float;
        var var1202: Float;
        var o1Radius18: Float;
        var var1207: Bool;
        var var1210: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1224: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1238: Float;
        var hei14: Float;
        var o1Cy25: Int;
        var o1Cy26: Float;
        var o1Yr13: Float;
        var var1252: Float;
        var o1Hei21: Float;
        var var1256: Float;
        var heiPx8: Float;
        var var1260: Float;
        var o1Radius19: Float;
        var var1265: Bool;
        var var1268: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1282: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1296: Float;
        var hei15: Float;
        var o1Cy27: Int;
        var o1Cy28: Float;
        var o1Yr14: Float;
        var var1310: Float;
        var o1Hei22: Float;
        var var1314: Float;
        var heiPx9: Float;
        var var1318: Float;
        var o1Radius20: Float;
        var oldSkill4: OldSkill;
        var oldSkill5: OldSkill;
        var isReady4: Bool;
        var areaVertBot2: tool.Area;
        var var1345: Float;
        var relativeTo86: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1352: Float;
        var relativeTo87: Entity;
        var o1Cx29: Int;
        var o1Cx30: Float;
        var o1Xr15: Float;
        var var1363: Float;
        var o1Radius21: Float;
        var var1365: Float;
        var widPx22: Float;
        var var1377: Float;
        var relativeTo88: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var1384: Float;
        var relativeTo89: Entity;
        var o1Cx31: Int;
        var o1Cx32: Float;
        var o1Xr16: Float;
        var var1395: Float;
        var o1Radius22: Float;
        var var1397: Float;
        var widPx23: Float;
        var var1408: Bool;
        var var1410: Float;
        var relativeTo90: Entity;
        var relativeTo91: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var1426: Float;
        var relativeTo92: Entity;
        var relativeTo93: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var1439: Float;
        var hei16: Float;
        var o1Cy29: Int;
        var o1Cy30: Float;
        var o1Yr15: Float;
        var var1450: Float;
        var o1Hei23: Float;
        var var1454: Float;
        var o1Hei24: Float;
        var var1458: Float;
        var widPx24: Float;
        var var37: Bool;
        var var1470: Float;
        var relativeTo94: Entity;
        var relativeTo95: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var1486: Float;
        var relativeTo96: Entity;
        var relativeTo97: Entity;
        var cy64: Int;
        var cy65: Float;
        var yr33: Float;
        var var1499: Float;
        var hei17: Float;
        var o1Cy31: Int;
        var o1Cy32: Float;
        var o1Yr16: Float;
        var var1510: Float;
        var o1Hei25: Float;
        var var1514: Float;
        var o1Hei26: Float;
        var var1518: Float;
        var widPx25: Float;
        var var1341: Bool;
        var var1532: Float;
        var relativeTo98: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var1539: Float;
        var relativeTo99: Entity;
        var o1Cx33: Int;
        var o1Cx34: Float;
        var o1Xr17: Float;
        var var1550: Float;
        var o1Radius23: Float;
        var var1552: Float;
        var widPx26: Float;
        var var1558: Float;
        var relativeTo100: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var1565: Float;
        var relativeTo101: Entity;
        var o1Cx35: Int;
        var o1Cx36: Float;
        var o1Xr18: Float;
        var var1576: Float;
        var o1Radius24: Float;
        var var1578: Float;
        var widPx27: Float;
        var var1583: Bool;
        var var1585: Float;
        var relativeTo102: Entity;
        var relativeTo103: Entity;
        var cy66: Int;
        var cy67: Float;
        var yr34: Float;
        var var1601: Float;
        var relativeTo104: Entity;
        var relativeTo105: Entity;
        var cy68: Int;
        var cy69: Float;
        var yr35: Float;
        var var1614: Float;
        var hei18: Float;
        var o1Cy33: Int;
        var o1Cy34: Float;
        var o1Yr17: Float;
        var var1625: Float;
        var o1Hei27: Float;
        var var1629: Float;
        var o1Hei28: Float;
        var var1633: Float;
        var heiPx10: Float;
        var var1638: Bool;
        var var1640: Float;
        var relativeTo106: Entity;
        var relativeTo107: Entity;
        var cy70: Int;
        var cy71: Float;
        var yr36: Float;
        var var1656: Float;
        var relativeTo108: Entity;
        var relativeTo109: Entity;
        var cy72: Int;
        var cy73: Float;
        var yr37: Float;
        var var1669: Float;
        var hei19: Float;
        var o1Cy35: Int;
        var o1Cy36: Float;
        var o1Yr18: Float;
        var var1680: Float;
        var o1Hei29: Float;
        var var1684: Float;
        var o1Hei30: Float;
        var var1688: Float;
        var heiPx11: Float;
        var var1698: Float;
        var relativeTo110: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var1703: Float;
        var relativeTo111: Entity;
        var var1714: Float;
        var relativeTo112: Entity;
        var relativeTo113: Entity;
        var cy74: Int;
        var cy75: Float;
        var yr38: Float;
        var var1728: Float;
        var relativeTo114: Entity;
        var relativeTo115: Entity;
        var cy76: Int;
        var cy77: Float;
        var yr39: Float;
        var var1742: Float;
        var hei20: Float;
        var o1Cx37: Int;
        var o1Cx38: Float;
        var o1Xr19: Float;
        var var1756: Float;
        var o1Cy37: Int;
        var o1Cy38: Float;
        var o1Yr19: Float;
        var var1762: Float;
        var o1Hei31: Float;
        var var1766: Float;
        var widPx28: Float;
        var var1780: Float;
        var o1Radius25: Float;
        var var1782: Float;
        var widPx29: Float;
        var var1785: Float;
        var o1Radius26: Float;
        var var1796: Float;
        var relativeTo116: Entity;
        var cx40: Int;
        var cx41: Float;
        var xr21: Float;
        var var1801: Float;
        var relativeTo117: Entity;
        var o1Cx39: Int;
        var o1Cx40: Float;
        var o1Xr20: Float;
        var var1815: Float;
        var widPx30: Float;
        var var1819: Float;
        var o1Radius27: Float;
        var var1826: Float;
        var relativeTo118: Entity;
        var cx42: Int;
        var cx43: Float;
        var xr22: Float;
        var var1831: Float;
        var relativeTo119: Entity;
        var o1Cx41: Int;
        var o1Cx42: Float;
        var o1Xr21: Float;
        var var1843: Float;
        var widPx31: Float;
        var var1849: Float;
        var o1Radius28: Float;
        var var1854: Bool;
        var var1857: Float;
        var relativeTo120: Entity;
        var relativeTo121: Entity;
        var cy78: Int;
        var cy79: Float;
        var yr40: Float;
        var var1871: Float;
        var relativeTo122: Entity;
        var relativeTo123: Entity;
        var cy80: Int;
        var cy81: Float;
        var yr41: Float;
        var var1885: Float;
        var hei21: Float;
        var o1Cy39: Int;
        var o1Cy40: Float;
        var o1Yr20: Float;
        var var1899: Float;
        var o1Hei32: Float;
        var var1903: Float;
        var heiPx12: Float;
        var var1907: Float;
        var o1Radius29: Float;
        var var1912: Bool;
        var var1915: Float;
        var relativeTo124: Entity;
        var relativeTo125: Entity;
        var cy82: Int;
        var cy83: Float;
        var yr42: Float;
        var var1929: Float;
        var relativeTo126: Entity;
        var relativeTo127: Entity;
        var cy84: Int;
        var cy85: Float;
        var yr43: Float;
        var var1943: Float;
        var hei22: Float;
        var o1Cy41: Int;
        var o1Cy42: Float;
        var o1Yr21: Float;
        var var1957: Float;
        var o1Hei33: Float;
        var var1961: Float;
        var heiPx13: Float;
        var var1965: Float;
        var o1Radius30: Float;
        var oldSkill6: OldSkill;
        super.behaviourAi();
        if (!super.hasSkillCharging() && this.queuedOldSkill == null) {
            if (this._team == null) {
                o = null;
            } else {
                var38 = this._team;
                o = var38.opponentsIterator.reset(var38);
            }
            while (o.hasNext()) {
                o1 = o.next();
                inSanctuaryRoom2 = o1.inSanctuaryRoom(this);
                if (inSanctuaryRoom2) {
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        var9 = var11.getRoomAt(this.cx, this.cy);
                    }
                    if (o1._level == null) {
                        var14 = null;
                    } else {
                        if (o1._level == null) {
                            var47 = null;
                        } else {
                            var47 = o1._level.map;
                        }
                        var14 = var47.getRoomAt(o1.cx, o1.cy);
                    }
                    if (var9 != var14) {
                        continue;
                    }
                }
                o1Affects = o1.affects;
                if (o1.affects[76].length > 0) {
                    continue;
                }
                oldSkill = super.getOldSkill("cc1");
                isReady2 = oldSkill.isReady();
                if (isReady2) {
                    areaHor2 = this.areaHor;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaHor2.isCircle) {
                                if (areaHor2.relativeTo == null) {
                                    var23 = areaHor2.x;
                                } else {
                                    relativeTo3 = areaHor2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var68 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = areaHor2.relativeTo;
                                    var23 = var68 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                o1Cx = o1.cx;
                                o1Cx2 = o1.cx;
                                o1Xr = o1.xr;
                                var77 = (o1Cx2 + o1.xr) * 24.0;
                                o1Radius = o1.radius;
                                var79 = var77 - o1.radius;
                                widPx2 = areaHor2.widPx;
                                if (var23 >= var79 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (areaHor2.relativeTo == null) {
                                        var90 = areaHor2.x;
                                    } else {
                                        relativeTo4 = areaHor2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var97 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = areaHor2.relativeTo;
                                        var90 = var97 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    o1Cx3 = o1.cx;
                                    o1Cx4 = o1.cx;
                                    o1Xr2 = o1.xr;
                                    var108 = (o1Cx4 + o1.xr) * 24.0;
                                    o1Radius2 = o1.radius;
                                    var110 = var108 + o1.radius;
                                    widPx3 = areaHor2.widPx;
                                    var28 = var90 < var110 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var28 = false;
                                }
                                if (var28) {
                                    if (areaHor2.relativeTo == null) {
                                        var121 = areaHor2.y;
                                    } else {
                                        relativeTo6 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = areaHor2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var137 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = areaHor2.relativeTo;
                                            var121 = var137 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo9 = areaHor2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var150 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var121 = var150 - relativeTo9.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy = o1.cy;
                                    o1Cy2 = o1.cy;
                                    o1Yr = o1.yr;
                                    var161 = (o1Cy2 + o1.yr) * 24.0;
                                    o1Hei = o1.hei;
                                    var165 = var161 - o1.hei * 0.5;
                                    o1Hei2 = o1.hei;
                                    var169 = var165 - o1.hei * 0.5;
                                    widPx4 = areaHor2.widPx;
                                    var30 = var121 >= var169 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var30 = false;
                                }
                                if (var30) {
                                    if (areaHor2.relativeTo == null) {
                                        var181 = areaHor2.y;
                                    } else {
                                        relativeTo10 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = areaHor2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var197 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = areaHor2.relativeTo;
                                            var181 = var197 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo13 = areaHor2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var210 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var181 = var210 - relativeTo13.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy3 = o1.cy;
                                    o1Cy4 = o1.cy;
                                    o1Yr2 = o1.yr;
                                    var221 = (o1Cy4 + o1.yr) * 24.0;
                                    o1Hei3 = o1.hei;
                                    var225 = var221 - o1.hei * 0.5;
                                    o1Hei4 = o1.hei;
                                    var229 = var225 + o1.hei * 0.5;
                                    widPx5 = areaHor2.widPx;
                                    var60 = var181 < var229 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var60 = false;
                                }
                            } else {
                                if (areaHor2.relativeTo == null) {
                                    var243 = areaHor2.x;
                                } else {
                                    relativeTo14 = areaHor2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var250 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = areaHor2.relativeTo;
                                    var243 = var250 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                o1Cx5 = o1.cx;
                                o1Cx6 = o1.cx;
                                o1Xr3 = o1.xr;
                                var261 = (o1Cx6 + o1.xr) * 24.0;
                                o1Radius3 = o1.radius;
                                var263 = var261 - o1.radius;
                                widPx6 = areaHor2.widPx;
                                if (var243 >= var263 - areaHor2.widPx * 0.5) {
                                    if (areaHor2.relativeTo == null) {
                                        var269 = areaHor2.x;
                                    } else {
                                        relativeTo16 = areaHor2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var276 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = areaHor2.relativeTo;
                                        var269 = var276 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    o1Cx7 = o1.cx;
                                    o1Cx8 = o1.cx;
                                    o1Xr4 = o1.xr;
                                    var287 = (o1Cx8 + o1.xr) * 24.0;
                                    o1Radius4 = o1.radius;
                                    var289 = var287 + o1.radius;
                                    widPx7 = areaHor2.widPx;
                                    var294 = var269 < var289 + areaHor2.widPx * 0.5;
                                } else {
                                    var294 = false;
                                }
                                if (var294) {
                                    if (areaHor2.relativeTo == null) {
                                        var296 = areaHor2.y;
                                    } else {
                                        relativeTo18 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = areaHor2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var312 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = areaHor2.relativeTo;
                                            var296 = var312 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo21 = areaHor2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var325 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var296 = var325 - relativeTo21.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy5 = o1.cy;
                                    o1Cy6 = o1.cy;
                                    o1Yr3 = o1.yr;
                                    var336 = (o1Cy6 + o1.yr) * 24.0;
                                    o1Hei5 = o1.hei;
                                    var340 = var336 - o1.hei * 0.5;
                                    o1Hei6 = o1.hei;
                                    var344 = var340 - o1.hei * 0.5;
                                    heiPx2 = areaHor2.heiPx;
                                    var349 = var296 >= var344 - areaHor2.heiPx * 0.5;
                                } else {
                                    var349 = false;
                                }
                                if (var349) {
                                    if (areaHor2.relativeTo == null) {
                                        var351 = areaHor2.y;
                                    } else {
                                        relativeTo22 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = areaHor2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var367 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = areaHor2.relativeTo;
                                            var351 = var367 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo25 = areaHor2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var380 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var351 = var380 - relativeTo25.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy7 = o1.cy;
                                    o1Cy8 = o1.cy;
                                    o1Yr4 = o1.yr;
                                    var391 = (o1Cy8 + o1.yr) * 24.0;
                                    o1Hei7 = o1.hei;
                                    var395 = var391 - o1.hei * 0.5;
                                    o1Hei8 = o1.hei;
                                    var399 = var395 + o1.hei * 0.5;
                                    heiPx3 = areaHor2.heiPx;
                                    var60 = var351 < var399 + areaHor2.heiPx * 0.5;
                                } else {
                                    var60 = false;
                                }
                            }
                        } else {
                            if (areaHor2.isCircle) {
                                if (areaHor2.relativeTo == null) {
                                    var22 = areaHor2.x;
                                } else {
                                    relativeTo26 = areaHor2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var413 = cx11 + relativeTo26.xr;
                                    relativeTo27 = areaHor2.relativeTo;
                                    var22 = var413 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                if (areaHor2.relativeTo == null) {
                                    var424 = areaHor2.y;
                                } else {
                                    relativeTo28 = areaHor2.relativeTo;
                                    if (areaHor2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = areaHor2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var438 = cy19 + relativeTo29.yr;
                                        relativeTo30 = areaHor2.relativeTo;
                                        var424 = var438 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                    } else {
                                        relativeTo31 = areaHor2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var452 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var424 = var452 * 24.0 - relativeTo31.hei * 0.5 + areaHor2.y;
                                    }
                                }
                                o1Cx9 = o1.cx;
                                o1Cx10 = o1.cx;
                                o1Xr5 = o1.xr;
                                var466 = (o1Cx10 + o1.xr) * 24.0;
                                o1Cy9 = o1.cy;
                                o1Cy10 = o1.cy;
                                o1Yr5 = o1.yr;
                                var472 = (o1Cy10 + o1.yr) * 24.0;
                                o1Hei9 = o1.hei;
                                var476 = var472 - o1.hei * 0.5;
                                widPx8 = areaHor2.widPx;
                                var489 = areaHor2.widPx / 24.0 * 24.0 * 0.5;
                                o1Radius5 = o1.radius;
                                var491 = var489 + o1.radius;
                                widPx9 = areaHor2.widPx;
                                var493 = areaHor2.widPx / 24.0;
                                o1Radius6 = o1.radius;
                                var60 = (var22 - var466) * (var22 - var466) + (var424 - var476) * (var424 - var476) <= var491 * (var493 * 24.0 * 0.5 + o1.radius);
                            } else {
                                if (areaHor2.relativeTo == null) {
                                    var504 = areaHor2.x;
                                } else {
                                    relativeTo32 = areaHor2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var509 = cx13 + relativeTo32.xr;
                                    relativeTo33 = areaHor2.relativeTo;
                                    var504 = var509 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                }
                                o1Cx11 = o1.cx;
                                o1Cx12 = o1.cx;
                                o1Xr6 = o1.xr;
                                var523 = (o1Cx12 + o1.xr) * 24.0;
                                widPx10 = areaHor2.widPx;
                                var527 = var504 - areaHor2.widPx * 0.5;
                                o1Radius7 = o1.radius;
                                if (var523 >= var527 - o1.radius * 0.75) {
                                    if (areaHor2.relativeTo == null) {
                                        var534 = areaHor2.x;
                                    } else {
                                        relativeTo34 = areaHor2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var539 = cx15 + relativeTo34.xr;
                                        relativeTo35 = areaHor2.relativeTo;
                                        var534 = var539 * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                                    }
                                    o1Cx13 = o1.cx;
                                    o1Cx14 = o1.cx;
                                    o1Xr7 = o1.xr;
                                    var551 = o1Cx14 + o1.xr;
                                    widPx11 = areaHor2.widPx;
                                    var557 = var534 + areaHor2.widPx * 0.5;
                                    o1Radius8 = o1.radius;
                                    var562 = var551 * 24.0 < var557 + o1.radius * 0.75;
                                } else {
                                    var562 = false;
                                }
                                if (var562) {
                                    if (areaHor2.relativeTo == null) {
                                        var565 = areaHor2.y;
                                    } else {
                                        relativeTo36 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = areaHor2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var579 = cy23 + relativeTo37.yr;
                                            relativeTo38 = areaHor2.relativeTo;
                                            var565 = var579 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo39 = areaHor2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var593 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var565 = var593 * 24.0 - relativeTo39.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy11 = o1.cy;
                                    o1Cy12 = o1.cy;
                                    o1Yr6 = o1.yr;
                                    var607 = (o1Cy12 + o1.yr) * 24.0;
                                    o1Hei10 = o1.hei;
                                    var611 = var607 - o1.hei * 0.5;
                                    heiPx4 = areaHor2.heiPx;
                                    var615 = var565 - areaHor2.heiPx * 0.5;
                                    o1Radius9 = o1.radius;
                                    var620 = var611 >= var615 - o1.radius * 0.75;
                                } else {
                                    var620 = false;
                                }
                                if (var620) {
                                    if (areaHor2.relativeTo == null) {
                                        var623 = areaHor2.y;
                                    } else {
                                        relativeTo40 = areaHor2.relativeTo;
                                        if (areaHor2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = areaHor2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var637 = cy27 + relativeTo41.yr;
                                            relativeTo42 = areaHor2.relativeTo;
                                            var623 = var637 * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                        } else {
                                            relativeTo43 = areaHor2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var651 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var623 = var651 * 24.0 - relativeTo43.hei * 0.5 + areaHor2.y;
                                        }
                                    }
                                    o1Cy13 = o1.cy;
                                    o1Cy14 = o1.cy;
                                    o1Yr7 = o1.yr;
                                    var665 = (o1Cy14 + o1.yr) * 24.0;
                                    o1Hei11 = o1.hei;
                                    var669 = var665 - o1.hei * 0.5;
                                    heiPx5 = areaHor2.heiPx;
                                    var673 = var623 + areaHor2.heiPx * 0.5;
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
                    oldSkill2 = super.getOldSkill("cc1");
                    oldSkill2.prepare(null);
                    break;
                }
                oldSkill3 = super.getOldSkill("ccTop");
                isReady3 = oldSkill3.isReady();
                if (isReady3) {
                    areaVertUp2 = this.areaVertUp;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertUp2.isCircle) {
                                if (areaVertUp2.relativeTo == null) {
                                    var698 = areaVertUp2.x;
                                } else {
                                    relativeTo44 = areaVertUp2.relativeTo;
                                    cx16 = relativeTo44.cx;
                                    cx17 = relativeTo44.cx;
                                    xr9 = relativeTo44.xr;
                                    var705 = (cx17 + relativeTo44.xr) * 24.0;
                                    relativeTo45 = areaVertUp2.relativeTo;
                                    var698 = var705 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                o1Cx15 = o1.cx;
                                o1Cx16 = o1.cx;
                                o1Xr8 = o1.xr;
                                var716 = (o1Cx16 + o1.xr) * 24.0;
                                o1Radius11 = o1.radius;
                                var718 = var716 - o1.radius;
                                widPx12 = areaVertUp2.widPx;
                                if (var698 >= var718 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var730 = areaVertUp2.x;
                                    } else {
                                        relativeTo46 = areaVertUp2.relativeTo;
                                        cx18 = relativeTo46.cx;
                                        cx19 = relativeTo46.cx;
                                        xr10 = relativeTo46.xr;
                                        var737 = (cx19 + relativeTo46.xr) * 24.0;
                                        relativeTo47 = areaVertUp2.relativeTo;
                                        var730 = var737 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx17 = o1.cx;
                                    o1Cx18 = o1.cx;
                                    o1Xr9 = o1.xr;
                                    var748 = (o1Cx18 + o1.xr) * 24.0;
                                    o1Radius12 = o1.radius;
                                    var750 = var748 + o1.radius;
                                    widPx13 = areaVertUp2.widPx;
                                    var761 = var730 < var750 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var761 = false;
                                }
                                if (var761) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var763 = areaVertUp2.y;
                                    } else {
                                        relativeTo48 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo49 = areaVertUp2.relativeTo;
                                            cy30 = relativeTo49.cy;
                                            cy31 = relativeTo49.cy;
                                            yr16 = relativeTo49.yr;
                                            var779 = (cy31 + relativeTo49.yr) * 24.0;
                                            relativeTo50 = areaVertUp2.relativeTo;
                                            var763 = var779 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo51 = areaVertUp2.relativeTo;
                                            cy32 = relativeTo51.cy;
                                            cy33 = relativeTo51.cy;
                                            yr17 = relativeTo51.yr;
                                            var792 = (cy33 + relativeTo51.yr) * 24.0;
                                            hei9 = relativeTo51.hei;
                                            var763 = var792 - relativeTo51.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy15 = o1.cy;
                                    o1Cy16 = o1.cy;
                                    o1Yr8 = o1.yr;
                                    var803 = (o1Cy16 + o1.yr) * 24.0;
                                    o1Hei12 = o1.hei;
                                    var807 = var803 - o1.hei * 0.5;
                                    o1Hei13 = o1.hei;
                                    var811 = var807 - o1.hei * 0.5;
                                    widPx14 = areaVertUp2.widPx;
                                    var34 = var763 >= var811 - areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                if (var34) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var823 = areaVertUp2.y;
                                    } else {
                                        relativeTo52 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo53 = areaVertUp2.relativeTo;
                                            cy34 = relativeTo53.cy;
                                            cy35 = relativeTo53.cy;
                                            yr18 = relativeTo53.yr;
                                            var839 = (cy35 + relativeTo53.yr) * 24.0;
                                            relativeTo54 = areaVertUp2.relativeTo;
                                            var823 = var839 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo55 = areaVertUp2.relativeTo;
                                            cy36 = relativeTo55.cy;
                                            cy37 = relativeTo55.cy;
                                            yr19 = relativeTo55.yr;
                                            var852 = (cy37 + relativeTo55.yr) * 24.0;
                                            hei10 = relativeTo55.hei;
                                            var823 = var852 - relativeTo55.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy17 = o1.cy;
                                    o1Cy18 = o1.cy;
                                    o1Yr9 = o1.yr;
                                    var863 = (o1Cy18 + o1.yr) * 24.0;
                                    o1Hei14 = o1.hei;
                                    var867 = var863 - o1.hei * 0.5;
                                    o1Hei15 = o1.hei;
                                    var871 = var867 + o1.hei * 0.5;
                                    widPx15 = areaVertUp2.widPx;
                                    var694 = var823 < var871 + areaVertUp2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var694 = false;
                                }
                            } else {
                                if (areaVertUp2.relativeTo == null) {
                                    var885 = areaVertUp2.x;
                                } else {
                                    relativeTo56 = areaVertUp2.relativeTo;
                                    cx20 = relativeTo56.cx;
                                    cx21 = relativeTo56.cx;
                                    xr11 = relativeTo56.xr;
                                    var892 = (cx21 + relativeTo56.xr) * 24.0;
                                    relativeTo57 = areaVertUp2.relativeTo;
                                    var885 = var892 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                o1Cx19 = o1.cx;
                                o1Cx20 = o1.cx;
                                o1Xr10 = o1.xr;
                                var903 = (o1Cx20 + o1.xr) * 24.0;
                                o1Radius13 = o1.radius;
                                var905 = var903 - o1.radius;
                                widPx16 = areaVertUp2.widPx;
                                if (var885 >= var905 - areaVertUp2.widPx * 0.5) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var911 = areaVertUp2.x;
                                    } else {
                                        relativeTo58 = areaVertUp2.relativeTo;
                                        cx22 = relativeTo58.cx;
                                        cx23 = relativeTo58.cx;
                                        xr12 = relativeTo58.xr;
                                        var918 = (cx23 + relativeTo58.xr) * 24.0;
                                        relativeTo59 = areaVertUp2.relativeTo;
                                        var911 = var918 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx21 = o1.cx;
                                    o1Cx22 = o1.cx;
                                    o1Xr11 = o1.xr;
                                    var929 = (o1Cx22 + o1.xr) * 24.0;
                                    o1Radius14 = o1.radius;
                                    var931 = var929 + o1.radius;
                                    widPx17 = areaVertUp2.widPx;
                                    var936 = var911 < var931 + areaVertUp2.widPx * 0.5;
                                } else {
                                    var936 = false;
                                }
                                if (var936) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var938 = areaVertUp2.y;
                                    } else {
                                        relativeTo60 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo61 = areaVertUp2.relativeTo;
                                            cy38 = relativeTo61.cy;
                                            cy39 = relativeTo61.cy;
                                            yr20 = relativeTo61.yr;
                                            var954 = (cy39 + relativeTo61.yr) * 24.0;
                                            relativeTo62 = areaVertUp2.relativeTo;
                                            var938 = var954 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo63 = areaVertUp2.relativeTo;
                                            cy40 = relativeTo63.cy;
                                            cy41 = relativeTo63.cy;
                                            yr21 = relativeTo63.yr;
                                            var967 = (cy41 + relativeTo63.yr) * 24.0;
                                            hei11 = relativeTo63.hei;
                                            var938 = var967 - relativeTo63.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy19 = o1.cy;
                                    o1Cy20 = o1.cy;
                                    o1Yr10 = o1.yr;
                                    var978 = (o1Cy20 + o1.yr) * 24.0;
                                    o1Hei16 = o1.hei;
                                    var982 = var978 - o1.hei * 0.5;
                                    o1Hei17 = o1.hei;
                                    var986 = var982 - o1.hei * 0.5;
                                    heiPx6 = areaVertUp2.heiPx;
                                    var991 = var938 >= var986 - areaVertUp2.heiPx * 0.5;
                                } else {
                                    var991 = false;
                                }
                                if (var991) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var993 = areaVertUp2.y;
                                    } else {
                                        relativeTo64 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo65 = areaVertUp2.relativeTo;
                                            cy42 = relativeTo65.cy;
                                            cy43 = relativeTo65.cy;
                                            yr22 = relativeTo65.yr;
                                            var1009 = (cy43 + relativeTo65.yr) * 24.0;
                                            relativeTo66 = areaVertUp2.relativeTo;
                                            var993 = var1009 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo67 = areaVertUp2.relativeTo;
                                            cy44 = relativeTo67.cy;
                                            cy45 = relativeTo67.cy;
                                            yr23 = relativeTo67.yr;
                                            var1022 = (cy45 + relativeTo67.yr) * 24.0;
                                            hei12 = relativeTo67.hei;
                                            var993 = var1022 - relativeTo67.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy21 = o1.cy;
                                    o1Cy22 = o1.cy;
                                    o1Yr11 = o1.yr;
                                    var1033 = (o1Cy22 + o1.yr) * 24.0;
                                    o1Hei18 = o1.hei;
                                    var1037 = var1033 - o1.hei * 0.5;
                                    o1Hei19 = o1.hei;
                                    var1041 = var1037 + o1.hei * 0.5;
                                    heiPx7 = areaVertUp2.heiPx;
                                    var694 = var993 < var1041 + areaVertUp2.heiPx * 0.5;
                                } else {
                                    var694 = false;
                                }
                            }
                        } else {
                            if (areaVertUp2.isCircle) {
                                if (areaVertUp2.relativeTo == null) {
                                    var1051 = areaVertUp2.x;
                                } else {
                                    relativeTo68 = areaVertUp2.relativeTo;
                                    cx24 = relativeTo68.cx;
                                    cx25 = relativeTo68.cx;
                                    xr13 = relativeTo68.xr;
                                    var1056 = cx25 + relativeTo68.xr;
                                    relativeTo69 = areaVertUp2.relativeTo;
                                    var1051 = var1056 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                if (areaVertUp2.relativeTo == null) {
                                    var1067 = areaVertUp2.y;
                                } else {
                                    relativeTo70 = areaVertUp2.relativeTo;
                                    if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                        relativeTo71 = areaVertUp2.relativeTo;
                                        cy46 = relativeTo71.cy;
                                        cy47 = relativeTo71.cy;
                                        yr24 = relativeTo71.yr;
                                        var1081 = cy47 + relativeTo71.yr;
                                        relativeTo72 = areaVertUp2.relativeTo;
                                        var1067 = var1081 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                    } else {
                                        relativeTo73 = areaVertUp2.relativeTo;
                                        cy48 = relativeTo73.cy;
                                        cy49 = relativeTo73.cy;
                                        yr25 = relativeTo73.yr;
                                        var1095 = cy49 + relativeTo73.yr;
                                        hei13 = relativeTo73.hei;
                                        var1067 = var1095 * 24.0 - relativeTo73.hei * 0.5 + areaVertUp2.y;
                                    }
                                }
                                o1Cx23 = o1.cx;
                                o1Cx24 = o1.cx;
                                o1Xr12 = o1.xr;
                                var1109 = (o1Cx24 + o1.xr) * 24.0;
                                o1Cy23 = o1.cy;
                                o1Cy24 = o1.cy;
                                o1Yr12 = o1.yr;
                                var1115 = (o1Cy24 + o1.yr) * 24.0;
                                o1Hei20 = o1.hei;
                                var1119 = var1115 - o1.hei * 0.5;
                                widPx18 = areaVertUp2.widPx;
                                var1133 = areaVertUp2.widPx / 24.0 * 24.0 * 0.5;
                                o1Radius15 = o1.radius;
                                var1135 = var1133 + o1.radius;
                                widPx19 = areaVertUp2.widPx;
                                var1138 = areaVertUp2.widPx / 24.0;
                                o1Radius16 = o1.radius;
                                var694 = (var1051 - var1109) * (var1051 - var1109) + (var1067 - var1119) * (var1067 - var1119) <= var1135 * (var1138 * 24.0 * 0.5 + o1.radius);
                            } else {
                                if (areaVertUp2.relativeTo == null) {
                                    var1149 = areaVertUp2.x;
                                } else {
                                    relativeTo74 = areaVertUp2.relativeTo;
                                    cx26 = relativeTo74.cx;
                                    cx27 = relativeTo74.cx;
                                    xr14 = relativeTo74.xr;
                                    var1154 = cx27 + relativeTo74.xr;
                                    relativeTo75 = areaVertUp2.relativeTo;
                                    var1149 = var1154 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                }
                                o1Cx25 = o1.cx;
                                o1Cx26 = o1.cx;
                                o1Xr13 = o1.xr;
                                var1168 = (o1Cx26 + o1.xr) * 24.0;
                                widPx20 = areaVertUp2.widPx;
                                var1172 = var1149 - areaVertUp2.widPx * 0.5;
                                o1Radius17 = o1.radius;
                                if (var1168 >= var1172 - o1.radius * 0.75) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var1179 = areaVertUp2.x;
                                    } else {
                                        relativeTo76 = areaVertUp2.relativeTo;
                                        cx28 = relativeTo76.cx;
                                        cx29 = relativeTo76.cx;
                                        xr15 = relativeTo76.xr;
                                        var1184 = cx29 + relativeTo76.xr;
                                        relativeTo77 = areaVertUp2.relativeTo;
                                        var1179 = var1184 * 24.0 + areaVertUp2.x * areaVertUp2.relativeTo.dir;
                                    }
                                    o1Cx27 = o1.cx;
                                    o1Cx28 = o1.cx;
                                    o1Xr14 = o1.xr;
                                    var1196 = o1Cx28 + o1.xr;
                                    widPx21 = areaVertUp2.widPx;
                                    var1202 = var1179 + areaVertUp2.widPx * 0.5;
                                    o1Radius18 = o1.radius;
                                    var1207 = var1196 * 24.0 < var1202 + o1.radius * 0.75;
                                } else {
                                    var1207 = false;
                                }
                                if (var1207) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var1210 = areaVertUp2.y;
                                    } else {
                                        relativeTo78 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo79 = areaVertUp2.relativeTo;
                                            cy50 = relativeTo79.cy;
                                            cy51 = relativeTo79.cy;
                                            yr26 = relativeTo79.yr;
                                            var1224 = cy51 + relativeTo79.yr;
                                            relativeTo80 = areaVertUp2.relativeTo;
                                            var1210 = var1224 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo81 = areaVertUp2.relativeTo;
                                            cy52 = relativeTo81.cy;
                                            cy53 = relativeTo81.cy;
                                            yr27 = relativeTo81.yr;
                                            var1238 = cy53 + relativeTo81.yr;
                                            hei14 = relativeTo81.hei;
                                            var1210 = var1238 * 24.0 - relativeTo81.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy25 = o1.cy;
                                    o1Cy26 = o1.cy;
                                    o1Yr13 = o1.yr;
                                    var1252 = (o1Cy26 + o1.yr) * 24.0;
                                    o1Hei21 = o1.hei;
                                    var1256 = var1252 - o1.hei * 0.5;
                                    heiPx8 = areaVertUp2.heiPx;
                                    var1260 = var1210 - areaVertUp2.heiPx * 0.5;
                                    o1Radius19 = o1.radius;
                                    var1265 = var1256 >= var1260 - o1.radius * 0.75;
                                } else {
                                    var1265 = false;
                                }
                                if (var1265) {
                                    if (areaVertUp2.relativeTo == null) {
                                        var1268 = areaVertUp2.y;
                                    } else {
                                        relativeTo82 = areaVertUp2.relativeTo;
                                        if (areaVertUp2.relativeTo.affects[0].length > 0) {
                                            relativeTo83 = areaVertUp2.relativeTo;
                                            cy54 = relativeTo83.cy;
                                            cy55 = relativeTo83.cy;
                                            yr28 = relativeTo83.yr;
                                            var1282 = cy55 + relativeTo83.yr;
                                            relativeTo84 = areaVertUp2.relativeTo;
                                            var1268 = var1282 * 24.0 - areaVertUp2.relativeTo.hei * 0.5 + areaVertUp2.y;
                                        } else {
                                            relativeTo85 = areaVertUp2.relativeTo;
                                            cy56 = relativeTo85.cy;
                                            cy57 = relativeTo85.cy;
                                            yr29 = relativeTo85.yr;
                                            var1296 = cy57 + relativeTo85.yr;
                                            hei15 = relativeTo85.hei;
                                            var1268 = var1296 * 24.0 - relativeTo85.hei * 0.5 + areaVertUp2.y;
                                        }
                                    }
                                    o1Cy27 = o1.cy;
                                    o1Cy28 = o1.cy;
                                    o1Yr14 = o1.yr;
                                    var1310 = (o1Cy28 + o1.yr) * 24.0;
                                    o1Hei22 = o1.hei;
                                    var1314 = var1310 - o1.hei * 0.5;
                                    heiPx9 = areaVertUp2.heiPx;
                                    var1318 = var1268 + areaVertUp2.heiPx * 0.5;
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
                    oldSkill4 = super.getOldSkill("ccTop");
                    oldSkill4.prepare(null);
                    break;
                }
                oldSkill5 = super.getOldSkill("ccBot");
                isReady4 = oldSkill5.isReady();
                if (isReady4) {
                    areaVertBot2 = this.areaVertBot;
                    if (o1.life > 0 && !o1.destroyed) {
                        if (o1.useRectHitbox) {
                            if (areaVertBot2.isCircle) {
                                if (areaVertBot2.relativeTo == null) {
                                    var1345 = areaVertBot2.x;
                                } else {
                                    relativeTo86 = areaVertBot2.relativeTo;
                                    cx30 = relativeTo86.cx;
                                    cx31 = relativeTo86.cx;
                                    xr16 = relativeTo86.xr;
                                    var1352 = (cx31 + relativeTo86.xr) * 24.0;
                                    relativeTo87 = areaVertBot2.relativeTo;
                                    var1345 = var1352 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                o1Cx29 = o1.cx;
                                o1Cx30 = o1.cx;
                                o1Xr15 = o1.xr;
                                var1363 = (o1Cx30 + o1.xr) * 24.0;
                                o1Radius21 = o1.radius;
                                var1365 = var1363 - o1.radius;
                                widPx22 = areaVertBot2.widPx;
                                if (var1345 >= var1365 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1377 = areaVertBot2.x;
                                    } else {
                                        relativeTo88 = areaVertBot2.relativeTo;
                                        cx32 = relativeTo88.cx;
                                        cx33 = relativeTo88.cx;
                                        xr17 = relativeTo88.xr;
                                        var1384 = (cx33 + relativeTo88.xr) * 24.0;
                                        relativeTo89 = areaVertBot2.relativeTo;
                                        var1377 = var1384 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx31 = o1.cx;
                                    o1Cx32 = o1.cx;
                                    o1Xr16 = o1.xr;
                                    var1395 = (o1Cx32 + o1.xr) * 24.0;
                                    o1Radius22 = o1.radius;
                                    var1397 = var1395 + o1.radius;
                                    widPx23 = areaVertBot2.widPx;
                                    var1408 = var1377 < var1397 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1408 = false;
                                }
                                if (var1408) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1410 = areaVertBot2.y;
                                    } else {
                                        relativeTo90 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo91 = areaVertBot2.relativeTo;
                                            cy58 = relativeTo91.cy;
                                            cy59 = relativeTo91.cy;
                                            yr30 = relativeTo91.yr;
                                            var1426 = (cy59 + relativeTo91.yr) * 24.0;
                                            relativeTo92 = areaVertBot2.relativeTo;
                                            var1410 = var1426 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo93 = areaVertBot2.relativeTo;
                                            cy60 = relativeTo93.cy;
                                            cy61 = relativeTo93.cy;
                                            yr31 = relativeTo93.yr;
                                            var1439 = (cy61 + relativeTo93.yr) * 24.0;
                                            hei16 = relativeTo93.hei;
                                            var1410 = var1439 - relativeTo93.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy29 = o1.cy;
                                    o1Cy30 = o1.cy;
                                    o1Yr15 = o1.yr;
                                    var1450 = (o1Cy30 + o1.yr) * 24.0;
                                    o1Hei23 = o1.hei;
                                    var1454 = var1450 - o1.hei * 0.5;
                                    o1Hei24 = o1.hei;
                                    var1458 = var1454 - o1.hei * 0.5;
                                    widPx24 = areaVertBot2.widPx;
                                    var37 = var1410 >= var1458 - areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var37 = false;
                                }
                                if (var37) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1470 = areaVertBot2.y;
                                    } else {
                                        relativeTo94 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo95 = areaVertBot2.relativeTo;
                                            cy62 = relativeTo95.cy;
                                            cy63 = relativeTo95.cy;
                                            yr32 = relativeTo95.yr;
                                            var1486 = (cy63 + relativeTo95.yr) * 24.0;
                                            relativeTo96 = areaVertBot2.relativeTo;
                                            var1470 = var1486 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo97 = areaVertBot2.relativeTo;
                                            cy64 = relativeTo97.cy;
                                            cy65 = relativeTo97.cy;
                                            yr33 = relativeTo97.yr;
                                            var1499 = (cy65 + relativeTo97.yr) * 24.0;
                                            hei17 = relativeTo97.hei;
                                            var1470 = var1499 - relativeTo97.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy31 = o1.cy;
                                    o1Cy32 = o1.cy;
                                    o1Yr16 = o1.yr;
                                    var1510 = (o1Cy32 + o1.yr) * 24.0;
                                    o1Hei25 = o1.hei;
                                    var1514 = var1510 - o1.hei * 0.5;
                                    o1Hei26 = o1.hei;
                                    var1518 = var1514 + o1.hei * 0.5;
                                    widPx25 = areaVertBot2.widPx;
                                    var1341 = var1470 < var1518 + areaVertBot2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1341 = false;
                                }
                            } else {
                                if (areaVertBot2.relativeTo == null) {
                                    var1532 = areaVertBot2.x;
                                } else {
                                    relativeTo98 = areaVertBot2.relativeTo;
                                    cx34 = relativeTo98.cx;
                                    cx35 = relativeTo98.cx;
                                    xr18 = relativeTo98.xr;
                                    var1539 = (cx35 + relativeTo98.xr) * 24.0;
                                    relativeTo99 = areaVertBot2.relativeTo;
                                    var1532 = var1539 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                o1Cx33 = o1.cx;
                                o1Cx34 = o1.cx;
                                o1Xr17 = o1.xr;
                                var1550 = (o1Cx34 + o1.xr) * 24.0;
                                o1Radius23 = o1.radius;
                                var1552 = var1550 - o1.radius;
                                widPx26 = areaVertBot2.widPx;
                                if (var1532 >= var1552 - areaVertBot2.widPx * 0.5) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1558 = areaVertBot2.x;
                                    } else {
                                        relativeTo100 = areaVertBot2.relativeTo;
                                        cx36 = relativeTo100.cx;
                                        cx37 = relativeTo100.cx;
                                        xr19 = relativeTo100.xr;
                                        var1565 = (cx37 + relativeTo100.xr) * 24.0;
                                        relativeTo101 = areaVertBot2.relativeTo;
                                        var1558 = var1565 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx35 = o1.cx;
                                    o1Cx36 = o1.cx;
                                    o1Xr18 = o1.xr;
                                    var1576 = (o1Cx36 + o1.xr) * 24.0;
                                    o1Radius24 = o1.radius;
                                    var1578 = var1576 + o1.radius;
                                    widPx27 = areaVertBot2.widPx;
                                    var1583 = var1558 < var1578 + areaVertBot2.widPx * 0.5;
                                } else {
                                    var1583 = false;
                                }
                                if (var1583) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1585 = areaVertBot2.y;
                                    } else {
                                        relativeTo102 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo103 = areaVertBot2.relativeTo;
                                            cy66 = relativeTo103.cy;
                                            cy67 = relativeTo103.cy;
                                            yr34 = relativeTo103.yr;
                                            var1601 = (cy67 + relativeTo103.yr) * 24.0;
                                            relativeTo104 = areaVertBot2.relativeTo;
                                            var1585 = var1601 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo105 = areaVertBot2.relativeTo;
                                            cy68 = relativeTo105.cy;
                                            cy69 = relativeTo105.cy;
                                            yr35 = relativeTo105.yr;
                                            var1614 = (cy69 + relativeTo105.yr) * 24.0;
                                            hei18 = relativeTo105.hei;
                                            var1585 = var1614 - relativeTo105.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy33 = o1.cy;
                                    o1Cy34 = o1.cy;
                                    o1Yr17 = o1.yr;
                                    var1625 = (o1Cy34 + o1.yr) * 24.0;
                                    o1Hei27 = o1.hei;
                                    var1629 = var1625 - o1.hei * 0.5;
                                    o1Hei28 = o1.hei;
                                    var1633 = var1629 - o1.hei * 0.5;
                                    heiPx10 = areaVertBot2.heiPx;
                                    var1638 = var1585 >= var1633 - areaVertBot2.heiPx * 0.5;
                                } else {
                                    var1638 = false;
                                }
                                if (var1638) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1640 = areaVertBot2.y;
                                    } else {
                                        relativeTo106 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo107 = areaVertBot2.relativeTo;
                                            cy70 = relativeTo107.cy;
                                            cy71 = relativeTo107.cy;
                                            yr36 = relativeTo107.yr;
                                            var1656 = (cy71 + relativeTo107.yr) * 24.0;
                                            relativeTo108 = areaVertBot2.relativeTo;
                                            var1640 = var1656 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo109 = areaVertBot2.relativeTo;
                                            cy72 = relativeTo109.cy;
                                            cy73 = relativeTo109.cy;
                                            yr37 = relativeTo109.yr;
                                            var1669 = (cy73 + relativeTo109.yr) * 24.0;
                                            hei19 = relativeTo109.hei;
                                            var1640 = var1669 - relativeTo109.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy35 = o1.cy;
                                    o1Cy36 = o1.cy;
                                    o1Yr18 = o1.yr;
                                    var1680 = (o1Cy36 + o1.yr) * 24.0;
                                    o1Hei29 = o1.hei;
                                    var1684 = var1680 - o1.hei * 0.5;
                                    o1Hei30 = o1.hei;
                                    var1688 = var1684 + o1.hei * 0.5;
                                    heiPx11 = areaVertBot2.heiPx;
                                    var1341 = var1640 < var1688 + areaVertBot2.heiPx * 0.5;
                                } else {
                                    var1341 = false;
                                }
                            }
                        } else {
                            if (areaVertBot2.isCircle) {
                                if (areaVertBot2.relativeTo == null) {
                                    var1698 = areaVertBot2.x;
                                } else {
                                    relativeTo110 = areaVertBot2.relativeTo;
                                    cx38 = relativeTo110.cx;
                                    cx39 = relativeTo110.cx;
                                    xr20 = relativeTo110.xr;
                                    var1703 = cx39 + relativeTo110.xr;
                                    relativeTo111 = areaVertBot2.relativeTo;
                                    var1698 = var1703 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                if (areaVertBot2.relativeTo == null) {
                                    var1714 = areaVertBot2.y;
                                } else {
                                    relativeTo112 = areaVertBot2.relativeTo;
                                    if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                        relativeTo113 = areaVertBot2.relativeTo;
                                        cy74 = relativeTo113.cy;
                                        cy75 = relativeTo113.cy;
                                        yr38 = relativeTo113.yr;
                                        var1728 = cy75 + relativeTo113.yr;
                                        relativeTo114 = areaVertBot2.relativeTo;
                                        var1714 = var1728 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                    } else {
                                        relativeTo115 = areaVertBot2.relativeTo;
                                        cy76 = relativeTo115.cy;
                                        cy77 = relativeTo115.cy;
                                        yr39 = relativeTo115.yr;
                                        var1742 = cy77 + relativeTo115.yr;
                                        hei20 = relativeTo115.hei;
                                        var1714 = var1742 * 24.0 - relativeTo115.hei * 0.5 + areaVertBot2.y;
                                    }
                                }
                                o1Cx37 = o1.cx;
                                o1Cx38 = o1.cx;
                                o1Xr19 = o1.xr;
                                var1756 = (o1Cx38 + o1.xr) * 24.0;
                                o1Cy37 = o1.cy;
                                o1Cy38 = o1.cy;
                                o1Yr19 = o1.yr;
                                var1762 = (o1Cy38 + o1.yr) * 24.0;
                                o1Hei31 = o1.hei;
                                var1766 = var1762 - o1.hei * 0.5;
                                widPx28 = areaVertBot2.widPx;
                                var1780 = areaVertBot2.widPx / 24.0 * 24.0 * 0.5;
                                o1Radius25 = o1.radius;
                                var1782 = var1780 + o1.radius;
                                widPx29 = areaVertBot2.widPx;
                                var1785 = areaVertBot2.widPx / 24.0;
                                o1Radius26 = o1.radius;
                                var1341 = (var1698 - var1756) * (var1698 - var1756) + (var1714 - var1766) * (var1714 - var1766) <= var1782 * (var1785 * 24.0 * 0.5 + o1.radius);
                            } else {
                                if (areaVertBot2.relativeTo == null) {
                                    var1796 = areaVertBot2.x;
                                } else {
                                    relativeTo116 = areaVertBot2.relativeTo;
                                    cx40 = relativeTo116.cx;
                                    cx41 = relativeTo116.cx;
                                    xr21 = relativeTo116.xr;
                                    var1801 = cx41 + relativeTo116.xr;
                                    relativeTo117 = areaVertBot2.relativeTo;
                                    var1796 = var1801 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                }
                                o1Cx39 = o1.cx;
                                o1Cx40 = o1.cx;
                                o1Xr20 = o1.xr;
                                var1815 = (o1Cx40 + o1.xr) * 24.0;
                                widPx30 = areaVertBot2.widPx;
                                var1819 = var1796 - areaVertBot2.widPx * 0.5;
                                o1Radius27 = o1.radius;
                                if (var1815 >= var1819 - o1.radius * 0.75) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1826 = areaVertBot2.x;
                                    } else {
                                        relativeTo118 = areaVertBot2.relativeTo;
                                        cx42 = relativeTo118.cx;
                                        cx43 = relativeTo118.cx;
                                        xr22 = relativeTo118.xr;
                                        var1831 = cx43 + relativeTo118.xr;
                                        relativeTo119 = areaVertBot2.relativeTo;
                                        var1826 = var1831 * 24.0 + areaVertBot2.x * areaVertBot2.relativeTo.dir;
                                    }
                                    o1Cx41 = o1.cx;
                                    o1Cx42 = o1.cx;
                                    o1Xr21 = o1.xr;
                                    var1843 = o1Cx42 + o1.xr;
                                    widPx31 = areaVertBot2.widPx;
                                    var1849 = var1826 + areaVertBot2.widPx * 0.5;
                                    o1Radius28 = o1.radius;
                                    var1854 = var1843 * 24.0 < var1849 + o1.radius * 0.75;
                                } else {
                                    var1854 = false;
                                }
                                if (var1854) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1857 = areaVertBot2.y;
                                    } else {
                                        relativeTo120 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo121 = areaVertBot2.relativeTo;
                                            cy78 = relativeTo121.cy;
                                            cy79 = relativeTo121.cy;
                                            yr40 = relativeTo121.yr;
                                            var1871 = cy79 + relativeTo121.yr;
                                            relativeTo122 = areaVertBot2.relativeTo;
                                            var1857 = var1871 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo123 = areaVertBot2.relativeTo;
                                            cy80 = relativeTo123.cy;
                                            cy81 = relativeTo123.cy;
                                            yr41 = relativeTo123.yr;
                                            var1885 = cy81 + relativeTo123.yr;
                                            hei21 = relativeTo123.hei;
                                            var1857 = var1885 * 24.0 - relativeTo123.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy39 = o1.cy;
                                    o1Cy40 = o1.cy;
                                    o1Yr20 = o1.yr;
                                    var1899 = (o1Cy40 + o1.yr) * 24.0;
                                    o1Hei32 = o1.hei;
                                    var1903 = var1899 - o1.hei * 0.5;
                                    heiPx12 = areaVertBot2.heiPx;
                                    var1907 = var1857 - areaVertBot2.heiPx * 0.5;
                                    o1Radius29 = o1.radius;
                                    var1912 = var1903 >= var1907 - o1.radius * 0.75;
                                } else {
                                    var1912 = false;
                                }
                                if (var1912) {
                                    if (areaVertBot2.relativeTo == null) {
                                        var1915 = areaVertBot2.y;
                                    } else {
                                        relativeTo124 = areaVertBot2.relativeTo;
                                        if (areaVertBot2.relativeTo.affects[0].length > 0) {
                                            relativeTo125 = areaVertBot2.relativeTo;
                                            cy82 = relativeTo125.cy;
                                            cy83 = relativeTo125.cy;
                                            yr42 = relativeTo125.yr;
                                            var1929 = cy83 + relativeTo125.yr;
                                            relativeTo126 = areaVertBot2.relativeTo;
                                            var1915 = var1929 * 24.0 - areaVertBot2.relativeTo.hei * 0.5 + areaVertBot2.y;
                                        } else {
                                            relativeTo127 = areaVertBot2.relativeTo;
                                            cy84 = relativeTo127.cy;
                                            cy85 = relativeTo127.cy;
                                            yr43 = relativeTo127.yr;
                                            var1943 = cy85 + relativeTo127.yr;
                                            hei22 = relativeTo127.hei;
                                            var1915 = var1943 * 24.0 - relativeTo127.hei * 0.5 + areaVertBot2.y;
                                        }
                                    }
                                    o1Cy41 = o1.cy;
                                    o1Cy42 = o1.cy;
                                    o1Yr21 = o1.yr;
                                    var1957 = (o1Cy42 + o1.yr) * 24.0;
                                    o1Hei33 = o1.hei;
                                    var1961 = var1957 - o1.hei * 0.5;
                                    heiPx13 = areaVertBot2.heiPx;
                                    var1965 = var1915 + areaVertBot2.heiPx * 0.5;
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
        var var18: Float;
        var var20: Array<Dynamic>;
        var var6: Bool = (switch (r) { case __ClosureCtx_13332.Ctx(__param, _, _): __param; })[0];
        if (!var6) {
            var chargeF2: Float = (switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).chargeF;
            if (chargeF2 > 0.0) {
                var18 = (switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).framesToSec((switch (r) { case __ClosureCtx_13332.Ctx(_, __param, _): __param; }).chargeF);
            } else {
                var18 = 0.0;
            }
            if (var18 <= 0.32) {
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
        var var75: Float;
        var var81: Float;
        var var84: Int;
        var pf: Platform;
        var var92: Float;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var112: Float;
        var relativeTo2: Entity;
        var var143: Float;
        var relativeTo3: Entity;
        var var34: Bool;
        var var175: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var38: Bool;
        var var232: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var109: Bool;
        var var294: Float;
        var relativeTo8: Entity;
        var var320: Float;
        var relativeTo9: Entity;
        var var345: Bool;
        var var347: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var400: Bool;
        var var402: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var460: Float;
        var relativeTo14: Entity;
        var var476: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var518: Float;
        var var528: Float;
        var var557: Float;
        var relativeTo17: Entity;
        var var587: Float;
        var relativeTo18: Entity;
        var var615: Bool;
        var var618: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var673: Bool;
        var var676: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var741: Float;
        var var761: Float;
        var var45: LevelMap;
        var var783: Int;
        var areaHor4: tool.Area;
        var var786: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var var821: Int;
        var var54: { var e: Int; var s: Int; };
        var areaHor6: tool.Area;
        var var848: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var var885: en.mob.Lancer;
        var var886: pr.Level;
        var fx2: Fx;
        var var890: Float;
        var var894: Float;
        var var895: en.mob.Lancer;
        var areaHor7: tool.Area;
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var var58: Float = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dir * (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bumpCCHor;
        var life2: Int = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).life;
        if (life2 > 0 && !(switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).destroyed) {
            var var62: Int = (var58 > 0.0 ? 1 : -1);
            var var72: Float = 0.5 + ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dx + (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            if ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf() == null) {
                var75 = 0.0;
            } else {
                var81 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).xr;
                if (var62 == -1) {
                    var84 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf().left;
                } else {
                    pf = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).get_pf();
                    var84 = pf.left + pf.wid - 1 + 1;
                }
                var92 = var81 - var84;
                var75 = (var92 < 0.0 ? -var92 : var92);
            }
            if (var72 < var75) {
                (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).bump(var58, 0.0, true);
            }
        }
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).lockAiS((switch (inf) { case __ClosureCtx_13337.Ctx(__param, _, _): __param; }).lockAiAfter);
        if ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._team == null) {
            o = null;
        } else {
            var var101: tool.Team = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._team;
            o = var101.opponentsIterator.reset(var101);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var areaHor2: tool.Area = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (areaHor2.isCircle) {
                        if (areaHor2.relativeTo == null) {
                            var112 = areaHor2.x;
                        } else {
                            relativeTo2 = areaHor2.relativeTo;
                            var112 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var112 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var143 = areaHor2.x;
                            } else {
                                relativeTo3 = areaHor2.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var34 = var143 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        if (var34) {
                            if (areaHor2.relativeTo == null) {
                                var175 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = areaHor2.relativeTo;
                                    var175 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo5 = areaHor2.relativeTo;
                                    var175 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var38 = var175 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            if (areaHor2.relativeTo == null) {
                                var232 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = areaHor2.relativeTo;
                                    var232 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo7 = areaHor2.relativeTo;
                                    var232 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var109 = var232 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + areaHor2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var109 = false;
                        }
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var294 = areaHor2.x;
                        } else {
                            relativeTo8 = areaHor2.relativeTo;
                            var294 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (var294 >= (o1.cx + o1.xr) * 24.0 - o1.radius - areaHor2.widPx * 0.5) {
                            if (areaHor2.relativeTo == null) {
                                var320 = areaHor2.x;
                            } else {
                                relativeTo9 = areaHor2.relativeTo;
                                var320 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var345 = var320 < (o1.cx + o1.xr) * 24.0 + o1.radius + areaHor2.widPx * 0.5;
                        } else {
                            var345 = false;
                        }
                        if (var345) {
                            if (areaHor2.relativeTo == null) {
                                var347 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = areaHor2.relativeTo;
                                    var347 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo11 = areaHor2.relativeTo;
                                    var347 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var400 = var347 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - areaHor2.heiPx * 0.5;
                        } else {
                            var400 = false;
                        }
                        if (var400) {
                            if (areaHor2.relativeTo == null) {
                                var402 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = areaHor2.relativeTo;
                                    var402 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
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
                        if (areaHor2.relativeTo == null) {
                            var460 = areaHor2.x;
                        } else {
                            relativeTo14 = areaHor2.relativeTo;
                            var460 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if (areaHor2.relativeTo == null) {
                            var476 = areaHor2.y;
                        } else {
                            if (areaHor2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = areaHor2.relativeTo;
                                var476 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                            } else {
                                relativeTo16 = areaHor2.relativeTo;
                                var476 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + areaHor2.y;
                            }
                        }
                        var518 = (o1.cx + o1.xr) * 24.0;
                        var528 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var109 = (var460 - var518) * (var460 - var518) + (var476 - var528) * (var476 - var528) <= (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (areaHor2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (areaHor2.relativeTo == null) {
                            var557 = areaHor2.x;
                        } else {
                            relativeTo17 = areaHor2.relativeTo;
                            var557 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var557 - areaHor2.widPx * 0.5 - o1.radius * 0.75) {
                            if (areaHor2.relativeTo == null) {
                                var587 = areaHor2.x;
                            } else {
                                relativeTo18 = areaHor2.relativeTo;
                                var587 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + areaHor2.x * areaHor2.relativeTo.dir;
                            }
                            var615 = (o1.cx + o1.xr) * 24.0 < var587 + areaHor2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var615 = false;
                        }
                        if (var615) {
                            if (areaHor2.relativeTo == null) {
                                var618 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = areaHor2.relativeTo;
                                    var618 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
                                    relativeTo20 = areaHor2.relativeTo;
                                    var618 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + areaHor2.y;
                                }
                            }
                            var673 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var618 - areaHor2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var673 = false;
                        }
                        if (var673) {
                            if (areaHor2.relativeTo == null) {
                                var676 = areaHor2.y;
                            } else {
                                if (areaHor2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = areaHor2.relativeTo;
                                    var676 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - areaHor2.relativeTo.hei * 0.5 + areaHor2.y;
                                } else {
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
        if (areaHor5.relativeTo == null) {
            var741 = areaHor5.x;
        } else {
            var relativeTo23: Entity = areaHor5.relativeTo;
            var741 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + areaHor5.x * areaHor5.relativeTo.dir;
        }
        var areaHor3: tool.Area = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
        if (areaHor3.relativeTo == null) {
            var761 = areaHor3.x;
        } else {
            var relativeTo24: Entity = areaHor3.relativeTo;
            var761 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + areaHor3.x * areaHor3.relativeTo.dir;
        }
        var var778: Int = Std.int(var761 + areaHor3.widPx * 0.5);
        for (var779 in Std.int(var741 - areaHor5.widPx * 0.5)...var778) {
            if ((switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._level == null) {
                var45 = null;
            } else {
                var45 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; })._level.map;
            }
            var783 = Std.int(var779 / 24);
            areaHor4 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            if (areaHor4.relativeTo == null) {
                var786 = areaHor4.y;
            } else {
                if (areaHor4.relativeTo.affects[0].length > 0) {
                    relativeTo25 = areaHor4.relativeTo;
                    var786 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - areaHor4.relativeTo.hei * 0.5 + areaHor4.y;
                } else {
                    relativeTo26 = areaHor4.relativeTo;
                    var786 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + areaHor4.y;
                }
            }
            var821 = Std.int(var786 / 24.0);
            if (var783 < 0 || var783 >= var45.wid || var821 < 0 || var821 >= var45.hei || var45.collisions[var783 + var821 * var45.wid] & 225 == 1) {
                if (var43 == null) {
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
            areaHor6 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).areaHor;
            if (areaHor6.relativeTo == null) {
                var848 = areaHor6.y;
            } else {
                if (areaHor6.relativeTo.affects[0].length > 0) {
                    relativeTo27 = areaHor6.relativeTo;
                    var848 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - areaHor6.relativeTo.hei * 0.5 + areaHor6.y;
                } else {
                    relativeTo28 = areaHor6.relativeTo;
                    var848 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + areaHor6.y;
                }
            }
            var885 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; });
            var886 = var885._level;
            fx2 = var885._level.fx;
            var890 = var841.s - 4;
            var894 = var841.e + 4;
            var895 = (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; });
            areaHor7 = var895.areaHor;
            fx2.lancerGoThroughWall(var890, var894, var848, var895.areaHor.heiPx * 0.25, (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).dir);
        }
        (switch (inf) { case __ClosureCtx_13337.Ctx(_, _, __param): __param; }).getOldSkill("cc2").prepare(null);
    }

    public static function __anon_28179(r: Float): Void {
    }

    public static function __anon_28184(r: Float): Void {
    }
}
