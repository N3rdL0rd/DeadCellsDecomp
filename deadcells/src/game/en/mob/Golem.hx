// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_13081 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Golem);
}

class Golem extends en.Mob {
    public static var __eclids: Array<Int> = [10527, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Golem);

    public var tcx: Null<Int>;
    public var punchArea: tool.Area;
    public var isAngry: Bool;
    public var fxPunch: HSprite;
    public var orgues: Array<{ var e: HSprite; var s: Float; var t: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Golem", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 36.0;
        this.tcx = null;
        this.multGlobalCD = 0.5;
        super.setAffectResist(8, 0.5);
        this.isAngry = false;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Golem {
        var e: en.mob.Golem = new en.mob.Golem(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function setAngry(): Void {
        this.isAngry = true;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(this._infos.glowInnerColor, Int), 14025218, null, this.spr);
        this.initSkills();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.orgues = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var get2: SpriteLib = Assets.lib.get("atlas/golem.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/golem_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var var18: Bool;
        var var71: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap = (this._level == null ? null : this._level.map);
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var51b: LevelMap = (this._level == null ? null : this._level.map);
                    var var53b: Int = this.cx;
                    var var54b: Int = this.cy;
                    var18 = var53b >= 0 && var53b < var51b.wid && var54b >= 0 && var54b < var51b.hei && var51b.collisions[var53b + var54b * var51b.wid] & 512 != 0;
                } else {
                    var18 = false;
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap = (this._level == null ? null : this._level.map);
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var51b: LevelMap = (this._level == null ? null : this._level.map);
                    var var53b: Int = this.cx;
                    var var54b: Int = this.cy;
                    var18 = var53b >= 0 && var53b < var51b.wid && var54b >= 0 && var54b < var51b.hei && var51b.collisions[var53b + var54b * var51b.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "Idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "Idle", "stunIdle", null, null, null);
        var var95: Null<Float> = 0.5;
        var var97: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object<Dynamic> = null;
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxGolemPunch", 0, null);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var95, Float);
        pivot2.centerFactorY = cast(var97, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.fxPunch = hSprite;
        this.fxPunch.get_anim().play("fxGolemPunch", null, null).loop(null);
        this.fxPunch.alpha = 0.0;
        this._level.scroller.addChildAt(this.fxPunch, this.curLayer + 1);
        if (this.isAngry) {
            this.setAngry();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dashing") {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1170210816);
            this.tw.create_(function(): Dynamic {
                return this.fxPunch.alpha;
            }, function(var1: Dynamic): Void {
                this.fxPunch.alpha = cast(var1, Float);
            }, null, 0.0, null, 100.0);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.punchArea = new tool.Area(72.0, cast 48);
        this.punchArea.setRelativePos(this, this.punchArea.widPx * 0.5, 0.0);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("megaPunch");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        return;
    };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargePunchGolem(this.__uid, (this.cx + this.xr) * 24.0 - this.dir * 50, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, r, 15700282); };
        atk.dynOnExecute = function(__lam0: Float): Void {
                this.spr.get_anim().play("atk", null, null).loop(null).stopOnLastFrame();
                this.cd._setF(1170210816, 0.5 * this.cd.baseFps, false);
                this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float) * 1.5, 0.0, 3.0, false);
                this.get_mvWalk().onEndJump = function() {


                var var1: en.mob.Golem = this;
                this.spr.get_anim().stopWithStateAnims();
                var lockAfter: Float = this.getOldSkillInfos("megaPunch").lockAiAfter;
                this.lockAiS(lockAfter);
                this.cd._unsetK(1170210816);
                var cdInst: tool.Cooldown.CdInst;




                this.tw.create_(function(): Dynamic { return var1.fxPunch.alpha; }, function(var1_in: Dynamic): Void {
                    var1.fxPunch.alpha = cast(var1_in, Float);
                }, null, 0.0, null, 100.0);
                this.cancelVelocities();
            };
                var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(1170210816);
                this.lockAiS(((get4 == null ? 0.0 : get4.frames)) / this.cd.baseFps + cast(inf.props.duration, Float));
                atk.playReleaseSfx(null, null);
                var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxPunch.alpha; }, function(atk_in: Dynamic): Void { this.fxPunch.alpha = cast(atk_in, Float); }, null, 1.0, 100.0);
                var var40: tool.Team.TeamIterator;
                if (this._team == null) {
                    var40 = null;
                } else {
                    var var125: tool.Team = this._team;
                    var40 = var125.opponentsIterator.reset(var125);
                }
                while (var40.hasNext()) {
                    var next2: Entity;
                    next2 = var40.next();
                    if (next2.isDodgingWithoutParry()) {
                        continue;
                    }
                    var var131: Float;
                    if (next2 == null) {
                        var131 = 99999.0;
                    } else {
                        var k: Float = 0.020833333333333332;
                        var var141: Float = this.cx + this.xr - (next2.cx + next2.xr);
                        var var157: Float = this.cy + this.yr - k * this.hei - (next2.cy + next2.yr - k * next2.hei);
                        var131 = var141 * var141 + var157 * var157;
                    }
                    if (var131 <= 9.0) {
                        var punchArea2: tool.Area = this.punchArea;
                        var var165: Bool;
                        if (next2.life > 0 && !next2.destroyed) {
                            if (next2.useRectHitbox) {
                                if (punchArea2.isCircle) {
                                    var var168: Float;
                                    if (punchArea2.relativeTo == null) {
                                        var168 = punchArea2.x;
                                    } else {
                                        var relativeTo2: Entity;
                                        relativeTo2 = punchArea2.relativeTo;
                                        var168 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                    }
                                    var var52: Bool;
                                    if (var168 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var var199: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var199 = punchArea2.x;
                                        } else {
                                            var relativeTo3: Entity;
                                            relativeTo3 = punchArea2.relativeTo;
                                            var199 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                        }
                                        var52 = var199 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var52 = false;
                                    }
                                    var var54: Bool;
                                    if (var52) {
                                        var var231: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var231 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo4: Entity;
                                                relativeTo4 = punchArea2.relativeTo;
                                                var231 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo5: Entity;
                                                relativeTo5 = punchArea2.relativeTo;
                                                var231 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var54 = var231 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var54 = false;
                                    }
                                    if (var54) {
                                        var var290: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var290 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo6: Entity;
                                                relativeTo6 = punchArea2.relativeTo;
                                                var290 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo7: Entity;
                                                relativeTo7 = punchArea2.relativeTo;
                                                var290 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var165 = var290 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var165 = false;
                                    }
                                } else {
                                    var var352: Float;
                                    if (punchArea2.relativeTo == null) {
                                        var352 = punchArea2.x;
                                    } else {
                                        var relativeTo8: Entity;
                                        relativeTo8 = punchArea2.relativeTo;
                                        var352 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                    }
                                    var var403: Bool;
                                    if (var352 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx * 0.5) {
                                        var var378: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var378 = punchArea2.x;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = punchArea2.relativeTo;
                                            var378 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                        }
                                        var403 = var378 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx * 0.5;
                                    } else {
                                        var403 = false;
                                    }
                                    var var458: Bool;
                                    if (var403) {
                                        var var405: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var405 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo10: Entity;
                                                relativeTo10 = punchArea2.relativeTo;
                                                var405 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo11: Entity;
                                                relativeTo11 = punchArea2.relativeTo;
                                                var405 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var458 = var405 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.heiPx * 0.5;
                                    } else {
                                        var458 = false;
                                    }
                                    if (var458) {
                                        var var460: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var460 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo12: Entity;
                                                relativeTo12 = punchArea2.relativeTo;
                                                var460 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = punchArea2.relativeTo;
                                                var460 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var165 = var460 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.heiPx * 0.5;
                                    } else {
                                        var165 = false;
                                    }
                                }
                            } else {
                                if (punchArea2.isCircle) {
                                    var var518: Float;
                                    if (punchArea2.relativeTo == null) {
                                        var518 = punchArea2.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = punchArea2.relativeTo;
                                        var518 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                    }
                                    var var534: Float;
                                    if (punchArea2.relativeTo == null) {
                                        var534 = punchArea2.y;
                                    } else {
                                        if (punchArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo15: Entity;
                                            relativeTo15 = punchArea2.relativeTo;
                                            var534 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = punchArea2.relativeTo;
                                            var534 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea2.y;
                                        }
                                    }
                                    var var576: Float;
                                    var576 = (next2.cx + next2.xr) * 24.0;
                                    var var586: Float;
                                    var586 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5;
                                    var165 = (var518 - var576) * (var518 - var576) + (var534 - var586) * (var534 - var586) <= (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius) * (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius);
                                } else {
                                    var var614: Float;
                                    if (punchArea2.relativeTo == null) {
                                        var614 = punchArea2.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = punchArea2.relativeTo;
                                        var614 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                    }
                                    var var672: Bool;
                                    if ((next2.cx + next2.xr) * 24.0 >= var614 - punchArea2.widPx * 0.5 - next2.radius * 0.75) {
                                        var var644: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var644 = punchArea2.x;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = punchArea2.relativeTo;
                                            var644 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                        }
                                        var672 = (next2.cx + next2.xr) * 24.0 < var644 + punchArea2.widPx * 0.5 + next2.radius * 0.75;
                                    } else {
                                        var672 = false;
                                    }
                                    var var730: Bool;
                                    if (var672) {
                                        var var675: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var675 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = punchArea2.relativeTo;
                                                var675 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo20: Entity;
                                                relativeTo20 = punchArea2.relativeTo;
                                                var675 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var730 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 >= var675 - punchArea2.heiPx * 0.5 - next2.radius * 0.75;
                                    } else {
                                        var730 = false;
                                    }
                                    if (var730) {
                                        var var733: Float;
                                        if (punchArea2.relativeTo == null) {
                                            var733 = punchArea2.y;
                                        } else {
                                            if (punchArea2.relativeTo.affects[0].length > 0) {
                                                var relativeTo21: Entity;
                                                relativeTo21 = punchArea2.relativeTo;
                                                var733 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                            } else {
                                                var relativeTo22: Entity;
                                                relativeTo22 = punchArea2.relativeTo;
                                                var733 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea2.y;
                                            }
                                        }
                                        var165 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 < var733 + punchArea2.heiPx * 0.5 + next2.radius * 0.75;
                                    } else {
                                        var165 = false;
                                    }
                                }
                            }
                        } else {
                            var165 = false;
                        }
                        if (var165) {
                            next2.cancelVelocities();
                            var createFromMob2: tool.atk.AttackData;
                            var punchPower: Dynamic = this.getOldSkillInfos("megaPunch").power;
                            createFromMob2 = tool.atk.AttackUtils.createFromMob(this, punchPower, null);
                            tool.atk.AttackUtils.hit(createFromMob2, next2);
                            if (!Std.is(next2, en.PerfectDodgeCollision)) {
                                if (next2.affects[3].length <= 0) {
                                    this.cd._setF(591396864, 0.5 * this.cd.baseFps, false);
                                    this.get_mvWalk().cancelJump();
                                    this.cancelVelocities();
                                    next2.bump((this.dir * 2) * ((createFromMob2.isSuccess() ? 1.0 : 0.3)), -0.1, null);
                                    var var847: en.mob.Golem;
                                    var847 = this;
                                    this.spr.get_anim().stopWithStateAnims();
                                    var lockAfter: Float = this.getOldSkillInfos("megaPunch").lockAiAfter;
                                    this.lockAiS(lockAfter);
                                    this.cd._unsetK(1170210816);







                                    this.tw.create_(function(): Dynamic { return var847.fxPunch.alpha; }, function(var1: Dynamic): Void { var847.fxPunch.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                                }
                            }
                        }
                    }
                }
        };
        atk.canUse = () -> this.isOnScreen;
        if (this.isAngry) {
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stunGround");
            var stunGroundAttack: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            stunGroundAttack.addFrontRect(cast(inf1.props.range, Int), 3.0, null, null, null);
            stunGroundAttack.setTimers(inf1.charge, inf1.coolDown, null);
            stunGroundAttack.dynOnChargeStart = () -> {
        this.spr.get_anim().play("smashLoad", null, null).loop(null);
        stunGroundAttack.playChargeSfx(null, null);
        return;
    };
            stunGroundAttack.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("smash", null, null);
            };
            stunGroundAttack.dynOnExecute = (inf) -> {
        var var6: LevelMap;
        var var97: LevelMap;
        var o: tool.Team.TeamIterator;
        var var196: LevelMap;
        var var227: Bool;
        var var207: LevelMap;
        var var209: Int;
        var var210: Int;
        for (i in 1...999) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var var47: en.mob.Golem = this;
            if (!(var6.hasColl((var47.cx + i), (this.cy + 1)) ? !((this._level == null ? null : this._level.map).hasColl((this.cx + i), this.cy)) : false)) {
                break;
            }
            this.addOrgue(this.cx + i, this.cy);
        }
        for (i in 0...999) {
            if (this._level == null) {
                var97 = null;
            } else {
                var97 = this._level.map;
            }
            var var100: en.mob.Golem = this;
            if (!(var97.hasColl((var100.cx - i), (this.cy + 1)) ? !((this._level == null ? null : this._level.map).hasColl((this.cx - i), this.cy)) : false)) {
                break;
            }
            this.addOrgue(this.cx - i, this.cy);
        }
        this._level.viewport.shakeS(0.0, 1.0, 1.0);
        if (this._team == null) {
            o = null;
        } else {
            var var162: tool.Team = this._team;
            o = var162.opponentsIterator.reset(var162);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.get_pf() == this.get_pf()) {
                if (o1._level != null) {
                    if ((o1._level == null ? null : o1._level.map) != null) {
                        var227 = (o1._level == null ? null : o1._level.map).hasColl(o1.cx, (o1.cy + 1)) && o1.yr >= (o1._level == null ? null : o1._level.map).getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr) && o1.dy == 0.0 || !o1.ignoreSlopes && Math.abs(o1.dy) < 0.1 && ({
                            var slopeMap: LevelMap = (o1._level == null ? null : o1._level.map);
                            var slopeX: Int = o1.cx;
                            var slopeY: Int = o1.cy;
                            slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        });
                    } else {
                        var227 = false;
                    }
                } else {
                    var227 = false;
                }
            } else {
                var227 = false;
            }
            if (var227) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, o1);
                if (a.isSuccess()) {
                    o1.setAffectS(8, cast(inf1.props.stunTime, Float), true);
                }
            }
        }
        this.lockAiS(inf1.lockAiAfter);
        stunGroundAttack.playReleaseSfx(null, null);
        return;
    };
            stunGroundAttack.canUse = () -> this.isOnScreen;
        }
        var inf11: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf11);
        atk1.addSurroundingCircle(inf11.radius);
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnCharging = (atk) -> {
        var var11: Bool;
        var var12: Float;
        var var37: Bool;
        var var137: LevelMap;
        var var139: Int;
        var var140: Int;
        var11 = this.cd._hasSetF(-2053111808, 0.1 * this.cd.baseFps, false);
        if (!var11) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var nemesisTarget3: Entity = this.nemesisTarget;
            this._level.fx.golemTpBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, 16715008, 16745984, atk, true, null);
        }
        this._level.fx.chargeCaster(this.nemesisTarget, atk, 16745984);
        var nemesisTarget4: Entity = this.nemesisTarget;
        if (nemesisTarget4._level != null) {
            if ((nemesisTarget4._level == null ? null : nemesisTarget4._level.map) != null) {
                var37 = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).hasColl(nemesisTarget4.cx, (nemesisTarget4.cy + 1)) && nemesisTarget4.yr >= (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr) && nemesisTarget4.dy == 0.0 || !nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                    var slopeX: Int = nemesisTarget4.cx;
                    var slopeY: Int = nemesisTarget4.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                var37 = false;
            }
        } else {
            var37 = false;
        }
        if (var37 && this.nemesisTarget.get_pf() == this.get_pf()) {
            atk1.interrupt();
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var viewport2: Viewport = this._level.viewport;
        viewport2.cd._setCd(226492416, 0.5 * viewport2.cd.baseFps, false, null);
        this.lockAiS(0.75);
        var nemesisTarget2: Entity = this.nemesisTarget;
        var nemesisTarget3: Entity = this.nemesisTarget;
        this._level.fx.entityTeleport((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, (cast(this.tcx, Int) : Int) * 24, this.cy * 24, 16737792);
        this.nemesisTarget.setPosCase(cast(this.tcx, Int), this.cy, null, null);
        this.lookAt(this.nemesisTarget);
        atk1.playReleaseSfx(null, null);
        this.tcx = null;
        return;
    };
        atk1.dynOnInterrupt = function(r): Void { this.tcx = null; };
    }

    public function addOrgue(tcx: Int, tcy: Int): Void {
        var n: Int = 5 + Std.random(2);
        for (i in 0...n) {
            var assetsFxEnemy: SpriteLib;
            assetsFxEnemy = Assets.fxEnemy;
            var rtChooser:Int->Int = null;
            var rtParent:Null<h2d.Object<Dynamic>> = null;
            var rtFirst = 0;
            if (rtFirst < 0 || !assetsFxEnemy.groups.exists("golemOrgue") || (assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length <= rtFirst) {
                throw "Unknown group " + "golemOrgue";
            }
            var var22: ((Int) -> Int);
            var22 = (rtChooser == null ? Std.random : rtChooser);
            var var23: Null<Int> = var22((assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length);
            var rtSmooth:Null<Bool> = null;
            if (var23 == null) {
                var23 = 0;
            }
            var e: HSprite;
            e = new HSprite(assetsFxEnemy, "golemOrgue", var23);
            if (rtParent != null) {
                rtParent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSmooth != null) {
                e.smooth = rtSmooth;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.95;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            e.posChanged = true;
            e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
            e.posChanged = true;
            e.y = (tcy + 1) * 24;
            var s: Float;
            s = 0.5 + Math.random() * 0.5;
            var var80: Float;
            var80 = s * 1.5;
            e.posChanged = true;
            e.scaleX = var80;
            e.posChanged = true;
            e.scaleY = var80;
            this.orgues.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
        }
    }

    public override function setAttackTarget(t: Entity): Void {
        super.setAttackTarget(t);
        if (t != null) {
            this.nemesisTarget = this._level.game.hero;
        }
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.cd.fastCheck.exists(1170210816)) {
            return;
        }
        var var8: tool.Team.TeamIterator;
        if (this._team == null) {
            var8 = null;
        } else {
            var var51: tool.Team = this._team;
            var8 = var51.opponentsIterator.reset(var51);
        }
        while (var8.hasNext()) {
            var next2: Entity;
            next2 = var8.next();
            if (next2.isDodgingWithoutParry()) {
                continue;
            }
            var var12: Float;
            if (next2 == null) {
                var12 = 99999.0;
            } else {
                var var62: Float = this.cx + this.xr - (next2.cx + next2.xr);
                var var75: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (next2.cy + next2.yr - 0.020833333333333332 * next2.hei);
                var12 = var62 * var62 + var75 * var75;
            }
            if (var12 <= 9.0) {
                var punchArea2: tool.Area = this.punchArea;
                var var82: Bool;
                if (next2.life > 0 && !next2.destroyed) {
                    if (next2.useRectHitbox) {
                        if (punchArea2.isCircle) {
                            var var85: Float;
                            if (punchArea2.relativeTo == null) {
                                var85 = punchArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = punchArea2.relativeTo;
                                var85 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var23: Bool;
                            if (var85 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var116: Float;
                                if (punchArea2.relativeTo == null) {
                                    var116 = punchArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = punchArea2.relativeTo;
                                    var116 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var23 = var116 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var26: Bool;
                            if (var23) {
                                var var148: Float;
                                if (punchArea2.relativeTo == null) {
                                    var148 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = punchArea2.relativeTo;
                                        var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = punchArea2.relativeTo;
                                        var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var26 = var148 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var26 = false;
                            }
                            if (var26) {
                                var var205: Float;
                                if (punchArea2.relativeTo == null) {
                                    var205 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = punchArea2.relativeTo;
                                        var205 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = punchArea2.relativeTo;
                                        var205 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = var205 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var82 = false;
                            }
                        } else {
                            var var267: Float;
                            if (punchArea2.relativeTo == null) {
                                var267 = punchArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = punchArea2.relativeTo;
                                var267 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var318: Bool;
                            if (var267 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx * 0.5) {
                                var var293: Float;
                                if (punchArea2.relativeTo == null) {
                                    var293 = punchArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = punchArea2.relativeTo;
                                    var293 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var318 = var293 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx * 0.5;
                            } else {
                                var318 = false;
                            }
                            var var373: Bool;
                            if (var318) {
                                var var320: Float;
                                if (punchArea2.relativeTo == null) {
                                    var320 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = punchArea2.relativeTo;
                                        var320 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = punchArea2.relativeTo;
                                        var320 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var373 = var320 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.heiPx * 0.5;
                            } else {
                                var373 = false;
                            }
                            if (var373) {
                                var var375: Float;
                                if (punchArea2.relativeTo == null) {
                                    var375 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = punchArea2.relativeTo;
                                        var375 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = punchArea2.relativeTo;
                                        var375 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = var375 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.heiPx * 0.5;
                            } else {
                                var82 = false;
                            }
                        }
                    } else {
                        if (punchArea2.isCircle) {
                            var var433: Float;
                            if (punchArea2.relativeTo == null) {
                                var433 = punchArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = punchArea2.relativeTo;
                                var433 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var449: Float;
                            if (punchArea2.relativeTo == null) {
                                var449 = punchArea2.y;
                            } else {
                                if (punchArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = punchArea2.relativeTo;
                                    var449 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = punchArea2.relativeTo;
                                    var449 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea2.y;
                                }
                            }
                            var var491: Float;
                            var491 = (next2.cx + next2.xr) * 24.0;
                            var var501: Float;
                            var501 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5;
                            var82 = (var433 - var491) * (var433 - var491) + (var449 - var501) * (var449 - var501) <= (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius) * (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius);
                        } else {
                            var var529: Float;
                            if (punchArea2.relativeTo == null) {
                                var529 = punchArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = punchArea2.relativeTo;
                                var529 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var587: Bool;
                            if ((next2.cx + next2.xr) * 24.0 >= var529 - punchArea2.widPx * 0.5 - next2.radius * 0.75) {
                                var var559: Float;
                                if (punchArea2.relativeTo == null) {
                                    var559 = punchArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = punchArea2.relativeTo;
                                    var559 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var587 = (next2.cx + next2.xr) * 24.0 < var559 + punchArea2.widPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var587 = false;
                            }
                            var var645: Bool;
                            if (var587) {
                                var var590: Float;
                                if (punchArea2.relativeTo == null) {
                                    var590 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = punchArea2.relativeTo;
                                        var590 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = punchArea2.relativeTo;
                                        var590 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var645 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 >= var590 - punchArea2.heiPx * 0.5 - next2.radius * 0.75;
                            } else {
                                var645 = false;
                            }
                            if (var645) {
                                var var648: Float;
                                if (punchArea2.relativeTo == null) {
                                    var648 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = punchArea2.relativeTo;
                                        var648 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = punchArea2.relativeTo;
                                        var648 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 < var648 + punchArea2.heiPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var82 = false;
                            }
                        }
                    }
                } else {
                    var82 = false;
                }
                if (var82) {
                    next2.cancelVelocities();
                    var createFromMob2: tool.atk.AttackData;
                    createFromMob2 = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("megaPunch").power, null);
                    tool.atk.AttackUtils.hit(createFromMob2, next2);
                    if (!Std.is(next2, en.PerfectDodgeCollision)) {
                        if (next2.affects[3].length <= 0) {
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                            super.get_mvWalk().cancelJump();
                            super.cancelVelocities();
                            var var744: Float;
                            var744 = this.dir * 2;
                            var var746: Float;
                            var746 = (createFromMob2.isSuccess() ? 1.0 : 0.3);
                            next2.bump(var744 * var746, -0.1, null);
                            this.spr.get_anim().stopWithStateAnims();
                            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._unsetK(1170210816);
                            var tw2: Tweenie;
                            tw2 = this.tw;
                            

                            
                            

                            

                            tw2.create_(function(): Dynamic { return this.fxPunch.alpha; }, function(var1: Dynamic): Void { this.fxPunch.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                        }
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (this.nemesisTarget != null && !this.nemesisTarget.canBeDetected()) {
            this.nemesisTarget = null;
        }
        if (!this.isAngry && super.getLifeRatio() < 0.75) {
            this.setAngry();
        }
        var var12: Bool;
        if (this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var var61: Float;
            if (nemesisTarget2 == null) {
                var61 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var66: Float = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var var79: Float = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
                var61 = var66 * var66 + var79 * var79;
            }
            var12 = var61 <= 9.0;
        } else {
            var12 = false;
        }
        if (var12 && this.move.hasTarget()) {
            this.move.stop();
        }
        var var14: Bool;
        if (this.nemesisTarget != null) {
            var nemesisTarget3: Entity = this.nemesisTarget;
            var14 = this.dir != ((nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1)));
        } else {
            var14 = false;
        }
        if (var14 && this.delayedVolte == null) {
            super.lookAtDelayed(this.nemesisTarget);
        }
        var var29: Bool;
        if (!super.hasSkillCharging() && super.getOldSkill("teleport").isReady() && this.nemesisTarget != null) {
            var nemesisTarget4: Entity = this.nemesisTarget;
            if ((nemesisTarget4._level != null) && (((nemesisTarget4._level == null ? null : nemesisTarget4._level.map)) != null)) {
                var var105: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                var cx2: Int = nemesisTarget4.cx;
                var var109: Int = nemesisTarget4.cy + 1;
                var29 = var105.hasColl(cx2, var109) && nemesisTarget4.yr >= (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr) && nemesisTarget4.dy == 0.0 || !nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1 && ({
                    var var136: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                    var var138: Int = nemesisTarget4.cx;
                    var var139: Int = nemesisTarget4.cy;
                    var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                });
            } else {
                var29 = false;
            }
        } else {
            var29 = false;
        }
        if (var29 && this.nemesisTarget.canBeDetected() && super.get_pf() != null && this.nemesisTarget.get_pf() != super.get_pf()) {
            var var159: LevelMap = (this._level == null ? null : this._level.map);
            var var165: Int = this.cx + this.dir * 2;
            var cy2: Int = this.cy;
            var var206: Bool = !var159.hasColl(var165, cy2) && (this.dir == 1 && this.cx + this.dir * 2 < ({ var pf: Platform = super.get_pf(); pf.left + pf.wid - 1; }) || this.dir == -1 && this.cx + this.dir * 2 > super.get_pf().left);
            if (var206) {
                this.tcx = this.cx + this.dir * 2;
            } else {
                var var214: LevelMap = (this._level == null ? null : this._level.map);
                var var220: Int = this.cx - this.dir * 2;
                var cy3: Int = this.cy;
                var var260: Bool = !var214.hasColl(var220, cy3) && (this.dir == 1 && this.cx + this.dir * 2 > super.get_pf().left || this.dir == -1 && this.cx + this.dir * 2 < ({ var pf: Platform = super.get_pf(); pf.left + pf.wid - 1; }));
                if (var260) {
                    this.tcx = this.cx - this.dir * 2;
                }
            }
            if (this.tcx != null) {
                super.getOldSkill("teleport").prepare(null);
            }
        }
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            this.cd._unsetK(1170210816);
            this.tw.create_(function(): Dynamic {
                return this.fxPunch.alpha;
            }, function(var1: Dynamic): Void {
                this.fxPunch.alpha = cast(var1, Float);
            }, null, 0.0, null, 100.0);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.orgues) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.orgues = null;
        var fxPunch2: HSprite = this.fxPunch;
        if (fxPunch2 != null && fxPunch2.parent != null) {
            fxPunch2.parent.removeChild(fxPunch2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fxPunch2: HSprite = this.fxPunch;
        fxPunch2.posChanged = true;
        var var4: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        fxPunch2.x = var4;
        fxPunch2.posChanged = true;
        var var39: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        fxPunch2.y = var39;
        var fxPunch3: HSprite = this.fxPunch;
        fxPunch3.posChanged = true;
        fxPunch3.scaleX = this.spr.scaleX;
        if (this.cd.fastCheck.exists(1170210816) && !this.cd._hasSetF(-2051014656, 0.05 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737792);
        }
        for (e in this.orgues) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.posChanged = true;
                var scaleX2: Float;
                scaleX2 = eE.scaleX;
                var var103: Float;
                var103 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var103;
                var eE2: HSprite;
                eE2 = e.e;
                eE2.posChanged = true;
                var scaleY2: Float;
                scaleY2 = eE2.scaleY;
                var var113: Float;
                var113 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var113;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.posChanged = true;
                    var scaleX3: Float;
                    scaleX3 = eE3.scaleX;
                    var var127: Float;
                    var127 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var127 * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    var scaleY3: Float;
                    scaleY3 = eE4.scaleY;
                    var var139: Float;
                    var139 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var139 * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.posChanged = true;
                    var scaleX4: Float;
                    scaleX4 = eE5.scaleX;
                    var var151: Float;
                    var151 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var151;
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    var scaleY4: Float;
                    scaleY4 = eE6.scaleY;
                    var var161: Float;
                    var161 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var161;
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.orgues.remove(e);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Golem.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Golem.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        if (this.tcx == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 1;
            var tcx2: Int = cast(this.tcx, Int);
            if (tcx2 >= 0 && tcx2 < 128) {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = tcx2;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), tcx2);
                @:privateAccess out6.pos += 4;
            }
        }
        var var55: Int = (this.isAngry ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out7.b);
        var pos6: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos6 + 1;
        b6[pos6] = var55;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("isAngry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Golem.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var get2: Int = __ctx.input.get(__ctx.inPos++);
        if (get2 == 0) {
            this.tcx = null;
        } else {
            var var16: Int = __ctx.input.get(__ctx.inPos++);
            if (var16 == 128) {
                var16 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.tcx = var16;
        }
        this.isAngry = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_27976(inf: __ClosureCtx_13081, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().play("atk", null, null).loop(null).stopOnLastFrame();
        var cd3: tool.Cooldown = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
        cd3._setF(1170210816, 0.5 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().hJump((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).dir * cast((switch (inf) { case __ClosureCtx_13081.Ctx(__param, _, _): __param; }).props.distance, Float) * 1.5, 0.0, 3.0, false);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().onEndJump = function() {
        
        
        var var1: en.mob.Golem = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        var lockAiAfter2: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").lockAiAfter;
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).lockAiS(lockAiAfter2);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
        cd2._unsetK(1170210816);
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
        var cdInst: tool.Cooldown.CdInst;
        
        
        

        tw2.create_(function(): Dynamic { return var1.fxPunch.alpha; }, (__anon_27979).bind(var1, _), null, 0.0, null, 100.0);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cancelVelocities();
    };
        var get4: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.fastCheck.get(1170210816);
        var var105: en.mob.Golem = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
        var var106: Float = (get4 == null ? 0.0 : get4.frames);
        var105.lockAiS(var106 / (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps + cast((switch (inf) { case __ClosureCtx_13081.Ctx(__param, _, _): __param; }).props.duration, Float));
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        var tw3: Tweenie = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw3, function(): Dynamic { return (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).fxPunch.alpha; }, function(atk: Dynamic): Void { (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).fxPunch.alpha = cast(atk, Float); }, null, 1.0, 100.0);
        var var40: tool.Team.TeamIterator;
        if ((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; })._team == null) {
            var40 = null;
        } else {
            var var125: tool.Team = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; })._team;
            var40 = var125.opponentsIterator.reset(var125);
        }
        while (var40.hasNext()) {
            var next2: Entity;
            next2 = var40.next();
            if (next2.isDodgingWithoutParry()) {
                continue;
            }
            var var131: Float;
            if (next2 == null) {
                var131 = 99999.0;
            } else {
                var var141: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).xr - (next2.cx + next2.xr);
                var var157: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).hei - (next2.cy + next2.yr - 0.020833333333333332 * next2.hei);
                var131 = var141 * var141 + var157 * var157;
            }
            if (var131 <= 9.0) {
                var punchArea2: tool.Area = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).punchArea;
                var var165: Bool;
                if (next2.life > 0 && !next2.destroyed) {
                    if (next2.useRectHitbox) {
                        if (punchArea2.isCircle) {
                            var var168: Float;
                            if (punchArea2.relativeTo == null) {
                                var168 = punchArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = punchArea2.relativeTo;
                                var168 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var52: Bool;
                            if (var168 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var199: Float;
                                if (punchArea2.relativeTo == null) {
                                    var199 = punchArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = punchArea2.relativeTo;
                                    var199 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var52 = var199 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var52 = false;
                            }
                            var var54: Bool;
                            if (var52) {
                                var var231: Float;
                                if (punchArea2.relativeTo == null) {
                                    var231 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = punchArea2.relativeTo;
                                        var231 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = punchArea2.relativeTo;
                                        var231 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var54 = var231 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var54 = false;
                            }
                            if (var54) {
                                var var290: Float;
                                if (punchArea2.relativeTo == null) {
                                    var290 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = punchArea2.relativeTo;
                                        var290 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = punchArea2.relativeTo;
                                        var290 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = var290 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var165 = false;
                            }
                        } else {
                            var var352: Float;
                            if (punchArea2.relativeTo == null) {
                                var352 = punchArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = punchArea2.relativeTo;
                                var352 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var403: Bool;
                            if (var352 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx * 0.5) {
                                var var378: Float;
                                if (punchArea2.relativeTo == null) {
                                    var378 = punchArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = punchArea2.relativeTo;
                                    var378 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var403 = var378 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx * 0.5;
                            } else {
                                var403 = false;
                            }
                            var var458: Bool;
                            if (var403) {
                                var var405: Float;
                                if (punchArea2.relativeTo == null) {
                                    var405 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = punchArea2.relativeTo;
                                        var405 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = punchArea2.relativeTo;
                                        var405 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var458 = var405 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.heiPx * 0.5;
                            } else {
                                var458 = false;
                            }
                            if (var458) {
                                var var460: Float;
                                if (punchArea2.relativeTo == null) {
                                    var460 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = punchArea2.relativeTo;
                                        var460 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = punchArea2.relativeTo;
                                        var460 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = var460 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.heiPx * 0.5;
                            } else {
                                var165 = false;
                            }
                        }
                    } else {
                        if (punchArea2.isCircle) {
                            var var518: Float;
                            if (punchArea2.relativeTo == null) {
                                var518 = punchArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = punchArea2.relativeTo;
                                var518 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var534: Float;
                            if (punchArea2.relativeTo == null) {
                                var534 = punchArea2.y;
                            } else {
                                if (punchArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = punchArea2.relativeTo;
                                    var534 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = punchArea2.relativeTo;
                                    var534 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea2.y;
                                }
                            }
                            var var576: Float;
                            var576 = (next2.cx + next2.xr) * 24.0;
                            var var586: Float;
                            var586 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5;
                            var165 = (var518 - var576) * (var518 - var576) + (var534 - var586) * (var534 - var586) <= (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius) * (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius);
                        } else {
                            var var614: Float;
                            if (punchArea2.relativeTo == null) {
                                var614 = punchArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = punchArea2.relativeTo;
                                var614 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            var var672: Bool;
                            if ((next2.cx + next2.xr) * 24.0 >= var614 - punchArea2.widPx * 0.5 - next2.radius * 0.75) {
                                var var644: Float;
                                if (punchArea2.relativeTo == null) {
                                    var644 = punchArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = punchArea2.relativeTo;
                                    var644 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var672 = (next2.cx + next2.xr) * 24.0 < var644 + punchArea2.widPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var672 = false;
                            }
                            var var730: Bool;
                            if (var672) {
                                var var675: Float;
                                if (punchArea2.relativeTo == null) {
                                    var675 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = punchArea2.relativeTo;
                                        var675 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = punchArea2.relativeTo;
                                        var675 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var730 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 >= var675 - punchArea2.heiPx * 0.5 - next2.radius * 0.75;
                            } else {
                                var730 = false;
                            }
                            if (var730) {
                                var var733: Float;
                                if (punchArea2.relativeTo == null) {
                                    var733 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = punchArea2.relativeTo;
                                        var733 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = punchArea2.relativeTo;
                                        var733 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 < var733 + punchArea2.heiPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var165 = false;
                            }
                        }
                    }
                } else {
                    var165 = false;
                }
                if (var165) {
                    next2.cancelVelocities();
                    var power2: Dynamic;
                    power2 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").power;
                    var createFromMob2: tool.atk.AttackData;
                    createFromMob2 = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }), power2, null);
                    tool.atk.AttackUtils.hit(createFromMob2, next2);
                    if (!Std.is(next2, en.PerfectDodgeCollision)) {
                        if (next2.affects[3].length <= 0) {
                            var cd4: tool.Cooldown;
                            cd4 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
                            cd4._setF(591396864, 0.5 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps, false);
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().cancelJump();
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cancelVelocities();
                            var var841: Float;
                            var841 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).dir * 2;
                            var var843: Float;
                            var843 = (createFromMob2.isSuccess() ? 1.0 : 0.3);
                            next2.bump(var841 * var843, -0.1, null);
                            var var847: en.mob.Golem;
                            var847 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
                            var lockAiAfter3: Float;
                            lockAiAfter3 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").lockAiAfter;
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).lockAiS(lockAiAfter3);
                            var cd5: tool.Cooldown;
                            cd5 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
                            cd5._unsetK(1170210816);
                            var tw4: Tweenie;
                            tw4 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
                            

                            
                            

                            

                            tw4.create_(function(): Dynamic { return var847.fxPunch.alpha; }, function(var1: Dynamic): Void { var847.fxPunch.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                        }
                    }
                }
            }
        }
    }

    public static function __anon_27979(arg0: en.mob.Golem, var1: Dynamic): Void {
        arg0.fxPunch.alpha = cast(var1, Float);
    }
}
