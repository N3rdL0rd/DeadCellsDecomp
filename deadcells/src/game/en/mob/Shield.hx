// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class Shield extends en.Mob {
    public static var __eclids: Array<Int> = [49641, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Shield);

    public var shieldDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shield", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        this.baseWeight = 10.0;
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.shieldDir = this.dir;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shield {
        var e: en.mob.Shield = new en.mob.Shield(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombieShield.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombieShield_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(16744448, 16711680, null, null);
        var spr2: HSprite = this.spr;
        var var44: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var44;
        spr2.posChanged = true;
        spr2.scaleY = var44;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 3, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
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
        var var21: Bool;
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
        var anim: AnimManager = this.spr.get_anim();
        var var31: Array<String> = ["idle", "walk"];
        var var97_src = ["land"];
        for (var97 in var97_src) {
            for (var101 in var31) {
                anim.registerTransition(var97, var101, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 4.0, null, null, null);
        atk.dynOnChargeStart = () -> atk.playChargeSfx(null, null, false, 0.0, null);
        atk.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16711680);
        atk.canUseOn = function(e: Entity): Bool {
        var var5: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var9: LevelMap;
        var var51: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var62: Int;
        if (this.hasPlatformUntil(e.cx)) {
            if (this._level != null) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var27 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var24.wid || var27 < 0 || var27 >= var24.hei || var24.collisions[arg0Cx + var27 * var24.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        if (arg0Yr >= var9.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < var51.wid && arg0Cy >= 0 && arg0Cy < var51.hei) {
                        var62 = var51.collisions[arg0Cx2 + arg0Cy * var51.wid];
                    } else {
                        return false;
                    }
                    return var62 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    };
        atk.dynOnAttackAnim = () -> this.spr.get_anim().play("atk", null, null);
        atk.dynOnChargeComplete = () -> {
        var var4: LevelMap;
        var var46: LevelMap;
        var cx2: Int;
        var var51: Int;
        var yr2: Float;
        var var10: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var15: Float;
        var dy2: Float;
        var var85: LevelMap;
        var var89: Int;
        var var91: Int;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var146: Float;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var46 = null;
                } else {
                    var46 = this._level.map;
                }
                cx2 = this.cx;
                var51 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var46.wid || var51 < 0 || var51 >= var46.hei || var46.collisions[cx2 + var51 * var46.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    cx3 = this.cx;
                    cy2 = this.cy;
                    var15 = this.xr;
                    var15 = var10.getGroundYr(cx3, cy2, var15, this.yr);
                    if (yr2 >= var15) {
                        dy2 = this.dy;
                        if (dy2 != 0.0) {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var85 = null;
                                } else {
                                    var85 = this._level.map;
                                }
                                var89 = this.cx;
                                var91 = this.cy;
                                var20 = var89 >= 0 && var89 < var85.wid && var91 >= 0 && var91 < var85.hei && var85.collisions[var89 + var91 * var85.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        } else {
                            var20 = true;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var85 = null;
                            } else {
                                var85 = this._level.map;
                            }
                            var89 = this.cx;
                            var91 = this.cy;
                            var20 = var89 >= 0 && var89 < var85.wid && var91 >= 0 && var91 < var85.hei && var85.collisions[var89 + var91 * var85.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var85 = null;
                        } else {
                            var85 = this._level.map;
                        }
                        var89 = this.cx;
                        var91 = this.cy;
                        var20 = var89 >= 0 && var89 < var85.wid && var91 >= 0 && var91 < var85.hei && var85.collisions[var89 + var91 * var85.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (!var20) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var114: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1170210816);
        if (get2 == null || var114 >= get2.frames || !false) {
            if (var114 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var114;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1170210816, var114);
                    cd2.fastCheck.set(1170210816, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float), 0.0, 3.0, false);
        var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(1170210816);
        var var145: en.mob.Shield = this;
        if (get3 == null) {
            var146 = 0.0;
        } else {
            var146 = get3.frames;
        }
        var145.lockAiS(var146 / this.cd.baseFps + cast(inf.props.duration, Float));
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public function hasPlatformUntil(tx: Int): Bool {
        var var5: LevelMap;
        var var9: LevelMap;
        var var31: Int;
        var x: Int = this.cx;
        while (x != tx) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var cy2: Int = this.cy;
            if (x < 0 || x >= var5.wid || cy2 < 0 || cy2 >= var5.hei || var5.collisions[x + cy2 * var5.wid] & 1 != 0) {
                return false;
            }
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var31 = this.cy + 1;
            if (!(x < 0 || x >= var9.wid || var31 < 0 || var31 >= var9.hei || var9.collisions[x + var31 * var9.wid] & 1 != 0)) {
                return false;
            }
            x += (tx < this.cx ? -1 : 1);
        }
        return true;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var12: Bool;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var28: Null<Float>;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var32: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(515899392)) {
                var12 = true;
            } else {
                var35 = Math.ffloor(var32 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(515899392);
                if (get2 == null || var35 >= get2.frames || !false) {
                    if (var35 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var35;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(515899392, var35);
                            cd2.fastCheck.set(515899392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29)) || a.hasTag(22)) {
                if (!this.elite) {
                    super.lockAiS(0.5);
                }
            } else {
                var28 = 0.1;
                if (var28 == null) {
                    var28 = 0.35;
                }
                this._level.fx.customMask(2142719, cast(var28, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.25, 0.0, null);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(591396864);
        if (get2 == null || var26 >= get2.frames || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(591396864, var26);
                    cd2.fastCheck.set(591396864, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onStep(): Void {
        var var19: Float;
        var var63: Float;
        var var76: Float;
        var atk: tool.atk.AttackData;
        var cd2: tool.Cooldown;
        var var135: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var155: Float;
        var var157: Float;
        var propsStunTime: Float;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        super.onStep();
        if (this.cd.fastCheck.exists(1170210816) && super.canApplyRepelling()) {
            if (this.affects[8].length <= 0) {
                for (e in this._level.entities) {
                    if (e.life > 0 && !e.destroyed && e.canBeHitBy(this) && (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower) || Std.is(e, en.Active)) && e._team != this._team) {
                        if (e == null) {
                            var19 = 99999.0;
                        } else {
                            var63 = this.cx + this.xr - (e.cx + e.xr);
                            var76 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var19 = var63 * var63 + var76 * var76;
                        }
                        if (var19 <= 4.0 && (this.dir == 1 && (this.cx + this.xr) * 24.0 + this.dir * 5 < (e.cx + e.xr) * 24.0 || this.dir == -1 && (e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 + this.dir * 5)) {
                            atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, null);
                            tool.atk.AttackUtils.hit(atk, e);
                            if (atk.hitResult != HitResult.Miss) {
                                super.get_mvWalk().cancelJump();
                                this.bdx = this.dx = 0.0;
                                super.bump(-this.dir * 0.1, -0.2, null);
                                cd2 = this.cd;
                                var135 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                                get2 = cd2.fastCheck.get(591396864);
                                if (get2 == null || var135 >= get2.frames || !false) {
                                    if (var135 <= 0.0 && get2 != null) {
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var135;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(591396864, var135);
                                            cd2.fastCheck.set(591396864, cdInst);
                                            cd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                e.cancelVelocities();
                                var155 = this.dir * 0.6;
                                var157 = (atk.isSuccess() ? 1.0 : 0.3);
                                e.bump(var155 * var157, -0.1, null);
                                if (atk.isSuccess()) {
                                    propsStunTime = cast(super.getOldSkillInfos("dash").props.stunTime, Float);
                                    e.setAffectS(8, propsStunTime, 0.0, null);
                                }
                                cd3 = this.cd;
                                get3 = cd3.fastCheck.get(1170210816);
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            }
                        }
                    }
                }
                return;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var17: Int;
        super.fixedUpdate();
        if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            var17 = this.dir;
        } else {
            var17 = -this.dir;
        }
        this.shieldDir = var17;
        if (this.cd.fastCheck.exists(1170210816)) {
            this._level.fx.tailLine(this, 16711680, 1.0, 2.0, null);
        }
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var49: LevelMap;
        var cx2: Int;
        var var51: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var74: LevelMap;
        var var76: Int;
        var var77: Int;
        var var99: Float;
        var minDist: Int;
        var aTarget3: Entity;
        var var103: Int;
        var var117: Float;
        var var121: Float;
        var var124: Int;
        var pf: Platform;
        var var132: Float;
        var d: Int;
        var cd2: tool.Cooldown;
        var var136: Float;
        var var35: Bool;
        var var143: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var159: Bool;
        var mvWalk: tool.mv.MobWalk;
        var aTarget2: Entity;
        var var162: Int;
        var move2: tool.AutoMove;
        var pf2: Platform;
        var aTarget4: Entity;
        var var42: Null<Int>;
        var var187: Int;
        var var203: Int;
        var pf3: Platform;
        var aTarget5: Entity;
        var var215: Float;
        var var225: Float;
        var var239: Float;
        var cd3: tool.Cooldown;
        var var248: Float;
        var var252: Bool;
        var var257: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var aTarget6: Entity;
        var var291: Float;
        var var301: Float;
        var var315: Float;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var49 = null;
                } else {
                    var49 = this._level.map;
                }
                cx2 = this.cx;
                var51 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var49.wid || var51 < 0 || var51 >= var49.hei || var49.collisions[cx2 + var51 * var49.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var74 = null;
                            } else {
                                var74 = this._level.map;
                            }
                            var76 = this.cx;
                            var77 = this.cy;
                            var19 = var76 >= 0 && var76 < var74.wid && var77 >= 0 && var77 < var74.hei && var74.collisions[var76 + var77 * var74.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var76 = this.cx;
                        var77 = this.cy;
                        var19 = var76 >= 0 && var76 < var74.wid && var77 >= 0 && var77 < var74.hei && var74.collisions[var76 + var77 * var74.wid] & 512 != 0;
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
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (super.lookAtDelayed(this.aTarget)) {
                if (super.get_pf() != this.aTarget.get_pf()) {
                    var99 = this.cx - this.aTarget.cx;
                    if ((var99 < 0.0 ? -var99 : var99) <= 1.0) {
                        this.move.stop();
                    } else {
                        minDist = 3;
                        aTarget3 = this.aTarget;
                        if (aTarget3 == null) {
                            var103 = this.dir;
                        } else {
                            var103 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var117 = 0.0;
                        } else {
                            var121 = this.cx + this.xr;
                            if (var103 == -1) {
                                var124 = super.get_pf().left;
                            } else {
                                pf = super.get_pf();
                                var124 = pf.left + pf.wid - 1 + 1;
                            }
                            var132 = var121 - var124;
                            var117 = (var132 < 0.0 ? -var132 : var132);
                        }
                        d = Std.int(var117);
                        if (d < minDist) {
                            cd2 = this.cd;
                            var136 = 1.2 * this.cd.baseFps;
                            if (cd2.fastCheck.exists(2136997888)) {
                                var35 = true;
                            } else {
                                var143 = Math.ffloor(var136 * 1000.0) / 1000.0;
                                get2 = cd2.fastCheck.get(2136997888);
                                if (get2 == null || var143 >= get2.frames || !false) {
                                    if (var143 <= 0.0 && get2 != null) {
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var143;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(2136997888, var143);
                                            cd2.fastCheck.set(2136997888, cdInst);
                                            cd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                var35 = false;
                            }
                            var159 = !var35;
                        } else {
                            var159 = false;
                        }
                        if (var159 && !super.hasSkillCharging()) {
                            mvWalk = super.get_mvWalk();
                            aTarget2 = this.aTarget;
                            if (aTarget2 == null) {
                                var162 = this.dir;
                            } else {
                                var162 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            mvWalk.hJump(-var162 * (minDist - d), 0.2, 0.8, false);
                        } else {
                            if (minDist < d) {
                                move2 = this.move;
                                pf2 = super.get_pf();
                                aTarget4 = this.aTarget;
                                var42 = minDist;
                                if (var42 == null) {
                                    var42 = 0;
                                }
                                if (aTarget4 == null) {
                                    var187 = this.dir;
                                } else {
                                    var187 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var187 == -1) {
                                    var203 = pf2.left + cast(var42, Int);
                                } else {
                                    var203 = pf2.left + pf2.wid - 1 - cast(var42, Int);
                                }
                                pf3 = super.get_pf();
                                move2.goto(var203, pf3.walkY);
                            }
                        }
                    }
                } else {
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var215 = 99999.0;
                    } else {
                        var225 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var239 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var215 = var225 * var225 + var239 * var239;
                    }
                    if (var215 <= 25.0) {
                        cd3 = this.cd;
                        var248 = 1.2 * this.cd.baseFps;
                        if (cd3.fastCheck.exists(2136997888)) {
                            var252 = true;
                        } else {
                            var257 = Math.ffloor(var248 * 1000.0) / 1000.0;
                            get3 = cd3.fastCheck.get(2136997888);
                            if (get3 == null || var257 >= get3.frames || !false) {
                                if (var257 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd3.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd3.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var257;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(2136997888, var257);
                                        cd3.fastCheck.set(2136997888, cdInst2);
                                        cd3.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var252 = false;
                        }
                        if (!var252 && !super.hasSkillCharging()) {
                            super.lockAiS(0.2);
                            super.get_mvWalk().hJump(-this.dir * 2, 0.2, 0.8, false);
                        }
                    } else {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var291 = 99999.0;
                        } else {
                            var301 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var315 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                            var291 = var301 * var301 + var315 * var315;
                        }
                        if (var291 >= 49.0) {
                            this.move.goto(this.aTarget.cx, this.aTarget.cy);
                        } else {
                            this.move.stop();
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shield.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Shield.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var shieldDir2: Int = this.shieldDir;
        if (shieldDir2 >= 0 && shieldDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = shieldDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), shieldDir2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shieldDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Shield.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shieldDir = var8;
    }
}
