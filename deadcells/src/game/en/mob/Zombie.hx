// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class Zombie extends en.Mob {
    public static var __eclids: Array<Int> = [49444, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Zombie);

    public var jumpHit: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Zombie", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Zombie {
        var e: en.mob.Zombie = new en.mob.Zombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/zombie.atlas");
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombie0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var80: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var80;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(cast(inf1.props.distance, Float), 3.0, cast 3, null, null);
        atk1.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk1.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var play2: AnimManager = this.spr.get_anim().play("atkB", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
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
            this.get_mvWalk().hJump(this.dir * (cast(inf1.props.distance, Float) + 3.0), 1.2, 2.5, false);
        }
        var cd2: tool.Cooldown = this.cd;
        var var125: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || var125 >= get2.frames || !false) {
            if (var125 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var125;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var125);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeStart = () -> {
        atk1.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkLoadB", null, null).loop(null);
        return;
    };
        this.jumpHit = new tool.Area(24.0, null);
        this.jumpHit.setRelativePos(this, 0.0, 0.0);
    }

    public override function onLand(floors: Float): Void {
        var var24: Float;
        var var49: Float;
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.applyJumpHit();
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(65011712);
            if (get3 == null) {
                var24 = 0.0;
            } else {
                var24 = get3.frames;
            }
            super.lockAiS(var24 / this.cd.baseFps + 0.5);
        }
        if (this.cd.fastCheck.exists(-2015363072)) {
            var cd3: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(-2015363072);
            if (get4 != null) {
                cd3.cdList.remove(get4);
                get4.frames = 0.0;
                cd3.fastCheck.remove(get4.k);
            }
            var get5: tool.Cooldown.CdInst = this.cd.fastCheck.get(65011712);
            if (get5 == null) {
                var49 = 0.0;
            } else {
                var49 = get5.frames;
            }
            super.lockAiS(var49 / this.cd.baseFps + 0.5);
        }
    }

    public override function fixedUpdate(): Void {
        var var8: LevelMap;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var groundY: Int = var8.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1226833920);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
            this.applyJumpHit();
        }
    }

    public function applyJumpHit(): Void {
        var e: tool.Team.TeamIterator;
        var var14: Float;
        var relativeTo2: Entity;
        var var79: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var110: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var167: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var49: Bool;
        var var229: Float;
        var relativeTo8: Entity;
        var var255: Float;
        var relativeTo9: Entity;
        var var280: Bool;
        var var282: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var335: Bool;
        var var337: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var410: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var452: Float;
        var var462: Float;
        var var490: Float;
        var relativeTo17: Entity;
        var var520: Float;
        var relativeTo18: Entity;
        var var548: Bool;
        var var551: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var606: Bool;
        var var609: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var673: Bool;
        var var678: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var694: Bool;
        var var698: Int;
        var a: tool.atk.AttackData;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        if (this.jumpHit == null) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var41: tool.Team = this._team;
            e = var41.opponentsIterator.reset(var41);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var jumpHit2: tool.Area = this.jumpHit;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (jumpHit2.isCircle) {
                            if (jumpHit2.relativeTo == null) {
                                var14 = jumpHit2.x;
                            } else {
                                relativeTo2 = jumpHit2.relativeTo;
                                var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            if (var14 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (jumpHit2.relativeTo == null) {
                                    var79 = jumpHit2.x;
                                } else {
                                    relativeTo3 = jumpHit2.relativeTo;
                                    var79 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var19 = var79 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            if (var19) {
                                if (jumpHit2.relativeTo == null) {
                                    var110 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = jumpHit2.relativeTo;
                                        var110 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo5 = jumpHit2.relativeTo;
                                        var110 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var23 = var110 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (jumpHit2.relativeTo == null) {
                                    var167 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = jumpHit2.relativeTo;
                                        var167 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo7 = jumpHit2.relativeTo;
                                        var167 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var49 = var167 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var49 = false;
                            }
                        } else {
                            if (jumpHit2.relativeTo == null) {
                                var229 = jumpHit2.x;
                            } else {
                                relativeTo8 = jumpHit2.relativeTo;
                                var229 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            if (var229 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx * 0.5) {
                                if (jumpHit2.relativeTo == null) {
                                    var255 = jumpHit2.x;
                                } else {
                                    relativeTo9 = jumpHit2.relativeTo;
                                    var255 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var280 = var255 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx * 0.5;
                            } else {
                                var280 = false;
                            }
                            if (var280) {
                                if (jumpHit2.relativeTo == null) {
                                    var282 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = jumpHit2.relativeTo;
                                        var282 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo11 = jumpHit2.relativeTo;
                                        var282 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var335 = var282 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.heiPx * 0.5;
                            } else {
                                var335 = false;
                            }
                            if (var335) {
                                if (jumpHit2.relativeTo == null) {
                                    var337 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = jumpHit2.relativeTo;
                                        var337 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo13 = jumpHit2.relativeTo;
                                        var337 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var49 = var337 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.heiPx * 0.5;
                            } else {
                                var49 = false;
                            }
                        }
                    } else {
                        if (jumpHit2.isCircle) {
                            if (jumpHit2.relativeTo == null) {
                                var13 = jumpHit2.x;
                            } else {
                                relativeTo14 = jumpHit2.relativeTo;
                                var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            if (jumpHit2.relativeTo == null) {
                                var410 = jumpHit2.y;
                            } else {
                                if (jumpHit2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = jumpHit2.relativeTo;
                                    var410 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                } else {
                                    relativeTo16 = jumpHit2.relativeTo;
                                    var410 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + jumpHit2.y;
                                }
                            }
                            var452 = (e1.cx + e1.xr) * 24.0;
                            var462 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var49 = (var13 - var452) * (var13 - var452) + (var410 - var462) * (var410 - var462) <= (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (jumpHit2.relativeTo == null) {
                                var490 = jumpHit2.x;
                            } else {
                                relativeTo17 = jumpHit2.relativeTo;
                                var490 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var490 - jumpHit2.widPx * 0.5 - e1.radius * 0.75) {
                                if (jumpHit2.relativeTo == null) {
                                    var520 = jumpHit2.x;
                                } else {
                                    relativeTo18 = jumpHit2.relativeTo;
                                    var520 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var548 = (e1.cx + e1.xr) * 24.0 < var520 + jumpHit2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var548 = false;
                            }
                            if (var548) {
                                if (jumpHit2.relativeTo == null) {
                                    var551 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = jumpHit2.relativeTo;
                                        var551 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo20 = jumpHit2.relativeTo;
                                        var551 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var606 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var551 - jumpHit2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var606 = false;
                            }
                            if (var606) {
                                if (jumpHit2.relativeTo == null) {
                                    var609 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = jumpHit2.relativeTo;
                                        var609 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo22 = jumpHit2.relativeTo;
                                        var609 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var609 + jumpHit2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var49 = false;
                            }
                        }
                    }
                } else {
                    var49 = false;
                }
            } else {
                var49 = false;
            }
            if (var49) {
                var cd2: tool.Cooldown = this.cd;
                var var670: Int = 1728053248 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                if (cd2.fastCheck.exists(var670)) {
                    var673 = true;
                } else {
                    var678 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(var670);
                    if (get2 == null || var678 >= get2.frames || !false) {
                        if (var678 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var678;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var670, var678);
                                cd2.fastCheck.set(var670, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var673 = false;
                }
                var694 = !var673;
            } else {
                var694 = false;
            }
            if (var694 && !super.moveBlocked()) {
                var dir2: Int = this.dir;
                if (e1 == null) {
                    var698 = this.dir;
                } else {
                    var698 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (dir2 == var698) {
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("jump").power, null, e1);
                    if (a.isSuccess()) {
                        if (Std.is(e1, en.Hero)) {
                            cd3 = this.cd;
                            get3 = cd3.fastCheck.get(1226833920);
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        }
                        e1.bump(this.dir * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            cd4 = this.cd;
                            get4 = cd4.fastCheck.get(1226833920);
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Zombie.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Zombie.__clid;
    }
}
