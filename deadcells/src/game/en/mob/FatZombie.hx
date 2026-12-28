// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_12972;
import tool.Cooldown.__ClosureCtx_12976;
import tool.Cooldown.__ClosureCtx_12979;
class FatZombie extends en.Mob {
    public static var __eclids: Array<Int> = [45202, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.FatZombie);

    public var atkFrames: Array<Int>;
    public var jumping: Bool;
    public var jumpX: Float;
    public var jumpY: Float;
    public var tweens: Array<Tween>;
    public var roll: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FatZombie", dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 18.0;
        super.setAffectResist(15, 0.25);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FatZombie {
        var e: en.mob.FatZombie = new en.mob.FatZombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FatZombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FatZombie0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var100_src = ["idle", "walk"];
        var var29: Array<String> = ["atkA"];
        for (var100 in var100_src) {
            for (var103 in var29) {
                anim.registerTransition(var100, var103, "idleLoadAtkA", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var134_src = ["atkB", "loadAtkB", "atkAStomp"];
        var var130: Array<String> = ["idle", "walk"];
        for (var134 in var134_src) {
            for (var140 in var130) {
                anim2.registerTransition(var134, var140, "atkBIdle", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var var168_src = ["stun", "atkAStomp"];
        var var164: Array<String> = ["loadAtkB"];
        for (var168 in var168_src) {
            for (var174 in var164) {
                anim3.registerTransition(var168, var174, "stunLoadAtkB", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.tweens = new Array();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("rollUp");
        this.roll = super.createOldMobSkill(inf);
        this.roll.addSurroundingCircle(inf.radius, 12.0);
        this.roll.dynOnChargeStart = function(): Array<Int> {
            var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            this.roll.playChargeSfx(null, null);
            return this.atkFrames = [4, 8, 12];
        };
        this.roll.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            this.roll.playReleaseSfx(null, null);
            return;
        };
        this.roll.dynOnChargeComplete = () -> {
            this._level.fx.playEnmAnim("fxFatZombieAtkB/fxFatZombieAtkB", (this.cx + this.xr) * 24.0 + this.dir * 1.0 * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.roll.getCastSpeed(), null);
            var offX: Float = -inf.radius + 1.0;
            while (inf.radius >= offX) {
                this._level.fx.landDirt(((this.cx + this.xr) * 24.0) + (this.dir * offX) * 24.0, (this.cy + this.yr) * 24.0, true);
                offX += 1.0;
            }
            this._level.viewport.shakeS(0.0, 1.5, 0.6);
            return;
        };
        this.roll.dynOnTouchEntity = (this_) -> {
            var var80: Float;
            var var86: Int;
            var hit: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (hit.isSuccess()) {
                this_.bump((this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), -0.2, null);
            } else {
                if (hit.hitResult == HitResult.Block) {
                    var var66: Float = (this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float) * 0.5;
                    if (this_.life > 0 && !this_.destroyed) {
                        var var70: Int = (var66 > 0.0 ? 1 : -1);
                        var var78: Float = 0.5 + (this_.dx + this_.bdx + (var66 < 0.0 ? -var66 : var66)) * 5.0;
                        if (this_.get_pf() == null) {
                            var80 = 0.0;
                        } else {
                            var var84: Float = this_.cx + this_.xr;
                            if (var70 == -1) {
                                var86 = this_.get_pf().left;
                            } else {
                                var pf: Platform = this_.get_pf();
                                var86 = pf.left + pf.wid - 1 + 1;
                            }
                            var var93: Float = var84 - var86;
                            var80 = (var93 < 0.0 ? -var93 : var93);
                        }
                        if (var78 < var80) {
                            this_.bump(var66, -0.2, true);
                        }
                    }
                }
            }
            return;
        };
        this.roll.dynOnInterrupt = function(r: Float) {
            if (this.aTarget == null) {
                this.spr.get_anim().play("atkBIdle", null, null);
            }
        };
        var destX: Float = 0.0;
        var destY: Float = 0.0;
        var peakY: Float = 0.0;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(cast(inf1.props.distance, Float), 3.0, null, null, null);
        atk.canUse = () -> !this.moveBlocked();
        atk.dynOnChargeStart = () -> {
            var loop2: AnimManager = this.spr.get_anim().play("loadAtkA", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            return;
        };
        atk.dynOnAnnounce = () -> {
            var destCX: Int;
            var destCY: Int;
            var var21: LevelMap;
            var aTarget2: Entity = this.aTarget;
            destX = (aTarget2.cx + aTarget2.xr) * 24.0;
            var aTarget3: Entity = this.aTarget;
            destY = (aTarget3.cy + aTarget3.yr) * 24.0;
            var aTarget4: Entity = this.aTarget;
            peakY = (aTarget4.cy + aTarget4.yr) * 24.0 - (cast(inf1.props.height, Float) + 0.5) * 24.0;
            this.jumpX = (this.cx + this.xr) * 24.0;
            this.jumpY = (this.cy + this.yr) * 24.0;
            var var91: Float = destX / 24.0;
            if (var91 >= 0.0) {
                destCX = Std.int(var91);
            } else {
                var var94: Int = Std.int(var91);
                destCX = (var91 == var94 ? var94 : var94 - 1);
            }
            var var104: Float = destY / 24.0;
            if (var104 >= 0.0) {
                destCY = Std.int(var104);
            } else {
                var var106: Int = Std.int(var104);
                destCY = (var104 == var106 ? var106 : var106 - 1);
            }
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var groundY: Int = var21.getGroundY(destCX, destCY);
            if (var21.platformGrid[destCX + groundY * var21.wid] == null) {
                atk.interrupt();
            }
            return;
        };
        atk.dynOnChargeComplete = function(): (Void -> Void) {
            var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            play2.stopOnLastFrame();
            this.setDepth(Const.DP_FOREGROUND);
            var duration: Null<Float> = inf1.props.duration;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1226833920, cast(duration, Float) * this.cd.baseFps, false);
            this.jumping = true;
            this.lockAiS(cast(duration, Float));
            this.disableRepellingForS(cast(duration, Float), true);
            this.setAffectS(5, cast(duration, Float));
            this.setAffectS(4, cast(duration, Float));
            var tweens2: Array<Tween> = this.tweens;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.jumpX; }, function(rtValue: Dynamic): Void { this.jumpX = cast(rtValue, Float); }, null, destX, TType.TLinear, cast(duration, Float) * 1000.0);
            tweens2.push(_tween);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.jumpY; }, function(rtValue: Dynamic): Void { this.jumpY = cast(rtValue, Float); }, null, peakY, TType.TBurnIn, cast(duration, Float) / 2.0 * 1000.0);
            var jumpYtw: Tween = _tween;
            this.tweens.push(_tween);
            return _tween.onEnd = function(): (Void -> Void) {
                var play2: AnimManager = this.spr.get_anim().play("flip", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 1.5;
                }
                play2.stopOnLastFrame();
                var var61: Float = destX / 24.0;
                var landCX: Int;
                if (var61 >= 0.0) {
                    landCX = Std.int(var61);
                } else {
                    var var63: Int = Std.int(var61);
                    landCX = (var61 == var63 ? var63 : var63 - 1);
                }
                var var73: Float = destY / 24.0;
                var var75: Int;
                if (var73 >= 0.0) {
                    var75 = Std.int(var73);
                } else {
                    var var76: Int = Std.int(var73);
                    var75 = (var73 == var76 ? var76 : var76 - 1);
                }
                var landCY: Int = var75;
                var var28: LevelMap = (this._level == null ? null : this._level.map);
                var groundY: Int = var28.getGroundY(landCX, landCY - 1);
                var pfBeneath: Platform = var28.platformGrid[landCX + groundY * var28.wid];
                if (pfBeneath != null) {
                    landCY = pfBeneath.walkY;
                }
                this._level.fx.attackAnnounceFree(landCX * 24, (landCY + 1) * 24, null);
                atk.playReleaseSfx(null, null);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.jumpY; }, function(rtValue: Dynamic): Void { this.jumpY = cast(rtValue, Float); }, null, landCY * 24, TType.TBurnOut, cast(duration, Float) / 2.0 * 1000.0);
                var landtw: Tween = _tween;
                this.tweens.push(_tween);
                return _tween.onEnd = function(): Void {
                    var var1: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var groundY: Int = var1.getGroundY(cx2, this.cy);
                    var pfBeneath: Platform = var1.platformGrid[cx2 + groundY * var1.wid];
                    if (pfBeneath != null) {
                        landCY = pfBeneath.walkY;
                    } else {
                        var var7: LevelMap = (this._level == null ? null : this._level.map);
                        var cx4: Int = this.cx;
                        if ((cx4 >= 0 && cx4 < var7.wid && landCY >= 0 && landCY < var7.hei ? var7.collisions[cx4 + landCY * var7.wid] & 1 != 0 : true)) {
                            for (ty in this.cy...landCY) {
                                var var18: LevelMap = (this._level == null ? null : this._level.map);
                                var cx3: Int;
                                cx3 = this.cx;
                                if (!(cx3 >= 0 && cx3 < var18.wid && ty >= 0 && ty < var18.hei ? var18.collisions[cx3 + ty * var18.wid] & 1 != 0 : true)) {
                                    landCY = ty;
                                }
                            }
                        }
                    }
                    this.setAffectS(63, 0.2);
                    this.setPosCase(this.cx, landCY, null, null);
                    this.jumping = false;
                    this._level.fx.verticalDash(this, -1, 2654423, 20);
                    this._level.fx.playEnmAnim("fxFatZombieAtkA/fxFatZombieAtkA", (this.cx + this.xr) * 24.0 + this.dir * 1.0 * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                    var offX: Float = -inf1.radius + 1.0;
                    while (inf1.radius >= offX) {
                        this._level.fx.landDirt((((this.cx + this.xr) * 24.0) + this.dir * offX * 24.0), (this.cy + this.yr) * 24.0, true);
                        offX += 1.0;
                    }
                    this._level.viewport.shakeS(0.0, 2.5, 0.8);
                    atk.playHitSfx(null, null);
                    var e: tool.Team.TeamIterator;
                    if (this._team == null) {
                        e = null;
                    } else {
                        var var275: tool.Team = this._team;
                        e = var275.opponentsIterator.reset(var275);
                    }
                    while (e.hasNext()) {
                        var e1: Entity = e.next();
                        var var279: Float;
                        if (e1 == null) {
                            var279 = 99999.0;
                        } else {
                            var rtX = ((this.cx + this.xr) * 24.0);
                            var rtY = (((this.cy + this.yr) * 24.0) - this.hei * 0.5);
                            var rtEX = ((e1.cx + e1.xr) * 24.0);
                            var rtEY = ((e1.cy + e1.yr) * 24.0) - (e1.hei * 0.5);
                            var279 = Math.sqrt((rtX - rtEX) * (rtX - rtEX) + (rtY - rtEY) * (rtY - rtEY));
                        }
                        var var365: Bool;
                        if (inf1.radius * 24.0 >= var279) {
                            var rtOneWay:Bool = false;
                            var rtSpot:Null<Int> = null;
                            var var49: Entity = this;
                            var var59: Bool;
                            if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                var var329: LevelMap = (this._level == null ? null : this._level.map);
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                if (e1Cx3 >= 0 && e1Cx3 < var329.wid && e1Cy3 >= 0 && e1Cy3 < var329.hei) {
                                    var59 = var329.collisions[e1Cx3 + e1Cy3 * var329.wid] & 1 != 0;
                                } else {
                                    var59 = true;
                                }
                            } else { var59 = false; }
                            if (var59) {
                                var365 = this.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) || this.sightCheckCase((e1.cx + 1), e1.cy, (null : Null<Int>));
                            } else {
                                var var376 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                var var392 = Std.int((((this.cy + this.yr) * 24.0) - this.hei * 0.5) / 24.0);
                                var var401 = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                var var414 = Std.int((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) / 24.0);
                                if (rtSpot != null) {
                                    var var415: Int;
                                    var415 = var376;
                                    var var416: Int;
                                    var416 = var392;
                                    var var417: Int;
                                    var417 = var401;
                                    var var62: Int;
                                    var62 = var414;
                                    var var419: LevelMap = (var49._level == null ? null : var49._level.map);
                                    var var452: LevelMap;
                                    var var67: Bool;
                                    if (!(var376 >= 0 && var376 < var419.wid && var392 >= 0 && var392 < var419.hei) || (var376 >= 0 && var376 < var419.wid && var392 >= 0 && var392 < var419.hei ? var419.collisions[var376 + var392 * var419.wid] & 1 != 0 : true) && var419.collisions[var376 + var392 * var419.wid] & 4 == 0) {
                                        if (rtOneWay) {
                                            if (var49._level == null) {
                                                var452 = null;
                                            } else {
                                                var452 = var49._level.map;
                                            }
                                            if (var376 >= 0 && var376 < var452.wid && var392 >= 0 && var392 < var452.hei) {
                                                if (var452.collisions[var376 + var392 * var452.wid] & 8 != 0) {
                                                    if (var452.hasColl(var376, var392 + 1)) {
                                                        var rtIndex = var392 - 1;
                                                        var67 = var376 >= 0 && var376 < var452.wid && rtIndex >= 0 && rtIndex < var452.hei && var452.collisions[var376 + (rtIndex) * var452.wid] & 512 != 0;
                                                    } else {
                                                        var67 = true;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    var var69: Bool;
                                    if (!var67) {
                                        var var506: LevelMap = (var49._level == null ? null : var49._level.map);
                                        var var508: Int;
                                        var508 = cast(rtSpot, Int);
                                        var wid7: Int;
                                        var var511: Int;
                                        var511 = var376 + var392 * var506.wid;
                                        if (var511 >= var506.fastSpots.length) {
                                            var69 = false;
                                        } else {
                                            var fastSpots2: Array<Dynamic>;
                                            var var70: SpotFlags;
                                            var70 = var506.fastSpots[var511];
                                            if (var70 != null && (var508 > 31 ? var70.high : var70.low) & 1 << var508 != 0) { var69 = true; } else { var69 = false; }
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                    var var635: Bool;
                                    if (var69) {
                                        var var525: LevelMap = (var49._level == null ? null : var49._level.map);
                                        var var24: LevelMap;
                                        var var71: Bool;
                                        if (!(var401 >= 0 && var401 < var525.wid && var414 >= 0 && var414 < var525.hei) || (var401 >= 0 && var401 < var525.wid && var414 >= 0 && var414 < var525.hei ? var525.collisions[var401 + var414 * var525.wid] & 1 != 0 : true) && var525.collisions[var401 + var414 * var525.wid] & 4 == 0) {
                                            if (rtOneWay) {
                                                if (var49._level == null) {
                                                    var24 = null;
                                                } else {
                                                    var24 = var49._level.map;
                                                }
                                                if (var401 >= 0 && var401 < var24.wid && var414 >= 0 && var414 < var24.hei) {
                                                    if (var24.collisions[var401 + var414 * var24.wid] & 8 != 0) {
                                                        if (var24.hasColl(var401, var414 + 1)) {
                                                            var rtIndex = var414 - 1;
                                                            var71 = var401 >= 0 && var401 < var24.wid && rtIndex >= 0 && rtIndex < var24.hei && var24.collisions[var401 + (rtIndex) * var24.wid] & 512 != 0;
                                                        } else {
                                                            var71 = true;
                                                        }
                                                    } else {
                                                        var71 = false;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = true;
                                        }
                                        var var72: Bool;
                                        if (!var71) {
                                            var var616: LevelMap = (var49._level == null ? null : var49._level.map);
                                            var var618: Int;
                                            var618 = cast(rtSpot, Int);
                                            var wid10: Int;
                                            var var621: Int;
                                            var621 = var401 + var414 * var616.wid;
                                            if (var621 >= var616.fastSpots.length) {
                                                var72 = false;
                                            } else {
                                                var fastSpots3: Array<Dynamic>;
                                                var var626: SpotFlags;
                                                var626 = var616.fastSpots[var621];
                                                if (var626 != null && (var618 > 31 ? var626.high : var626.low) & 1 << var618 != 0) { var72 = true; } else { var72 = false; }
                                            }
                                        } else {
                                            var72 = true;
                                        }
                                        var635 = !var72;
                                    } else {
                                        var635 = true;
                                    }
                                    if (var635) {
                                        var365 = false;
                                    } else {
                                        var var638: Int;
                                        var638 = var414 - var392;
                                        var var639: Int;
                                        var639 = var401 - var376;
                                        var var641: Int;
                                        var641 = (var638 < 0 ? -var638 : var638);
                                        var var643: Int;
                                        var643 = (var639 < 0 ? -var639 : var639);
                                        var var644: Bool;
                                        var644 = var641 > var643;
                                        if (var644) {
                                            var415 = var392;
                                            var416 = var376;
                                            var417 = var414;
                                            var62 = var401;
                                        }
                                        if (var417 < var415) {
                                            var var645: Int;
                                            var645 = var415;
                                            var415 = var417;
                                            var417 = var645;
                                            var var646: Int;
                                            var646 = var416;
                                            var416 = var62;
                                            var62 = var646;
                                        }
                                        var var647: Int;
                                        var647 = var417 - var415;
                                        var var648: Int;
                                        var648 = var62 - var416;
                                        var var650: Int;
                                        var var650T: Int = (var648 < 0 ? -var648 : var648);
                                        var650 = Math.floor(var650T);
                                        var var654: Int;
                                        var654 = Math.floor(var647 / 2.0);
                                        var var76: Int;
                                        var76 = var416;
                                        var var77: Int;
                                        var77 = (var416 < var62 ? 1 : -1);
                                        var var655: Bool;
                                        var655 = true;
                                        if (var644) {
                                            var var79: Int;
                                            for (var656 in var415...(var417 + 1)) {
                                                var var658: LevelMap = (var49._level == null ? null : var49._level.map);
                                                var var691: LevelMap;
                                                var var85: Bool;
                                                if (!(var76 >= 0 && var76 < var658.wid && var656 >= 0 && var656 < var658.hei) || (var76 >= 0 && var76 < var658.wid && var656 >= 0 && var656 < var658.hei ? var658.collisions[var76 + var656 * var658.wid] & 1 != 0 : true) && var658.collisions[var76 + var656 * var658.wid] & 4 == 0) {
                                                    if (rtOneWay) {
                                                        if (var49._level == null) {
                                                            var691 = null;
                                                        } else {
                                                            var691 = var49._level.map;
                                                        }
                                                        if (var76 >= 0 && var76 < var691.wid && var656 >= 0 && var656 < var691.hei) {
                                                            if (var691.collisions[var76 + var656 * var691.wid] & 8 != 0) {
                                                                if (var691.hasColl(var76, var656 + 1)) {
                                                                    var rtIndex = var656 - 1;
                                                                    var85 = var76 >= 0 && var76 < var691.wid && rtIndex >= 0 && rtIndex < var691.hei && var691.collisions[var76 + (rtIndex) * var691.wid] & 512 != 0;
                                                                } else {
                                                                    var85 = true;
                                                                }
                                                            } else {
                                                                var85 = false;
                                                            }
                                                        } else {
                                                            var85 = false;
                                                        }
                                                    } else {
                                                        var85 = false;
                                                    }
                                                } else {
                                                    var85 = true;
                                                }
                                                var var87: Bool;
                                                if (!var85) {
                                                    var var745: LevelMap = (var49._level == null ? null : var49._level.map);
                                                    var var747: Int;
                                                    var747 = cast(rtSpot, Int);
                                                    var wid12: Int;
                                                    var var750: Int;
                                                    var750 = var76 + var656 * var745.wid;
                                                    if (var750 >= var745.fastSpots.length) {
                                                        var87 = false;
                                                    } else {
                                                        var fastSpots4: Array<Dynamic>;
                                                        var var755: SpotFlags;
                                                        var755 = var745.fastSpots[var750];
                                                        if (var755 != null && (var747 > 31 ? var755.high : var755.low) & 1 << var747 != 0) { var87 = true; } else { var87 = false; }
                                                    }
                                                } else {
                                                    var87 = true;
                                                }
                                                if (!var87) {
                                                    var655 = false;
                                                    break;
                                                }
                                                var var765: Int;
                                                var765 = var654 - var650;
                                                var654 = var765;
                                                if (var765 < 0) {
                                                    var76 += var77;
                                                    var654 += var647;
                                                }
                                            }
                                        } else {
                                            var var771: Int;
                                            for (var772 in var415...(var417 + 1)) {
                                                var var774: LevelMap = (var49._level == null ? null : var49._level.map);
                                                var var810: LevelMap;
                                                var var865: Bool;
                                                if (!(var772 >= 0 && var772 < var774.wid && var76 >= 0 && var76 < var774.hei) || (var772 >= 0 && var772 < var774.wid && var76 >= 0 && var76 < var774.hei ? var774.collisions[var772 + var76 * var774.wid] & 1 != 0 : true) && var774.collisions[var772 + var76 * var774.wid] & 4 == 0) {
                                                    if (rtOneWay) {
                                                        if (var49._level == null) {
                                                            var810 = null;
                                                        } else {
                                                            var810 = var49._level.map;
                                                        }
                                                        if (var772 >= 0 && var772 < var810.wid && var76 >= 0 && var76 < var810.hei) {
                                                            if (var810.collisions[var772 + var76 * var810.wid] & 8 != 0) {
                                                                if (var810.hasColl(var772, var76 + 1)) {
                                                                    var rtIndex = var76 - 1;
                                                                    var865 = var772 >= 0 && var772 < var810.wid && rtIndex >= 0 && rtIndex < var810.hei && var810.collisions[var772 + (rtIndex) * var810.wid] & 512 != 0;
                                                                } else {
                                                                    var865 = true;
                                                                }
                                                            } else {
                                                                var865 = false;
                                                            }
                                                        } else {
                                                            var865 = false;
                                                        }
                                                    } else {
                                                        var865 = false;
                                                    }
                                                } else {
                                                    var865 = true;
                                                }
                                                var var875: Bool;
                                                if (!var865) {
                                                    var var867: LevelMap = (var49._level == null ? null : var49._level.map);
                                                    var var869: Int;
                                                    var869 = cast(rtSpot, Int);
                                                    var wid15: Int;
                                                    var var872: Int;
                                                    var872 = var772 + var76 * var867.wid;
                                                    if (var872 >= var867.fastSpots.length) {
                                                        var875 = false;
                                                    } else {
                                                        var fastSpots5: Array<Dynamic>;
                                                        var var878: SpotFlags;
                                                        var878 = var867.fastSpots[var872];
                                                        if (var878 != null && (var869 > 31 ? var878.high : var878.low) & 1 << var869 != 0) { var875 = true; } else { var875 = false; }
                                                    }
                                                } else {
                                                    var875 = true;
                                                }
                                                if (!var875) {
                                                    var655 = false;
                                                    break;
                                                }
                                                var var888: Int;
                                                var888 = var654 - var650;
                                                var654 = var888;
                                                if (var888 < 0) {
                                                    var76 += var77;
                                                    var654 += var647;
                                                }
                                            }
                                        }
                                        var365 = var655;
                                    }
                                } else {
                                    var var892: Int;
                                    var892 = var376;
                                    var var893: Int;
                                    var893 = var392;
                                    var var894: Int;
                                    var894 = var401;
                                    var var895: Int;
                                    var895 = var414;
                                    var var88: ((Int, Int) -> Bool) = (rtOneWay ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                    if (!(var88(var376, var392) && var88(var401, var414))) {
                                        var365 = false;
                                    } else {
                                        var var901: Int;
                                        var901 = var414 - var392;
                                        var var902: Int;
                                        var902 = var401 - var376;
                                        var var904: Int;
                                        var904 = (var901 < 0 ? -var901 : var901);
                                        var var906: Int;
                                        var906 = (var902 < 0 ? -var902 : var902);
                                        var var907: Bool;
                                        var907 = var904 > var906;
                                        if (var907) {
                                            var892 = var392;
                                            var893 = var376;
                                            var894 = var414;
                                            var895 = var401;
                                        }
                                        if (var894 < var892) {
                                            var var908: Int;
                                            var908 = var892;
                                            var892 = var894;
                                            var894 = var908;
                                            var var909: Int;
                                            var909 = var893;
                                            var893 = var895;
                                            var895 = var909;
                                        }
                                        var var910: Int;
                                        var910 = var894 - var892;
                                        var var911: Int;
                                        var911 = var895 - var893;
                                        var var915: Int;
                                        var var915T: Int = (var911 < 0 ? -var911 : var911);
                                        var915 = Math.floor(var915T);
                                        var var919: Int;
                                        var919 = Math.floor(var910 / 2.0);
                                        var var920: Int;
                                        var920 = var893;
                                        var var921: Int;
                                        var921 = (var893 < var895 ? 1 : -1);
                                        var var922: Bool;
                                        var922 = true;
                                        if (var907) {
                                            var var925: Int;
                                            for (var926 in var892...(var894 + 1)) {
                                                if (!var88(var920, var926)) {
                                                    var922 = false;
                                                    break;
                                                }
                                                var var929: Int;
                                                var929 = var919 - var915;
                                                var919 = var929;
                                                if (var929 < 0) {
                                                    var920 += var921;
                                                    var919 += var910;
                                                }
                                            }
                                        } else {
                                            var var935: Int;
                                            for (var936 in var892...(var894 + 1)) {
                                                if (!var88(var936, var920)) {
                                                    var922 = false;
                                                    break;
                                                }
                                                var var939: Int;
                                                var939 = var919 - var915;
                                                var919 = var939;
                                                if (var939 < 0) {
                                                    var920 += var921;
                                                    var919 += var910;
                                                }
                                            }
                                        }
                                        var365 = var922;
                                    }
                                }
                            }
                        } else {
                            var365 = false;
                        }
                        if (var365) {
                            var var944: en.mob.FatZombie = this;
                            var var945: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf1;
                            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var944, var945.power, null);
                            a.addTag(7);
                            tool.atk.AttackUtils.hit(a, e1);
                            if (a.isSuccess()) {
                                e1.bump(cast(inf1.props.bump, Float) * (e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)), -0.2, null);
                            }
                        }
                    }
                    this.setDepth(Const.DP_ROOM_MAIN);
                    var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
                    }
                    play2.onEnd(() -> this.spr.get_anim().stopWithStateAnims());
                    this.queueAttack(this.roll, false, null);
                    this.tweens.resize(0);
                };
            };
        };
    }

    public override function fixedUpdate(): Void {
        if (this.spr.groupName == "walk" && this.spr.frame == 0 || this.spr.frame >= 18 && this.spr.frame <= 22 || this.spr.frame >= 37 && this.spr.frame <= 40) {
            this.dx = 0.0;
        }
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            this.cx = Std.int(this.jumpX / 24.0);
            this.cy = Std.int(this.jumpY / 24.0);
            this.xr = (this.jumpX - this.cx * 24) / 24.0;
            this.yr = (this.jumpY - this.cy * 24) / 24.0;
        }
        if (this.spr.groupName == "atkB" && this.atkFrames != null && this.atkFrames.remove(this.spr.frame)) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var64: tool.Team;
                var64 = this._team;
                e = var64.opponentsIterator.reset(var64);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (this.roll.getTouchingAreaFor(e1) != null) {
                    this.roll.dynOnTouchEntity(e1);
                }
            }
        }
    }

    public override function onReload(): Void {
        super.onReload();
        if (this.jumping) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            var cx2: Int = this.cx;
            var var11: LevelMap = (this._level == null ? null : this._level.map);
            super.setPosCase(cx2, var11.getGroundY(this.cx, this.cy), null, null);
            super.removeAllAffects(63);
            this.jumping = false;
        }
    }

    public override function beforeTryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Void {
        super.beforeTryToPreventDeath(a, prevLife);
        var h: en.Hero = this._level.game.hero;
        if (a.hasTag(26) && !this._level.game.user.itemMeta.hasRevealedItem("Guacamelee") && !this._level.game.hero.hasBlueprint("Guacamelee")) {
            this._level.game.user.itemMeta.unlockItem("Guacamelee");
            this._level.game.log.blueprint("Guacamelee", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            Boot.ME.slowMo(1.0, 0.4, true, null);
            this._level.fx.dust((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 48.0, 60, 16767770);
            var var27: Null<Float> = 0.2;
            var var28: Null<Float> = cast 1;
            if (var28 == null) {
                var28 = 0.1;
            }
            if (var27 == null) {
                var27 = 0.35;
            }
            this._level.fx.customMask(16767770, cast(var27, Float), 0.04, cast(var28, Float), cast(var28, Float) * 1.5, null);
        }
    }

    public override function destroy(): Void {
        for (tw in this.tweens) {
            tw.endWithoutCallbacks();
        }
        this.tweens.resize(0);
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FatZombie.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.FatZombie.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var atkFrames2: Array<Int> = this.atkFrames;
        if (atkFrames2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var18: Int = atkFrames2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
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
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            for (var51 in atkFrames2) {
                if (var51 >= 0 && var51 < 128) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = var51;
                } else {
                    var out7: haxe.io.BytesBuffer;
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    var b6: hl.Bytes;
                    b6 = (@:privateAccess out7.b);
                    var pos6: Int;
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = 128;
                    var out8: haxe.io.BytesBuffer;
                    out8 = __ctx.out;
                    if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                        (@:privateAccess out8.__expand(0));
                    }
                    (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var51);
                    @:privateAccess out8.pos += 4;
                }
            }
        }
        var var84: Int = (this.jumping ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var84;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("atkFrames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("jumping");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.FatZombie.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var17: Int = __ctx.input.get(__ctx.inPos++);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: Array<Int>;
        if (var17 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Int>);
            var var30: Int = var17 - 1;
            for (var10 in 0...var30) {
                var e0: Int;
                e0 = __ctx.input.get(__ctx.inPos++);
                if (e0 == 128) {
                    e0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var8[var10] = e0;
            }
        }
        this.atkFrames = var8;
        this.jumping = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_27915(arg0: __ClosureCtx_12972): (Void -> Void) {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, _, __param, _): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, _, __param, _): __param; }).chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).setDepth(Const.DP_FOREGROUND);
        var duration: Null<Float> = (switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, _, __param, _): __param; }).props.duration;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).cd;
        cd2._setF(1226833920, cast(duration, Float) * (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).cd.baseFps, false);
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).jumping = true;
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).lockAiS(cast(duration, Float));
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).disableRepellingForS(cast(duration, Float), true);
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).setAffectS(5, cast(duration, Float));
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).setAffectS(4, cast(duration, Float));
        var tweens2: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).tweens;
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).jumpX; }, function(destX: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).jumpX = cast(destX, Float); }, null, (switch (arg0) { case __ClosureCtx_12972.Ctx(_, __param, _, _, _, _): __param; })[0], TType.TLinear, cast(duration, Float) * 1000.0);
        tweens2.push(_tween);
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).tw;
        _tween = tw3.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).jumpY; }, function(destX: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).jumpY = cast(destX, Float); }, null, (switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, __param, _, _): __param; })[0], TType.TBurnIn, cast(duration, Float) / 2.0 * 1000.0);
        var jumpYtw: Tween = _tween;
        (switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }).tweens.push(_tween);
        var var43: (Void -> (Void -> Void)) = () -> __anon_27920(__ClosureCtx_12976.Ctx((switch (arg0) { case __ClosureCtx_12972.Ctx(__param, _, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12972.Ctx(_, __param, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, __param, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_12972.Ctx(_, _, _, _, _, __param): __param; }), duration));
        var var46: (Void -> Void);
        var46 = var43;
        _tween.onEnd = var46;
        return var46;
    }

    public static function __anon_27920(arg0: __ClosureCtx_12976): (Void -> Void) {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }).spr.get_anim().play("flip", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
        play2.stopOnLastFrame();
        var var61: Float = (switch (arg0) { case __ClosureCtx_12976.Ctx(_, __param, _, _, _, _): __param; })[0] / 24.0;
        var landCX: Int;
        if (var61 >= 0.0) {
            landCX = Std.int(var61);
        } else {
            var var63: Int = Std.int(var61);
            landCX = (var61 == var63 ? var63 : var63 - 1);
        }
        var var73: Float = (switch (arg0) { case __ClosureCtx_12976.Ctx(_, _, __param, _, _, _): __param; })[0] / 24.0;
        var var75: Int;
        if (var73 >= 0.0) {
            var75 = Std.int(var73);
        } else {
            var var76: Int = Std.int(var73);
            var75 = (var73 == var76 ? var76 : var76 - 1);
        }
        var landCY: Array<Int> = [var75];
        var var28: LevelMap = ((switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; })._level.map);
        var groundY: Int = var28.getGroundY(landCX, landCY[0] - 1);
        var pfBeneath: Platform = var28.platformGrid[landCX + groundY * var28.wid];
        if (pfBeneath != null) {
            landCY[0] = pfBeneath.walkY;
        }
        (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; })._level.fx.attackAnnounceFree(landCX * 24, (landCY[0] + 1) * 24, null);
        (switch (arg0) { case __ClosureCtx_12976.Ctx(_, _, _, _, __param, _): __param; }).playReleaseSfx(null, null);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }).tw;
        var var131: Int = landCY[0];
        var var45: TType = TType.TBurnOut;
        var var140: Float = cast((switch (arg0) { case __ClosureCtx_12976.Ctx(_, _, _, _, _, __param): __param; }), Float) / 2.0;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }).jumpY; }, function(destX: Dynamic): Void { (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }).jumpY = cast(destX, Float); }, null, var131 * 24, var45, var140 * 1000.0);
        var landtw: Tween = _tween;
        (switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }).tweens.push(_tween);
        var var47: (Void -> Void) = () -> __anon_27923(__ClosureCtx_12979.Ctx((switch (arg0) { case __ClosureCtx_12976.Ctx(__param, _, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12976.Ctx(_, _, _, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12976.Ctx(_, _, _, _, __param, _): __param; }), landCY));
        _tween.onEnd = var47;
        return var47;
    }

    public static function __anon_27923(arg0: __ClosureCtx_12979): Void {
        var var1: LevelMap = ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.map);
        var cx2: Int = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cx;
        var groundY: Int = var1.getGroundY(cx2, (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cy);
        var pfBeneath: Platform = var1.platformGrid[cx2 + groundY * var1.wid];
        if (pfBeneath != null) {
            var var15: Array<Int> = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; });
            var15[0] = pfBeneath.walkY;
        } else {
            var var7: LevelMap = ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.map);
            var cx4: Int = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cx;
            var var17: Bool;
            if (cx4 >= 0 && cx4 < var7.wid) {
                var var120: Int;
                var120 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; })[0];
                if (var120 >= 0) {
                    var17 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; })[0] >= var7.hei || var7.collisions[cx4 + (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; })[0] * var7.wid] & 1 != 0;
                } else {
                    var17 = true;
                }
            } else {
                var17 = true;
            }
            if (var17) {
                var var155: Int;
                var155 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; })[0];
                for (ty in (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cy...var155) {
                    var var18: LevelMap = ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.map);
                    var cx3: Int;
                    cx3 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cx;
                    if (cx3 >= 0 && cx3 < var18.wid && ty >= 0 && ty < var18.hei) {
                        var wid2: Int;
                        wid2 = var18.wid;
                        var17 = var18.collisions[cx3 + ty * var18.wid] & 1 != 0;
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var var177: Array<Int>;
                        var177 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; });
                        var177[0] = ty;
                    }
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).setAffectS(63, 0.2);
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cx, (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, _, __param): __param; })[0], null, null);
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).jumping = false;
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.fx.verticalDash((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }), -1, 2654423, 20);
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.fx.playEnmAnim("fxFatZombieAtkA/fxFatZombieAtkA", ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).dir * 1.0 * 24.0, ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).dir, null, null, null);
        var offX: Float = -(switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; }).radius + 1.0;
        while (true) {
            if (!((switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; }).radius >= offX)) {
                break;
            }
            var var237: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var var238: pr.Level = var237._level;
            var fx2: Fx = var237._level.fx;
            var var240: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var cx5: Int = var240.cx;
            var cx6: Float = var240.cx;
            var var243: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var xr2: Float = var243.xr;
            var var247: Float = (cx6 + var243.xr) * 24.0;
            var var248: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var dir2: Int = var248.dir;
            var var253: Float = var247 + var248.dir * offX * 24.0;
            var var254: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var cy2: Int = var254.cy;
            var cy3: Float = var254.cy;
            var var257: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
            var yr3: Float = var257.yr;
            fx2.landDirt(var253, (cy3 + var257.yr) * 24.0, true);
            offX += 1.0;
        }
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.viewport.shakeS(0.0, 2.5, 0.8);
        (switch (arg0) { case __ClosureCtx_12979.Ctx(_, _, __param, _): __param; }).playHitSfx(null, null);
        var e: tool.Team.TeamIterator;
        if ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._team == null) {
            e = null;
        } else {
            var var275: tool.Team = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._team;
            e = var275.opponentsIterator.reset(var275);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var279: Float;
            if (e1 == null) {
                var279 = 99999.0;
            } else {
                var var280: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var cx7: Int = var280.cx;
                var cx8: Float = var280.cx;
                var var283: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var xr3: Float = var283.xr;
                var var287: Float = (cx8 + var283.xr) * 24.0;
                var var288: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var cy4: Int = var288.cy;
                var cy5: Float = var288.cy;
                var var291: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var yr2: Float = var291.yr;
                var var294: Float = (cy5 + var291.yr) * 24.0;
                var var295: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var hei2: Float = var295.hei;
                var var298: Float = var294 - var295.hei * 0.5;
                var e1Cx: Int = e1.cx;
                var e1Cx2: Float = e1.cx;
                var e1Xr: Float = e1.xr;
                var var304: Float = (e1Cx2 + e1.xr) * 24.0;
                var e1Cy: Int = e1.cy;
                var e1Cy2: Float = e1.cy;
                var e1Yr: Float = e1.yr;
                var var309: Float = (e1Cy2 + e1.yr) * 24.0;
                var e1Hei: Float = e1.hei;
                var var311: Float = e1.hei * 0.5;
                var279 = Math.sqrt((var287 - var304) * (var287 - var304) + (var298 - (var309 - var311)) * (var298 - (var309 - var311)));
            }
            var var320: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var320 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; });
            var radius2: Float = var320.radius;
            var var365: Bool;
            if (var320.radius * 24.0 >= var279) {
                var var49: Entity = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var var59: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var59 = false;
                } else {
                    var var329: LevelMap = ((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; })._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var329.wid && e1Cy3 >= 0 && e1Cy3 < var329.hei) {
                        var wid5: Int;
                        wid5 = var329.wid;
                        var59 = var329.collisions[e1Cx3 + e1Cy3 * var329.wid] & 1 != 0;
                    } else {
                        var59 = true;
                    }
                }
                if (var59) {
                    var var350: en.mob.FatZombie;
                    var350 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var353: Int;
                    var353 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var sightCheckCase2: Bool;
                    sightCheckCase2 = var350.sightCheckCase(var353, e1.cy, false, null);
                    var var364: Bool;
                    if (!sightCheckCase2) {
                        var var356: en.mob.FatZombie;
                        var356 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var var359: Int;
                        var359 = e1.cx + 1;
                        var e1Cy5: Int;
                        e1Cy5 = e1.cy;
                        var364 = var356.sightCheckCase(var359, e1.cy, false, null);
                    } else {
                        var364 = true;
                    }
                    var365 = var364;
                } else {
                    var var366: en.mob.FatZombie;
                    var366 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var cx9: Int;
                    cx9 = var366.cx;
                    var cx10: Float;
                    cx10 = var366.cx;
                    var var369: en.mob.FatZombie;
                    var369 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var xr4: Float;
                    xr4 = var369.xr;
                    var var376: Int;
                    var376 = Std.int((cx10 + var369.xr) * 24.0 / 24.0);
                    var var377: en.mob.FatZombie;
                    var377 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var cy6: Int;
                    cy6 = var377.cy;
                    var cy7: Float;
                    cy7 = var377.cy;
                    var var380: en.mob.FatZombie;
                    var380 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var yr4: Float;
                    yr4 = var380.yr;
                    var var384: Float;
                    var384 = (cy7 + var380.yr) * 24.0;
                    var var385: en.mob.FatZombie;
                    var385 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                    var hei3: Float;
                    hei3 = var385.hei;
                    var var392: Int;
                    var392 = Std.int((var384 - var385.hei * 0.5) / 24.0);
                    var e1Cx6: Int;
                    e1Cx6 = e1.cx;
                    var e1Cx7: Float;
                    e1Cx7 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var401: Int;
                    var401 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Int;
                    e1Cy6 = e1.cy;
                    var e1Cy7: Float;
                    e1Cy7 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var407: Float;
                    var407 = (e1Cy7 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var414: Int;
                    var414 = Std.int((var407 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var415: Int;
                        var415 = var376;
                        var var416: Int;
                        var416 = var392;
                        var var417: Int;
                        var417 = var401;
                        var var62: Int;
                        var62 = var414;
                        var var419: LevelMap = (var49._level == null ? null : var49._level.map);
                        var var452: LevelMap;
                        var var67: Bool;
                        if (var376 >= 0 && var376 < var419.wid && var392 >= 0 && var392 < var419.hei) {
                            var var438: Bool;
                            if (var376 >= 0 && var376 < var419.wid && var392 >= 0 && var392 < var419.hei) {
                                var wid3: Int;
                                wid3 = var419.wid;
                                var438 = var419.collisions[var376 + var392 * var419.wid] & 1 != 0;
                            } else {
                                var438 = true;
                            }
                            if (var438) {
                                var wid6: Int;
                                wid6 = var419.wid;
                                if (var419.collisions[var376 + var392 * var419.wid] & 4 == 0) {
                                    if (false) {
                                        if (var49._level == null) {
                                            var452 = null;
                                        } else {
                                            var452 = var49._level.map;
                                        }
                                        if (var376 >= 0 && var376 < var452.wid && var392 >= 0 && var392 < var452.hei) {
                                            if (var452.collisions[var376 + var392 * var452.wid] & 8 != 0) {
                                                if (var452.hasColl(var376, var392 + 1)) {
                                                    var67 = var376 >= 0 && var376 < var452.wid && var392 - 1 >= 0 && var392 - 1 < var452.hei && var452.collisions[var376 + (var392 - 1) * var452.wid] & 512 != 0;
                                                } else {
                                                    var67 = true;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = true;
                                }
                            } else {
                                var67 = true;
                            }
                        } else {
                            if (false) {
                                if (var49._level == null) {
                                    var452 = null;
                                } else {
                                    var452 = var49._level.map;
                                }
                                if (var376 >= 0 && var376 < var452.wid && var392 >= 0 && var392 < var452.hei) {
                                    if (var452.collisions[var376 + var392 * var452.wid] & 8 != 0) {
                                        if (var452.hasColl(var376, var392 + 1)) {
                                            var67 = var376 >= 0 && var376 < var452.wid && var392 - 1 >= 0 && var392 - 1 < var452.hei && var452.collisions[var376 + (var392 - 1) * var452.wid] & 512 != 0;
                                        } else {
                                            var67 = true;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = false;
                            }
                        }
                        var var69: Bool;
                        if (!var67) {
                            var var506: LevelMap = (var49._level == null ? null : var49._level.map);
                            var var508: Int;
                            var508 = cast(null, Int);
                            var wid7: Int;
                            wid7 = var506.wid;
                            var var511: Int;
                            var511 = var376 + var392 * var506.wid;
                            if (var511 >= var506.fastSpots.length) {
                                var69 = false;
                            } else {
                                var fastSpots2: Array<Dynamic>;
                                fastSpots2 = var506.fastSpots;
                                var var70: SpotFlags;
                                var70 = var506.fastSpots[var511];
                                if (var70 != null && (var508 > 31 ? var70.high : var70.low) & 1 << var508 != 0) { var69 = true; } else { var69 = false; }
                            }
                        } else {
                            var69 = true;
                        }
                        var var635: Bool;
                        if (var69) {
                            var var525: LevelMap = (var49._level == null ? null : var49._level.map);
                            var var24: LevelMap;
                            var var71: Bool;
                            if (var401 >= 0 && var401 < var525.wid && var414 >= 0 && var414 < var525.hei) {
                                var var547: Bool;
                                if (var401 >= 0 && var401 < var525.wid && var414 >= 0 && var414 < var525.hei) {
                                    var wid8: Int;
                                    wid8 = var525.wid;
                                    var547 = var525.collisions[var401 + var414 * var525.wid] & 1 != 0;
                                } else {
                                    var547 = true;
                                }
                                if (var547) {
                                    var wid9: Int;
                                    wid9 = var525.wid;
                                    if (var525.collisions[var401 + var414 * var525.wid] & 4 == 0) {
                                        if (false) {
                                            if (var49._level == null) {
                                                var24 = null;
                                            } else {
                                                var24 = var49._level.map;
                                            }
                                            if (var401 >= 0 && var401 < var24.wid && var414 >= 0 && var414 < var24.hei) {
                                                if (var24.collisions[var401 + var414 * var24.wid] & 8 != 0) {
                                                    if (var24.hasColl(var401, var414 + 1)) {
                                                        var71 = var401 >= 0 && var401 < var24.wid && var414 - 1 >= 0 && var414 - 1 < var24.hei && var24.collisions[var401 + (var414 - 1) * var24.wid] & 512 != 0;
                                                    } else {
                                                        var71 = true;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    var71 = true;
                                }
                            } else {
                                if (false) {
                                    if (var49._level == null) {
                                        var24 = null;
                                    } else {
                                        var24 = var49._level.map;
                                    }
                                    if (var401 >= 0 && var401 < var24.wid && var414 >= 0 && var414 < var24.hei) {
                                        if (var24.collisions[var401 + var414 * var24.wid] & 8 != 0) {
                                            if (var24.hasColl(var401, var414 + 1)) {
                                                var71 = var401 >= 0 && var401 < var24.wid && var414 - 1 >= 0 && var414 - 1 < var24.hei && var24.collisions[var401 + (var414 - 1) * var24.wid] & 512 != 0;
                                            } else {
                                                var71 = true;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = false;
                                }
                            }
                            var var72: Bool;
                            if (!var71) {
                                var var616: LevelMap = (var49._level == null ? null : var49._level.map);
                                var var618: Int;
                                var618 = cast(null, Int);
                                var wid10: Int;
                                wid10 = var616.wid;
                                var var621: Int;
                                var621 = var401 + var414 * var616.wid;
                                if (var621 >= var616.fastSpots.length) {
                                    var72 = false;
                                } else {
                                    var fastSpots3: Array<Dynamic>;
                                    fastSpots3 = var616.fastSpots;
                                    var var626: SpotFlags;
                                    var626 = var616.fastSpots[var621];
                                    if (var626 != null && (var618 > 31 ? var626.high : var626.low) & 1 << var618 != 0) { var72 = true; } else { var72 = false; }
                                }
                            } else {
                                var72 = true;
                            }
                            var635 = !var72;
                        } else {
                            var635 = true;
                        }
                        if (var635) {
                            var365 = false;
                        } else {
                            var var638: Int;
                            var638 = var414 - var392;
                            var var639: Int;
                            var639 = var401 - var376;
                            var var641: Int;
                            var641 = (var638 < 0 ? -var638 : var638);
                            var var643: Int;
                            var643 = (var639 < 0 ? -var639 : var639);
                            var var644: Bool;
                            var644 = var641 > var643;
                            if (var641 > var643) {
                                var415 = var392;
                                var416 = var376;
                                var417 = var414;
                                var62 = var401;
                            }
                            if (var417 < var415) {
                                var var645: Int;
                                var645 = var415;
                                var415 = var417;
                                var417 = var645;
                                var var646: Int;
                                var646 = var416;
                                var416 = var62;
                                var62 = var646;
                            }
                            var var647: Int;
                            var647 = var417 - var415;
                            var var648: Int;
                            var648 = var62 - var416;
                            var var650: Int;
                            var var650T: Int = (var648 < 0 ? -var648 : var648);
                            var650 = Math.floor(var650T);
                            var var654: Int;
                            var654 = Math.floor(var647 / 2.0);
                            var var76: Int;
                            var76 = var416;
                            var var77: Int;
                            var77 = (var416 < var62 ? 1 : -1);
                            var var655: Bool;
                            var655 = true;
                            if (var644) {
                                var var79: Int;
                                var79 = var417 + 1;
                                for (var656 in var415...var79) {
                                    var var658: LevelMap = (var49._level == null ? null : var49._level.map);
                                    var var691: LevelMap;
                                    var var85: Bool;
                                    if (var76 >= 0 && var76 < var658.wid && var656 >= 0 && var656 < var658.hei) {
                                        var var677: Bool;
                                        if (var76 >= 0 && var76 < var658.wid && var656 >= 0 && var656 < var658.hei) {
                                            var wid4: Int;
                                            wid4 = var658.wid;
                                            var677 = var658.collisions[var76 + var656 * var658.wid] & 1 != 0;
                                        } else {
                                            var677 = true;
                                        }
                                        if (var677) {
                                            var wid11: Int;
                                            wid11 = var658.wid;
                                            if (var658.collisions[var76 + var656 * var658.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var49._level == null) {
                                                        var691 = null;
                                                    } else {
                                                        var691 = var49._level.map;
                                                    }
                                                    if (var76 >= 0 && var76 < var691.wid && var656 >= 0 && var656 < var691.hei) {
                                                        if (var691.collisions[var76 + var656 * var691.wid] & 8 != 0) {
                                                            if (var691.hasColl(var76, var656 + 1)) {
                                                                var85 = var76 >= 0 && var76 < var691.wid && var656 - 1 >= 0 && var656 - 1 < var691.hei && var691.collisions[var76 + (var656 - 1) * var691.wid] & 512 != 0;
                                                            } else {
                                                                var85 = true;
                                                            }
                                                        } else {
                                                            var85 = false;
                                                        }
                                                    } else {
                                                        var85 = false;
                                                    }
                                                } else {
                                                    var85 = false;
                                                }
                                            } else {
                                                var85 = true;
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var49._level == null) {
                                                var691 = null;
                                            } else {
                                                var691 = var49._level.map;
                                            }
                                            if (var76 >= 0 && var76 < var691.wid && var656 >= 0 && var656 < var691.hei) {
                                                if (var691.collisions[var76 + var656 * var691.wid] & 8 != 0) {
                                                    if (var691.hasColl(var76, var656 + 1)) {
                                                        var85 = var76 >= 0 && var76 < var691.wid && var656 - 1 >= 0 && var656 - 1 < var691.hei && var691.collisions[var76 + (var656 - 1) * var691.wid] & 512 != 0;
                                                    } else {
                                                        var85 = true;
                                                    }
                                                } else {
                                                    var85 = false;
                                                }
                                            } else {
                                                var85 = false;
                                            }
                                        } else {
                                            var85 = false;
                                        }
                                    }
                                    var var87: Bool;
                                    if (!var85) {
                                        var var745: LevelMap = (var49._level == null ? null : var49._level.map);
                                        var var747: Int;
                                        var747 = cast(null, Int);
                                        var wid12: Int;
                                        wid12 = var745.wid;
                                        var var750: Int;
                                        var750 = var76 + var656 * var745.wid;
                                        if (var750 >= var745.fastSpots.length) {
                                            var87 = false;
                                        } else {
                                            var fastSpots4: Array<Dynamic>;
                                            fastSpots4 = var745.fastSpots;
                                            var var755: SpotFlags;
                                            var755 = var745.fastSpots[var750];
                                            if (var755 != null && (var747 > 31 ? var755.high : var755.low) & 1 << var747 != 0) { var87 = true; } else { var87 = false; }
                                        }
                                    } else {
                                        var87 = true;
                                    }
                                    if (!var87) {
                                        var655 = false;
                                        break;
                                    }
                                    var var765: Int;
                                    var765 = var654 - var650;
                                    var654 = var765;
                                    if (var765 < 0) {
                                        var76 += var77;
                                        var654 += var647;
                                    }
                                }
                            } else {
                                var var771: Int;
                                var771 = var417 + 1;
                                for (var772 in var415...var771) {
                                    var var774: LevelMap = (var49._level == null ? null : var49._level.map);
                                    var var810: LevelMap;
                                    var var865: Bool;
                                    if (var772 >= 0 && var772 < var774.wid && var76 >= 0 && var76 < var774.hei) {
                                        var var796: Bool;
                                        if (var772 >= 0 && var772 < var774.wid && var76 >= 0 && var76 < var774.hei) {
                                            var wid13: Int;
                                            wid13 = var774.wid;
                                            var796 = var774.collisions[var772 + var76 * var774.wid] & 1 != 0;
                                        } else {
                                            var796 = true;
                                        }
                                        if (var796) {
                                            var wid14: Int;
                                            wid14 = var774.wid;
                                            if (var774.collisions[var772 + var76 * var774.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var49._level == null) {
                                                        var810 = null;
                                                    } else {
                                                        var810 = var49._level.map;
                                                    }
                                                    if (var772 >= 0 && var772 < var810.wid && var76 >= 0 && var76 < var810.hei) {
                                                        if (var810.collisions[var772 + var76 * var810.wid] & 8 != 0) {
                                                            if (var810.hasColl(var772, var76 + 1)) {
                                                                var865 = var772 >= 0 && var772 < var810.wid && var76 - 1 >= 0 && var76 - 1 < var810.hei && var810.collisions[var772 + (var76 - 1) * var810.wid] & 512 != 0;
                                                            } else {
                                                                var865 = true;
                                                            }
                                                        } else {
                                                            var865 = false;
                                                        }
                                                    } else {
                                                        var865 = false;
                                                    }
                                                } else {
                                                    var865 = false;
                                                }
                                            } else {
                                                var865 = true;
                                            }
                                        } else {
                                            var865 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var49._level == null) {
                                                var810 = null;
                                            } else {
                                                var810 = var49._level.map;
                                            }
                                            if (var772 >= 0 && var772 < var810.wid && var76 >= 0 && var76 < var810.hei) {
                                                if (var810.collisions[var772 + var76 * var810.wid] & 8 != 0) {
                                                    if (var810.hasColl(var772, var76 + 1)) {
                                                        var865 = var772 >= 0 && var772 < var810.wid && var76 - 1 >= 0 && var76 - 1 < var810.hei && var810.collisions[var772 + (var76 - 1) * var810.wid] & 512 != 0;
                                                    } else {
                                                        var865 = true;
                                                    }
                                                } else {
                                                    var865 = false;
                                                }
                                            } else {
                                                var865 = false;
                                            }
                                        } else {
                                            var865 = false;
                                        }
                                    }
                                    var var875: Bool;
                                    if (!var865) {
                                        var var867: LevelMap = (var49._level == null ? null : var49._level.map);
                                        var var869: Int;
                                        var869 = cast(null, Int);
                                        var wid15: Int;
                                        wid15 = var867.wid;
                                        var var872: Int;
                                        var872 = var772 + var76 * var867.wid;
                                        if (var872 >= var867.fastSpots.length) {
                                            var875 = false;
                                        } else {
                                            var fastSpots5: Array<Dynamic>;
                                            fastSpots5 = var867.fastSpots;
                                            var var878: SpotFlags;
                                            var878 = var867.fastSpots[var872];
                                            if (var878 != null && (var869 > 31 ? var878.high : var878.low) & 1 << var869 != 0) { var875 = true; } else { var875 = false; }
                                        }
                                    } else {
                                        var875 = true;
                                    }
                                    if (!var875) {
                                        var655 = false;
                                        break;
                                    }
                                    var var888: Int;
                                    var888 = var654 - var650;
                                    var654 = var888;
                                    if (var888 < 0) {
                                        var76 += var77;
                                        var654 += var647;
                                    }
                                }
                            }
                            var365 = var655;
                        }
                    } else {
                        var var892: Int;
                        var892 = var376;
                        var var893: Int;
                        var893 = var392;
                        var var894: Int;
                        var894 = var401;
                        var var895: Int;
                        var895 = var414;
                        var var88: ((Int, Int) -> Bool) = (false ? (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).isPositionEmptyWithoutOneWay : (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).isPositionEmpty);
                        if (var88(var376, var392) && var88(var401, var414)) {
                            var var901: Int;
                            var901 = var414 - var392;
                            var var902: Int;
                            var902 = var401 - var376;
                            var var904: Int;
                            var904 = (var901 < 0 ? -var901 : var901);
                            var var906: Int;
                            var906 = (var902 < 0 ? -var902 : var902);
                            var var907: Bool;
                            var907 = var904 > var906;
                            if (var904 > var906) {
                                var892 = var392;
                                var893 = var376;
                                var894 = var414;
                                var895 = var401;
                            }
                            if (var894 < var892) {
                                var var908: Int;
                                var908 = var892;
                                var892 = var894;
                                var894 = var908;
                                var var909: Int;
                                var909 = var893;
                                var893 = var895;
                                var895 = var909;
                            }
                            var var910: Int;
                            var910 = var894 - var892;
                            var var911: Int;
                            var911 = var895 - var893;
                            var var915: Int;
                            var var915T: Int = (var911 < 0 ? -var911 : var911);
                            var915 = Math.floor(var915T);
                            var var919: Int;
                            var919 = Math.floor(var910 / 2.0);
                            var var920: Int;
                            var920 = var893;
                            var var921: Int;
                            var921 = (var893 < var895 ? 1 : -1);
                            var var922: Bool;
                            var922 = true;
                            if (var907) {
                                var var925: Int;
                                var925 = var894 + 1;
                                for (var926 in var892...var925) {
                                    if (!var88(var920, var926)) {
                                        var922 = false;
                                        break;
                                    }
                                    var var929: Int;
                                    var929 = var919 - var915;
                                    var919 = var929;
                                    if (var929 < 0) {
                                        var920 += var921;
                                        var919 += var910;
                                    }
                                }
                            } else {
                                var var935: Int;
                                var935 = var894 + 1;
                                for (var936 in var892...var935) {
                                    if (!var88(var936, var920)) {
                                        var922 = false;
                                        break;
                                    }
                                    var var939: Int;
                                    var939 = var919 - var915;
                                    var919 = var939;
                                    if (var939 < 0) {
                                        var920 += var921;
                                        var919 += var910;
                                    }
                                }
                            }
                            var365 = var922;
                        } else {
                            var365 = false;
                        }
                    }
                }
            } else {
                var365 = false;
            }
            if (var365) {
                var var944: en.mob.FatZombie = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                var var945: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; });
                var power3: Dynamic = var945.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var944, var945.power, null);
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var var950: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var950 = (switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; });
                    var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props2 = var950.props;
                    var propsBump: Float;
                    propsBump = cast(var950.props.bump, Float);
                    var var954: Int;
                    if (e1 == null) {
                        var954 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).dir;
                    } else {
                        var var955: en.mob.FatZombie;
                        var955 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                        var cx11: Int;
                        cx11 = var955.cx;
                        var cx12: Float;
                        cx12 = var955.cx;
                        var var958: en.mob.FatZombie;
                        var958 = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; });
                        var xr5: Float;
                        xr5 = var958.xr;
                        var var960: Float;
                        var960 = cx12 + var958.xr;
                        var e1Cx8: Int;
                        e1Cx8 = e1.cx;
                        var e1Cx9: Float;
                        e1Cx9 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var954 = ((e1Cx9 + e1.xr) * 24.0 < var960 * 24.0 ? -1 : 1);
                    }
                    e1.bump(propsBump * var954, -0.2, null);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).setDepth(Const.DP_ROOM_MAIN);
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12979.Ctx(_, __param, _, _): __param; }).execAnimSpd, Float);
        }
        play2.onEnd(() -> (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).spr.get_anim().stopWithStateAnims());
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).queueAttack((switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).roll, false, null);
        (switch (arg0) { case __ClosureCtx_12979.Ctx(__param, _, _, _): __param; }).tweens.resize(0);
    }
}
