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
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnExecute = (this_) -> {
        var var46: Float;
        var var52: Float;
        var var55: Int;
        var pf: Platform;
        var var63: Float;
        var var29: Float = this.dir * cast(inf.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var52 = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var63 = var52 - var55;
                var46 = (var63 < 0.0 ? -var63 : var63);
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc1";
        }
        var var25: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var25, false, null);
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
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var14 = this_Cx < 0 || this_Cx >= var10.wid || this_Cy < 0 || this_Cy >= var10.hei || var10.collisions[this_Cx + this_Cy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(this_.cx - 1, this_.cy, false, null) || this.sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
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
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkB/fxAgressiveZombieAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnExecute = (inf) -> {
        var var46: Float;
        var var52: Float;
        var var55: Int;
        var pf: Platform;
        var var63: Float;
        var var29: Float = this.dir * cast(inf1.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var52 = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var63 = var52 - var55;
                var46 = (var63 < 0.0 ? -var63 : var63);
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        var var25: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var25, false, null);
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
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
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
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0 + this.dir * 20, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnExecute = (inf) -> {
        var var46: Float;
        var var52: Float;
        var var55: Int;
        var pf: Platform;
        var var63: Float;
        var var29: Float = this.dir * cast(inf2.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var52 = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var63 = var52 - var55;
                var46 = (var63 < 0.0 ? -var63 : var63);
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        var var25: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var25, false, null);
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
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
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
        atk3.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk3.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkC/fxAgressiveZombieAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnExecute = (inf) -> {
        var var55: Float;
        var var61: Float;
        var var64: Int;
        var pf: Platform;
        var var72: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var38: Float = this.dir * cast(inf3.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var42: Int = (var38 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (this.dx + this.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
            if (this.get_pf() == null) {
                var55 = 0.0;
            } else {
                var61 = this.cx + this.xr;
                if (var42 == -1) {
                    var64 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var72 = var61 - var64;
                var55 = (var72 < 0.0 ? -var72 : var72);
            }
            if (var52 < var55) {
                this.bump(var38, 0.0, true);
            }
        }
        this._level.viewport.shakeS(0.0, 0.6, 0.5);
        this._level.fx.landHeavy((this.cx + this.xr) * 24.0 + this.dir * 85, (this.cy + this.yr) * 24.0, null, null);
        atk3.playHitSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var116: Float = Math.ffloor(inf3.lockAiAfter * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1939865600);
        if (get2 == null || !(var116 < get2.frames) || !false) {
            if (var116 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var116;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1939865600, var116);
                    cd2.fastCheck.set(1939865600, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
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
        var cdInst: tool.Cooldown.CdInst;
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
        var cd2: tool.Cooldown = this.cd;
        var var132: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || !(var132 < get2.frames) || !false) {
            if (var132 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var132;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var132);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk4.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null, false, 0.0, null);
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
        var var125: Int;
        var var131: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 2654423);
        if (!this.moveBlocked()) {
            this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast(s.data, Int) + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2654423);
            this.cancelVelocities();
            this.get_mvWalk().hJump((cast(s.data, Int) : Int) - this.cx, 0.33, cast(inf5.props.speed, Float), false);
            this.disableRepellingForS(cast(inf5.props.duration, Float), true);
            this.setAffectS(5, cast(inf5.props.duration, Float));
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var125 = this.dir;
            } else {
                var131 = this.cx + this.xr;
                var125 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var131 * 24.0 ? -1 : 1);
            }
            var var142: Int = (-var125 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var142) {
                this.onDirChange(var142);
            }
            this.dir = var142;
            var cd2: tool.Cooldown = this.cd;
            var var161: Float = Math.ffloor(cast(inf5.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2021654528);
            if (get2 == null || !(var161 < get2.frames) || !false) {
                if (var161 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var161;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2021654528, var161);
                        cd2.fastCheck.set(-2021654528, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var aTargetCd: tool.Cooldown = this.aTarget.cd;
            var var190: Float = Math.ffloor(1.5 * this.aTarget.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = aTargetCd.fastCheck.get(1105199104);
            if (get3 == null || !(var190 < get3.frames) || !false) {
                if (var190 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        aTargetCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        aTargetCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var190;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1105199104, var190);
                        aTargetCd.fastCheck.set(1105199104, cdInst2);
                        aTargetCd.cdList.push(cdInst2);
                    }
                }
            }
            atk5.playReleaseSfx(null, null, false, 0.0, null);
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
        var var8: Bool;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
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
        var var9: Bool;
        var var74: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var88: Bool;
        var var101: Bool;
        var var11: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var118: Bool;
        var var47: LevelMap;
        var var161: LevelMap;
        var cx2: Int;
        var var165: Int;
        var yr2: Float;
        var var50: LevelMap;
        var var210: Bool;
        var var192: LevelMap;
        var var194: Int;
        var var195: Int;
        var hero3: en.Hero;
        var var214: Float;
        var var221: Float;
        var var59: Bool;
        var hero4: en.Hero;
        var var229: Float;
        var var238: Float;
        var var247: Float;
        var propsFar: Float;
        var var266: Float;
        var t: Float;
        var bumpForce: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2021654528)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2019557376)) {
                var9 = true;
            } else {
                var74 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2019557376);
                if (get2 == null || !(var74 < get2.frames) || !false) {
                    if (var74 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var74;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2019557376, var74);
                            cd2.fastCheck.set(-2019557376, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var88 = !var9;
        } else {
            var88 = false;
        }
        if (var88) {
            tool.OnionSkin.fromEntity(this, null, 2654423, 0.2);
        }
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd3: tool.Cooldown = this.cd;
            var var7: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(2111832064)) {
                var101 = true;
            } else {
                var11 = Math.ffloor(var7 * 1000.0);
                var11 /= 1000.0;
                get3 = cd3.fastCheck.get(2111832064);
                if (get3 == null || !(var11 < get3.frames) || !false) {
                    if (var11 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var11;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(2111832064, var11);
                            cd3.fastCheck.set(2111832064, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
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
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var47 = null;
                } else {
                    var47 = hero2._level.map;
                }
                if (var47 != null) {
                    if (hero2._level == null) {
                        var161 = null;
                    } else {
                        var161 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var165 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var161.wid || var165 < 0 || var165 >= var161.hei || var161.collisions[cx2 + var165 * var161.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var50 = null;
                        } else {
                            var50 = hero2._level.map;
                        }
                        var11 = var50.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= var11 && hero2.dy == 0.0) {
                            var210 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var192 = null;
                                } else {
                                    var192 = hero2._level.map;
                                }
                                var194 = hero2.cx;
                                var195 = hero2.cy;
                                var210 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                            } else {
                                var210 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var192 = null;
                            } else {
                                var192 = hero2._level.map;
                            }
                            var194 = hero2.cx;
                            var195 = hero2.cy;
                            var210 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                        } else {
                            var210 = false;
                        }
                    }
                } else {
                    var210 = false;
                }
            } else {
                var210 = false;
            }
            if (var210) {
                hero3 = pr.Game.ME.hero;
                if (hero3 == null) {
                    var214 = 99999.0;
                } else {
                    var221 = this.cy + this.yr - (hero3.cy + hero3.yr);
                    var214 = (var221 < 0.0 ? -var221 : var221);
                }
                var59 = var214 < 3.0;
            } else {
                var59 = false;
            }
            if (var59) {
                hero4 = pr.Game.ME.hero;
                if (hero4 == null) {
                    var229 = 99999.0;
                } else {
                    var238 = this.cx + this.xr - (hero4.cx + hero4.xr);
                    var229 = (var238 < 0.0 ? -var238 : var238);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var247 = var229 - cast(this._infos.props.near, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                propsFar = cast(this._infos.props.far, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (var247 < 0.0) {
                    var266 = 0.0;
                } else {
                    if (propsFar < var247) {
                        var266 = propsFar;
                    } else {
                        var266 = var247;
                    }
                }
                t = var266 / cast(this._infos.props.far, Float);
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
        var cdInst: tool.Cooldown.CdInst;
        var var25: LevelMap;
        if (!this.cd.fastCheck.exists(1226833920)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var44: Float = Math.ffloor((super.getOldSkillInfos("jump").lockAiAfter - 0.15) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(65011712);
        if (get3 == null || !(var44 < get3.frames) || !false) {
            if (var44 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var44;
                } else {
                    cdInst = new tool.Cooldown.CdInst(65011712, var44);
                    cd3.fastCheck.set(65011712, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        super.lockAiS(super.getOldSkillInfos("jump").lockAiAfter);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        if (super.distToGroundCase() <= 1.5) {
            super.getOldSkill("jump").playHitSfx(null, null, false, 0.0, null);
            var fx2: Fx = this._level.fx;
            var var76: Float = this.cx + this.xr;
            if (this._level == null) {
                var25 = null;
            } else {
                var25 = this._level.map;
            }
            fx2.landHeavy(var76 * 24.0, (var25.getGroundY(this.cx, this.cy) + 1) * 24, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var19: LevelMap;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var99: tool.Team;
        var e1: Entity;
        var jumpHit2: tool.Area;
        var var31: Float;
        var relativeTo3: Entity;
        var cx3: Int;
        var xr2: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var123: Float;
        var e1Radius: Float;
        var var125: Float;
        var widPx2: Float;
        var var136: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var143: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var154: Float;
        var e1Radius2: Float;
        var var156: Float;
        var widPx3: Float;
        var var36: Bool;
        var var167: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var183: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var196: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var207: Float;
        var e1Hei: Float;
        var var211: Float;
        var e1Hei2: Float;
        var var215: Float;
        var widPx4: Float;
        var var38: Bool;
        var var227: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var243: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var256: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var267: Float;
        var e1Hei3: Float;
        var var271: Float;
        var e1Hei4: Float;
        var var275: Float;
        var widPx5: Float;
        var var109: Bool;
        var relativeTo14: Entity;
        var cx6: Int;
        var xr4: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var303: Float;
        var e1Radius3: Float;
        var var305: Float;
        var widPx6: Float;
        var var311: Float;
        var relativeTo16: Entity;
        var cx7: Int;
        var cx8: Float;
        var xr5: Float;
        var var318: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var329: Float;
        var e1Radius4: Float;
        var var331: Float;
        var widPx7: Float;
        var var336: Bool;
        var var338: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var354: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var367: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var378: Float;
        var e1Hei5: Float;
        var var382: Float;
        var e1Hei6: Float;
        var var386: Float;
        var heiPx2: Float;
        var var391: Bool;
        var var393: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var409: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var422: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var433: Float;
        var e1Hei7: Float;
        var var437: Float;
        var e1Hei8: Float;
        var var441: Float;
        var heiPx3: Float;
        var var450: Float;
        var relativeTo26: Entity;
        var cx9: Int;
        var xr6: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var475: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var489: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var503: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var509: Float;
        var e1Hei9: Float;
        var var513: Float;
        var widPx8: Float;
        var var526: Float;
        var e1Radius5: Float;
        var var528: Float;
        var widPx9: Float;
        var var530: Float;
        var e1Radius6: Float;
        var var540: Float;
        var relativeTo32: Entity;
        var cx10: Int;
        var xr7: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Xr6: Float;
        var widPx10: Float;
        var var556: Float;
        var e1Radius7: Float;
        var relativeTo34: Entity;
        var cx11: Int;
        var cx12: Float;
        var xr8: Float;
        var var567: Float;
        var relativeTo35: Entity;
        var e1Cx12: Int;
        var e1Cx13: Float;
        var e1Xr7: Float;
        var var579: Float;
        var widPx11: Float;
        var var585: Float;
        var e1Radius8: Float;
        var var590: Bool;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var606: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var620: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var634: Float;
        var e1Hei10: Float;
        var var638: Float;
        var heiPx4: Float;
        var var642: Float;
        var e1Radius9: Float;
        var var647: Bool;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var663: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var677: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var691: Float;
        var e1Hei11: Float;
        var var695: Float;
        var heiPx5: Float;
        var var699: Float;
        var e1Radius10: Float;
        var cd4: tool.Cooldown;
        var var709: Int;
        var var712: Int;
        var cd2: tool.Cooldown;
        var var714: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var var717: Bool;
        var var722: Float;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var get3: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<Dynamic>;
        var var739: Bool;
        var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var power3: Dynamic;
        var a: tool.atk.AttackData;
        var dir2: Int;
        var dir3: Float;
        var dir4: Int;
        var dir5: Float;
        var var753: LevelMap;
        var var756: LevelMap;
        var cx13: Int;
        var var761: Int;
        var yr16: Float;
        var var50: LevelMap;
        var var806: Bool;
        var var788: LevelMap;
        var var790: Int;
        var var791: Int;
        var aTarget2: Entity;
        var var820: Bool;
        var var827: Int;
        var var840: Bool;
        var var856: Float;
        var var858: Float;
        var var868: Float;
        var var881: Float;
        var var63: Bool;
        var var66: Bool;
        var var900: Int;
        var var914: Float;
        var var918: Float;
        var var921: Int;
        var pf: Platform;
        var var930: Float;
        var aTarget7: Entity;
        var aTargetCx: Float;
        var var937: Int;
        var cd5: tool.Cooldown;
        var var969: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        for (trap in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41441) : Array<en.LevelTrap>)) {
            if (!Std.is(trap, en.ltrap.Spikes) && !Std.is(trap, en.ltrap.AutoRetractableSpikes) && !Std.is(trap, en.ltrap.RetractableSpikes) && !Std.is(trap, en.ltrap.TriggeredSpikes) && !Std.is(trap, en.ltrap.RetractableSpikesChallenge) || trap.cx != this.cx || trap.cy != this.cy) {
                continue;
            }
            trap.onTouch(this);
        }
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.map;
            }
            var groundY: Int = var19.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            if (super.isUnconscious() || super.moveBlocked()) {
                cd3 = this.cd;
                get2 = cd3.fastCheck.get(1226833920);
                if (get2 != null) {
                    cd3.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd3.fastCheck.remove(get2.k);
                }
            }
            if (this._team == null) {
                e = null;
            } else {
                var99 = this._team;
                e = var99.opponentsIterator.reset(var99);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed) {
                    jumpHit2 = this.jumpHit;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (jumpHit2.isCircle) {
                                if (jumpHit2.relativeTo == null) {
                                    var31 = jumpHit2.x;
                                } else {
                                    relativeTo3 = jumpHit2.relativeTo;
                                    cx3 = relativeTo3.cx;
                                    var31 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var31 += relativeTo3.xr;
                                    var31 *= 24.0;
                                    relativeTo2 = jumpHit2.relativeTo;
                                    var31 += jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var123 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var125 = var123 - e1.radius;
                                widPx2 = jumpHit2.widPx;
                                if (var31 >= var125 - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (jumpHit2.relativeTo == null) {
                                        var136 = jumpHit2.x;
                                    } else {
                                        relativeTo4 = jumpHit2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var143 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = jumpHit2.relativeTo;
                                        var136 = var143 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var154 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var156 = var154 + e1.radius;
                                    widPx3 = jumpHit2.widPx;
                                    var36 = var136 < var156 + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                if (var36) {
                                    if (jumpHit2.relativeTo == null) {
                                        var167 = jumpHit2.y;
                                    } else {
                                        relativeTo6 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = jumpHit2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var183 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = jumpHit2.relativeTo;
                                            var167 = var183 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo9 = jumpHit2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var196 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var167 = var196 - relativeTo9.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var207 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var211 = var207 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var215 = var211 - e1.hei * 0.5;
                                    widPx4 = jumpHit2.widPx;
                                    var38 = var167 >= var215 - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    if (jumpHit2.relativeTo == null) {
                                        var227 = jumpHit2.y;
                                    } else {
                                        relativeTo10 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = jumpHit2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var243 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = jumpHit2.relativeTo;
                                            var227 = var243 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo13 = jumpHit2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var256 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var227 = var256 - relativeTo13.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var267 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var271 = var267 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var275 = var271 + e1.hei * 0.5;
                                    widPx5 = jumpHit2.widPx;
                                    var109 = var227 < var275 + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var109 = false;
                                }
                            } else {
                                if (jumpHit2.relativeTo == null) {
                                    var31 = jumpHit2.x;
                                } else {
                                    relativeTo14 = jumpHit2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    var31 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var31 += relativeTo14.xr;
                                    var31 *= 24.0;
                                    relativeTo15 = jumpHit2.relativeTo;
                                    var31 += jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var303 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var305 = var303 - e1.radius;
                                widPx6 = jumpHit2.widPx;
                                if (var31 >= var305 - jumpHit2.widPx * 0.5) {
                                    if (jumpHit2.relativeTo == null) {
                                        var311 = jumpHit2.x;
                                    } else {
                                        relativeTo16 = jumpHit2.relativeTo;
                                        cx7 = relativeTo16.cx;
                                        cx8 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var318 = (cx8 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = jumpHit2.relativeTo;
                                        var311 = var318 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var329 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var331 = var329 + e1.radius;
                                    widPx7 = jumpHit2.widPx;
                                    var336 = var311 < var331 + jumpHit2.widPx * 0.5;
                                } else {
                                    var336 = false;
                                }
                                if (var336) {
                                    if (jumpHit2.relativeTo == null) {
                                        var338 = jumpHit2.y;
                                    } else {
                                        relativeTo18 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = jumpHit2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var354 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = jumpHit2.relativeTo;
                                            var338 = var354 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo21 = jumpHit2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var367 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var338 = var367 - relativeTo21.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var378 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var382 = var378 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var386 = var382 - e1.hei * 0.5;
                                    heiPx2 = jumpHit2.heiPx;
                                    var391 = var338 >= var386 - jumpHit2.heiPx * 0.5;
                                } else {
                                    var391 = false;
                                }
                                if (var391) {
                                    if (jumpHit2.relativeTo == null) {
                                        var393 = jumpHit2.y;
                                    } else {
                                        relativeTo22 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = jumpHit2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var409 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = jumpHit2.relativeTo;
                                            var393 = var409 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo25 = jumpHit2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var422 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var393 = var422 - relativeTo25.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var433 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var437 = var433 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var441 = var437 + e1.hei * 0.5;
                                    heiPx3 = jumpHit2.heiPx;
                                    var109 = var393 < var441 + jumpHit2.heiPx * 0.5;
                                } else {
                                    var109 = false;
                                }
                            }
                        } else {
                            if (jumpHit2.isCircle) {
                                if (jumpHit2.relativeTo == null) {
                                    var31 = jumpHit2.x;
                                    var450 = var31;
                                } else {
                                    relativeTo26 = jumpHit2.relativeTo;
                                    cx9 = relativeTo26.cx;
                                    var31 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var31 += relativeTo26.xr;
                                    var31 *= 24.0;
                                    relativeTo27 = jumpHit2.relativeTo;
                                    var31 += jumpHit2.x * jumpHit2.relativeTo.dir;
                                    var450 = var31;
                                }
                                if (jumpHit2.relativeTo == null) {
                                    var31 = jumpHit2.y;
                                } else {
                                    relativeTo28 = jumpHit2.relativeTo;
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = jumpHit2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var475 = cy19 + relativeTo29.yr;
                                        relativeTo30 = jumpHit2.relativeTo;
                                        var31 = var475 * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        relativeTo31 = jumpHit2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var489 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var31 = var489 * 24.0 - relativeTo31.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var503 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var509 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var513 = var509 - e1.hei * 0.5;
                                widPx8 = jumpHit2.widPx;
                                var526 = jumpHit2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var528 = var526 + e1.radius;
                                widPx9 = jumpHit2.widPx;
                                var530 = jumpHit2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var109 = (var450 - var503) * (var450 - var503) + (var31 - var513) * (var31 - var513) <= var528 * (var530 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (jumpHit2.relativeTo == null) {
                                    var540 = jumpHit2.x;
                                } else {
                                    relativeTo32 = jumpHit2.relativeTo;
                                    cx10 = relativeTo32.cx;
                                    var31 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var31 += relativeTo32.xr;
                                    var31 *= 24.0;
                                    relativeTo33 = jumpHit2.relativeTo;
                                    var31 += jumpHit2.x * jumpHit2.relativeTo.dir;
                                    var540 = var31;
                                }
                                e1Cx11 = e1.cx;
                                var31 = e1.cx;
                                e1Xr6 = e1.xr;
                                var31 += e1.xr;
                                var31 *= 24.0;
                                widPx10 = jumpHit2.widPx;
                                var556 = var540 - jumpHit2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var31 >= var556 - e1.radius * 0.75) {
                                    if (jumpHit2.relativeTo == null) {
                                        var31 = jumpHit2.x;
                                    } else {
                                        relativeTo34 = jumpHit2.relativeTo;
                                        cx11 = relativeTo34.cx;
                                        cx12 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var567 = cx12 + relativeTo34.xr;
                                        relativeTo35 = jumpHit2.relativeTo;
                                        var31 = var567 * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                    }
                                    e1Cx12 = e1.cx;
                                    e1Cx13 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var579 = e1Cx13 + e1.xr;
                                    widPx11 = jumpHit2.widPx;
                                    var585 = var31 + jumpHit2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var590 = var579 * 24.0 < var585 + e1.radius * 0.75;
                                } else {
                                    var590 = false;
                                }
                                if (var590) {
                                    if (jumpHit2.relativeTo == null) {
                                        var31 = jumpHit2.y;
                                    } else {
                                        relativeTo36 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = jumpHit2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var606 = cy23 + relativeTo37.yr;
                                            relativeTo38 = jumpHit2.relativeTo;
                                            var31 = var606 * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo39 = jumpHit2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var620 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var31 = var620 * 24.0 - relativeTo39.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var634 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var638 = var634 - e1.hei * 0.5;
                                    heiPx4 = jumpHit2.heiPx;
                                    var642 = var31 - jumpHit2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var647 = var638 >= var642 - e1.radius * 0.75;
                                } else {
                                    var647 = false;
                                }
                                if (var647) {
                                    if (jumpHit2.relativeTo == null) {
                                        var31 = jumpHit2.y;
                                    } else {
                                        relativeTo40 = jumpHit2.relativeTo;
                                        if (jumpHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = jumpHit2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var663 = cy27 + relativeTo41.yr;
                                            relativeTo42 = jumpHit2.relativeTo;
                                            var31 = var663 * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                        } else {
                                            relativeTo43 = jumpHit2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var677 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var31 = var677 * 24.0 - relativeTo43.hei * 0.5 + jumpHit2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var691 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var695 = var691 - e1.hei * 0.5;
                                    heiPx5 = jumpHit2.heiPx;
                                    var699 = var31 + jumpHit2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var109 = var695 < var699 + e1.radius * 0.75;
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
                if (var109) {
                    cd4 = this.cd;
                    var709 = e1.__uid;
                    var712 = 1728053248 | (e1.__uid & 2097151);
                    cd2 = this.cd;
                    var31 = this.cd.baseFps;
                    var714 = 2.0 * var31;
                    fastCheck2 = cd4.fastCheck;
                    if (cd4.fastCheck.exists(var712)) {
                        var717 = true;
                    } else {
                        var722 = Math.ffloor(var714 * 1000.0) / 1000.0;
                        fastCheck3 = cd4.fastCheck;
                        get3 = cd4.fastCheck.get(var712);
                        if (get3 == null || !(var722 < get3.frames) || !false) {
                            if (var722 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cdList2 = cast cd4.cdList;
                                    cd4.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd4.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var722;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(var712, var722);
                                    fastCheck4 = cd4.fastCheck;
                                    cd4.fastCheck.set(var712, cdInst);
                                    cd4.cdList.push(cdInst);
                                }
                            }
                        }
                        var717 = false;
                    }
                    var739 = !var717;
                } else {
                    var739 = false;
                }
                if (var739 && !super.moveBlocked()) {
                    oldSkillInfos = super.getOldSkillInfos("jump");
                    power3 = oldSkillInfos.power;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, oldSkillInfos.power, null, e1);
                    if (a.isSuccess()) {
                        dir2 = this.dir;
                        dir3 = this.dir;
                        var31 = 0.6;
                        e1.bump(dir3 * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.stopJumping();
                            super.get_mvWalk().cancelJump();
                            dir4 = this.dir;
                            dir5 = this.dir;
                            var31 = 0.03;
                            e1.bump(dir5 * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var753 = null;
            } else {
                var753 = this._level.map;
            }
            if (var753 != null) {
                if (this._level == null) {
                    var756 = null;
                } else {
                    var756 = this._level.map;
                }
                cx13 = this.cx;
                var761 = this.cy + 1;
                if (cx13 < 0 || cx13 >= var756.wid || var761 < 0 || var761 >= var756.hei || var756.collisions[cx13 + var761 * var756.wid] & 1 != 0) {
                    yr16 = this.yr;
                    if (this._level == null) {
                        var50 = null;
                    } else {
                        var50 = this._level.map;
                    }
                    var31 = var50.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr16 >= var31 && this.dy == 0.0) {
                        var806 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var788 = null;
                            } else {
                                var788 = this._level.map;
                            }
                            var790 = this.cx;
                            var791 = this.cy;
                            var806 = var790 >= 0 && var790 < var788.wid && var791 >= 0 && var791 < var788.hei && var788.collisions[var790 + var791 * var788.wid] & 512 != 0;
                        } else {
                            var806 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var788 = null;
                        } else {
                            var788 = this._level.map;
                        }
                        var790 = this.cx;
                        var791 = this.cy;
                        var806 = var790 >= 0 && var790 < var788.wid && var791 >= 0 && var791 < var788.hei && var788.collisions[var790 + var791 * var788.wid] & 512 != 0;
                    } else {
                        var806 = false;
                    }
                }
            } else {
                var806 = false;
            }
        } else {
            var806 = false;
        }
        if (var806 && !super.isUnconscious()) {
            if (this.affects[23].length <= 0 && this.aTarget != null) {
                aTarget2 = this.aTarget;
                var820 = aTarget2.life > 0 && !aTarget2.destroyed;
            } else {
                var820 = false;
            }
        } else {
            var820 = false;
        }
        if (var820 && Std.is(this.aTarget, en.Hero) && (cast this.aTarget : en.Hero).isChargingSkill()) {
            var aTarget3: Entity = this.aTarget;
            var dir6: Int = this.dir;
            if (aTarget3 == null) {
                var827 = this.dir;
            } else {
                var827 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var840 = dir6 == var827;
        } else {
            var840 = false;
        }
        if (var840 && this.swapSkill.isReady() && !this.cd.fastCheck.exists(1226833920) && !this.cd.fastCheck.exists(-2021654528) && !this.cd.fastCheck.exists(1939865600)) {
            var aTarget4: Entity = this.aTarget;
            if (aTarget4 == null) {
                var856 = 99999.0;
            } else {
                if (aTarget4 == null) {
                    var858 = 99999.0;
                } else {
                    var868 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var881 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                    var858 = var868 * var868 + var881 * var881;
                }
                var856 = Math.sqrt(var858);
            }
            var63 = var856 <= cast(super.getOldSkillInfos("swap").props.triggerDistance, Float);
        } else {
            var63 = false;
        }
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
            if (aTarget6 == null) {
                var900 = this.dir;
            } else {
                var900 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (aTarget5.get_pf() == null) {
                var914 = 0.0;
            } else {
                var918 = aTarget5.cx + aTarget5.xr;
                if (var900 == -1) {
                    var921 = aTarget5.get_pf().left;
                } else {
                    pf = aTarget5.get_pf();
                    var921 = pf.left + pf.wid - 1 + 1;
                }
                var930 = var918 - var921;
                var914 = (var930 < 0.0 ? -var930 : var930);
            }
            if (var914 >= 2.0) {
                this.stopEverything();
                aTarget7 = this.aTarget;
                aTargetCx = this.aTarget.cx;
                if (aTarget7 == null) {
                    var937 = this.dir;
                } else {
                    var937 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                this.swapSkill.prepare(Std.int(aTargetCx + var937 * cast(inf.props.distance, Float)));
                cd5 = this.cd;
                var969 = Math.ffloor(1.2 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd5.fastCheck.get(1939865600);
                if (get4 == null || !(var969 < get4.frames) || !false) {
                    if (var969 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd5.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd5.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var969;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1939865600, var969);
                            cd5.fastCheck.set(1939865600, cdInst2);
                            cd5.cdList.push(cdInst2);
                        }
                    }
                }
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
