// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.Delayer;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12071;
class Minimoth extends en.Mob {
    public static var __eclids: Array<Int> = [12519, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Minimoth);

    public var rollInfo: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var roll: tool.skill.OldMobSkill;
    public var wave: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Minimoth", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Minimoth {
        var e: en.mob.Minimoth = new en.mob.Minimoth(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Minimoth.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Minimoth0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("roll", 12, cast 2, () -> this.cd.fastCheck.exists(595591168));
        this.spr.get_anim().registerStateAnim("fall", 11, 1.5, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.6, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shockWave");
        this.wave = super.createOldMobSkill(inf);
        this.wave.addFrontRect(cast(inf.props.range, Int), 3.0, inf.props.distance, null, null);
        this.wave.canUse = () -> this.get_pf() != null && this.aTarget != null && this.get_pf() == this.aTarget.get_pf();
        this.wave.dynOnChargeStart = function() {
        this.wave.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
    };
        this.wave.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        this.wave.dynOnAnnounce = function(): Void { this.lookAt(this.aTarget); };
        var shockDir: Array<Int> = [0];
        var shockWaveHit: ((Float, Float) -> Void) = (this_, x) -> {
        var e: tool.Team.TeamIterator;
        var var42: Float;
        var var50: Float;
        var var26: Bool;
        var var69: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var82: Bool;
        this._level.fx.behemothAttack(this_, x, 0.3);
        if (this._team == null) {
            e = null;
        } else {
            var var37: tool.Team = this._team;
            e = var37.opponentsIterator.reset(var37);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var42 = (e1.cx + e1.xr) * 24.0;
            var50 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var42 - this_) * (var42 - this_) + (var50 - x) * (var50 - x) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var61: Int = 1835008000 | (this.__uid & 2097151);
                var var64: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var61)) {
                    var26 = true;
                } else {
                    var69 = Math.ffloor(var64 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var61);
                    if (get2 == null || !(var69 < get2.frames) || !false) {
                        if (var69 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var69;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var61, var69);
                                e1Cd.fastCheck.set(var61, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var26 = false;
                }
                var82 = !var26;
            } else {
                var82 = false;
            }
            if (var82) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
        this.wave.dynOnChargeComplete = () -> {
        var cx: Int;
        var var30: LevelMap;
        var var138: en.mob.Minimoth;
        var cy2: Int;
        var var141: Int;
        var var32: LevelMap;
        var cy3: Int;
        var var34: Bool;
        var var178: en.mob.Minimoth;
        var wave2: tool.skill.OldMobSkill;
        var waveDelayer: Delayer;
        var var37: ((Float, Float) -> Void);
        var var180: Float;
        var var185: en.mob.Minimoth;
        var var186: pr.Level;
        var map2: LevelMap;
        var var188: en.mob.Minimoth;
        var cy4: Int;
        var var223: LevelMap;
        var var226: en.mob.Minimoth;
        var cy5: Int;
        var var229: Int;
        var var249: LevelMap;
        var cy6: Int;
        var var270: Bool;
        var var271: en.mob.Minimoth;
        var wave3: tool.skill.OldMobSkill;
        var waveDelayer2: Delayer;
        var var274: ((Float, Float) -> Void);
        var var275: Float;
        var var280: en.mob.Minimoth;
        var var281: pr.Level;
        var map3: LevelMap;
        var var283: en.mob.Minimoth;
        var cy7: Int;
        this.wave.playReleaseSfx(null, null, false, 0.0, null);
        var var9: Array<Int> = shockDir;
        var var41: en.mob.Minimoth = this;
        var9[0] = var41.dir;
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkB", (this.cx + this.xr) * 24.0 + shockDir[0] * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 7.0, shockDir[0], null, null, null);
        this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir[0] == 1 ? 0.85 : 2.29), 96.0);
        var var127: Int = Std.int(cast(inf.props.range, Int) + cast(inf.props.distance, Float));
        for (d in 1...var127) {
            cx = this.cx + d * shockDir[0];
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            var138 = this;
            cy2 = var138.cy;
            var141 = var138.cy + 1;
            if (cx < 0 || cx >= var30.wid || var141 < 0 || var141 >= var30.hei || var30.collisions[cx + var141 * var30.wid] & 1 != 0) {
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                cy3 = this.cy;
                var34 = cx < 0 || cx >= var32.wid || cy3 < 0 || cy3 >= var32.hei || var32.collisions[cx + cy3 * var32.wid] & 1 != 0;
            } else {
                var34 = true;
            }
            if (var34) {
                break;
            }
            var178 = this;
            wave2 = var178.wave;
            waveDelayer = var178.wave.delayer;
            var37 = shockWaveHit;
            var180 = cx;
            var185 = this;
            var186 = var185._level;
            map2 = var185._level.map;
            var188 = this;
            cy4 = var188.cy;
            waveDelayer.addS(null, () -> __anon_28314(__ClosureCtx_12071.Ctx(var37, (var180 + 0.5) * 24.0, (map2.getGroundY(cx, var188.cy) + 1) * 24)), d * 0.05);
        }
        var var210: Int = Std.int(cast(inf.props.range, Int) + cast(inf.props.distance, Float));
        for (d in 1...var210) {
            cx = this.cx - d * shockDir[0];
            if (this._level == null) {
                var223 = null;
            } else {
                var223 = this._level.map;
            }
            var226 = this;
            cy5 = var226.cy;
            var229 = var226.cy + 1;
            if (cx < 0 || cx >= var223.wid || var229 < 0 || var229 >= var223.hei || var223.collisions[cx + var229 * var223.wid] & 1 != 0) {
                if (this._level == null) {
                    var249 = null;
                } else {
                    var249 = this._level.map;
                }
                cy6 = this.cy;
                var270 = cx < 0 || cx >= var249.wid || cy6 < 0 || cy6 >= var249.hei || var249.collisions[cx + cy6 * var249.wid] & 1 != 0;
            } else {
                var270 = true;
            }
            if (var270) {
                break;
            }
            var271 = this;
            wave3 = var271.wave;
            waveDelayer2 = var271.wave.delayer;
            var274 = shockWaveHit;
            var275 = cx;
            var280 = this;
            var281 = var280._level;
            map3 = var280._level.map;
            var283 = this;
            cy7 = var283.cy;
            waveDelayer2.addS(null, () -> __anon_28315(__ClosureCtx_12071.Ctx(var274, (var275 + 0.5) * 24.0, (map3.getGroundY(cx, var283.cy) + 1) * 24)), d * 0.05);
        }
        return;
    };
        this.rollInfo = super.getOldSkillInfos("roll");
        this.roll = super.createOldMobSkill(this.rollInfo);
        this.roll.dynOnExecute = function(_arg: Float) {
        var var4: Int;
        var cdInst: tool.Cooldown.CdInst;
        var arg0ATarget: Entity = this.aTarget;
        if (arg0ATarget == null) {
            var4 = this.dir;
        } else {
            var4 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var43: Int = (-var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var43) {
            this.onDirChange(var43);
        }
        this.dir = var43;
        this._level.fx.dash(this, this.dir, 7628951);
        this.roll.playReleaseSfx(null, null, false, 0.0, null);
        this.bump(this.dir * 0.2, -0.1, null);
        this.spr.get_anim().stopWithStateAnims();
        var arg0Cd: tool.Cooldown = this.cd;
        var var62: Float = Math.ffloor(cast(this.rollInfo.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(595591168);
        if (get2 == null || !(var62 < get2.frames) || !false) {
            if (var62 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var62;
                } else {
                    cdInst = new tool.Cooldown.CdInst(595591168, var62);
                    arg0Cd.fastCheck.set(595591168, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.queueAttack(this.wave, false, null);
    };
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "rolling") {
            this.stopRoll();
        }
    }

    public override function behaviourAi(): Void {
        var var7: LevelMap;
        var var47: LevelMap;
        var cx2: Int;
        var var50: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var73: LevelMap;
        var var75: Int;
        var var76: Int;
        var pf: Platform;
        var lMap2: LevelMap;
        var var104: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var126: Int;
        var var129: Int;
        var var146: Bool;
        var lMap4: LevelMap;
        var var154: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var180: Int;
        var var183: Int;
        var dir2: Int;
        var var203: Float;
        var var20: Float;
        var var208: Int;
        var pf2: Platform;
        var var216: Float;
        var var30: Bool;
        var var221: LevelMap;
        var var224: LevelMap;
        var cx3: Int;
        var var229: Int;
        var yr3: Float;
        var var249: LevelMap;
        var var283: Bool;
        var var263: LevelMap;
        var var265: Int;
        var var266: Int;
        var dirTo: Int;
        var distTo: Float;
        var var300: Float;
        var var307: Float;
        var var320: Float;
        var dirToEnd: Float;
        var var337: Float;
        var var341: Int;
        var pf3: Platform;
        var var350: Float;
        var var383: Float;
        var var387: Float;
        var var390: Int;
        var pf4: Platform;
        var var399: Float;
        var move2: tool.AutoMove;
        var pf5: Platform;
        var var415: Int;
        var pf6: Platform;
        if (this.cd.fastCheck.exists(595591168)) {
            if (this._level != null) {
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    if (this._level == null) {
                        var47 = null;
                    } else {
                        var47 = this._level.map;
                    }
                    cx2 = this.cx;
                    var50 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var47.wid || var50 < 0 || var50 >= var47.hei || var47.collisions[cx2 + var50 * var47.wid] & 1 != 0) {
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
            if (var21 || this.cd.fastCheck.exists(39845888)) {
                this.dx += this.dir * 0.3;
            }
            if (super.get_pf() != null) {
                pf = super.get_pf();
                if (this.dir == -1) {
                    lMap2 = pf.lMap;
                    var104 = pf.left - 1;
                    walkY2 = pf.walkY;
                    if (!(var104 < 0 || var104 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var104 + walkY2 * lMap2.wid] & 1 != 0)) {
                        lMap3 = pf.lMap;
                        var126 = pf.left - 1;
                        var129 = pf.walkY + 1;
                        var146 = !(var126 < 0 || var126 >= lMap3.wid || var129 < 0 || var129 >= lMap3.hei || lMap3.collisions[var126 + var129 * lMap3.wid] & 1 != 0);
                    } else {
                        var146 = false;
                    }
                } else {
                    lMap4 = pf.lMap;
                    var154 = pf.left + pf.wid - 1 + 1;
                    walkY3 = pf.walkY;
                    if (!(var154 < 0 || var154 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var154 + walkY3 * lMap4.wid] & 1 != 0)) {
                        lMap5 = pf.lMap;
                        var180 = pf.left + pf.wid - 1 + 1;
                        var183 = pf.walkY + 1;
                        var146 = !(var180 < 0 || var180 >= lMap5.wid || var183 < 0 || var183 >= lMap5.hei || lMap5.collisions[var180 + var183 * lMap5.wid] & 1 != 0);
                    } else {
                        var146 = false;
                    }
                }
            } else {
                var146 = false;
            }
            if (var146) {
                dir2 = this.dir;
                if (super.get_pf() == null) {
                    var203 = 0.0;
                } else {
                    var20 = this.cx + this.xr;
                    if (dir2 == -1) {
                        var208 = super.get_pf().left;
                    } else {
                        pf2 = super.get_pf();
                        var208 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var216 = var20 - var208;
                    var203 = (var216 < 0.0 ? -var216 : var216);
                }
                var30 = var203 <= 2.0;
            } else {
                var30 = false;
            }
            if (var30) {
                this.stopRoll();
            }
            return;
        }
        if (this._level != null) {
            if (this._level == null) {
                var221 = null;
            } else {
                var221 = this._level.map;
            }
            if (var221 != null) {
                if (this._level == null) {
                    var224 = null;
                } else {
                    var224 = this._level.map;
                }
                cx3 = this.cx;
                var229 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var224.wid || var229 < 0 || var229 >= var224.hei || var224.collisions[cx3 + var229 * var224.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var249 = null;
                    } else {
                        var249 = this._level.map;
                    }
                    var20 = var249.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= var20 && this.dy == 0.0) {
                        var283 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var263 = null;
                            } else {
                                var263 = this._level.map;
                            }
                            var265 = this.cx;
                            var266 = this.cy;
                            var283 = var265 >= 0 && var265 < var263.wid && var266 >= 0 && var266 < var263.hei && var263.collisions[var265 + var266 * var263.wid] & 512 != 0;
                        } else {
                            var283 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var263 = null;
                        } else {
                            var263 = this._level.map;
                        }
                        var265 = this.cx;
                        var266 = this.cy;
                        var283 = var265 >= 0 && var265 < var263.wid && var266 >= 0 && var266 < var263.hei && var263.collisions[var265 + var266 * var263.wid] & 512 != 0;
                    } else {
                        var283 = false;
                    }
                }
            } else {
                var283 = false;
            }
        } else {
            var283 = false;
        }
        if (var283 && super.get_pf() != null) {
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
                return;
            }
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                dirTo = this.dir;
            } else {
                dirTo = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                distTo = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var300 = 99999.0;
                } else {
                    var307 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var320 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var300 = var307 * var307 + var320 * var320;
                }
                distTo = Math.sqrt(var300);
            }
            if (this.aTarget.get_pf() == super.get_pf() && this.aTarget.canBeDetected()) {
                super.lookAtDelayed(this.aTarget);
                if (cast(this.rollInfo.props.range, Int) >= distTo) {
                    if (super.get_pf() == null) {
                        dirToEnd = 0.0;
                    } else {
                        var337 = this.cx + this.xr;
                        if (-dirTo == -1) {
                            var341 = super.get_pf().left;
                        } else {
                            pf3 = super.get_pf();
                            var341 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var350 = var337 - var341;
                        dirToEnd = (var350 < 0.0 ? -var350 : var350);
                    }
                    if (!(0.0 < this.roll.coolDownF) && dirToEnd > 2.0) {
                        this.move.stop();
                        super.queueAttack(this.roll, false, null);
                    } else {
                        if (!(0.0 < this.wave.coolDownF)) {
                            super.queueAttack(this.wave, false, null);
                        }
                    }
                } else {
                    if ((cast 11) < distTo) {
                        this.move.goto(this.aTarget.cx - Std.int(cast 11) * dirTo, super.get_pf().walkY);
                    } else {
                        this.move.stop();
                    }
                }
            } else {
                if (distTo <= 4.0) {
                    this.move.stop();
                } else {
                    if (super.get_pf() == null) {
                        var383 = 0.0;
                    } else {
                        var387 = this.cx + this.xr;
                        if (dirTo == -1) {
                            var390 = super.get_pf().left;
                        } else {
                            pf4 = super.get_pf();
                            var390 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var399 = var387 - var390;
                        var383 = (var399 < 0.0 ? -var399 : var399);
                    }
                    if (var383 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        move2 = this.move;
                        pf5 = super.get_pf();
                        if (dirTo == -1) {
                            var415 = pf5.left;
                        } else {
                            var415 = pf5.left + pf5.wid - 1;
                        }
                        pf6 = super.get_pf();
                        move2.goto(var415, pf6.walkY);
                    }
                }
            }
            return;
        }
    }

    public override function fixedUpdate(): Void {
        if (this.spr.groupName == "walk" && this.spr.frame >= 27 && this.spr.frame <= 38) {
            this.dx = 0.0;
        }
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(595591168) && (super.moveBlocked() || super.isUnconscious())) {
            this.stopRoll();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && (this.spr.frame < 27 || this.spr.frame > 38)) {
            this._level.fx.minimothGroundSparks(this, 16477444, 3, -this.dir * 28);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(595591168)) {
            this.stopRoll();
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_minimoth_wall_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
        }
    }

    public function stopRoll(): Void {
        if (!this.cd.fastCheck.exists(595591168)) {
            return;
        }
        if (this.aTarget != null) {
            super.lookAt(this.aTarget);
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(595591168);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.lockAiS(0.4);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Minimoth.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Minimoth.__clid;
    }

    public static function __anon_28314(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_28315(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }
}
