// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12219;
class Archer extends en.Mob {
    public static var __eclids: Array<Int> = [57532, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Archer);

    public var swap: OldSkill;
    public var dodge: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Archer {
        var e: en.mob.Archer = new en.mob.Archer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function getKind(): String {
        return "Archer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/skeletonArcher.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/skeletonArcher_n.png", hxd.res.Image) : hxd.res.Image));
    }

    public function getPivotY(): Float {
        return 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, this.getPivotY(), null, true, null, this.getNormalMap());
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.75, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 48.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect((cast 11) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk.dynOnAttackAnim = () -> {
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf.execAnim, null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27349(__ClosureCtx_12219.Ctx(inf, atk, this), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
        this.swap = new OldSkill(inf1.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swap.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swap.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swap.data, Int) * 0.4, 0.0, null);
        this.swap.playReleaseSfx(null, null, false, 0.0, null);
    });
        this.swap.useSoundsFromMob(inf1);
        this.swap.setTimers(inf1.charge, inf1.coolDown, null);
        this.swap.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf2.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump((cast(this.dodge.data, Int) : Int) * 3, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null, false, 0.0, null);
    });
        this.dodge.useSoundsFromMob(inf2);
        this.dodge.setTimers(inf2.charge, inf2.coolDown, null);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var108: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            var var16: LevelMap;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var108 = !(eCx < 0 || eCx >= var16.wid || eCy < 0 || eCy >= var16.hei || var16.collisions[eCx + eCy * var16.wid] & 1 != 0);
        } else {
            var108 = false;
        }
        var var109: Bool;
        var var25: Null<Int>;
        var var2: Entity;
        var var29: Bool;
        if (var108) {
            var109 = false;
            var25 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var29 = false;
            } else {
                var var112: LevelMap;
                if (this._level == null) {
                    var112 = null;
                } else {
                    var112 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var29 = eCx2 < 0 || eCx2 >= var112.wid || eCy2 < 0 || eCy2 >= var112.hei || var112.collisions[eCx2 + eCy2 * var112.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var29) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var153: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var166: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var175: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var188: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var189: Int = var153;
            var var32: Int = var166;
            var var33: Int = var175;
            var var34: Int = var188;
            var var191: LevelMap;
            if (this._level == null) {
                var191 = null;
            } else {
                var191 = this._level.map;
            }
            var var21: LevelMap;
            var var40: Bool;
            if (var153 >= 0 && var153 < var191.wid && var166 >= 0 && var166 < var191.hei) {
                if (var153 < 0 || var153 >= var191.wid || var166 < 0 || var166 >= var191.hei || var191.collisions[var153 + var166 * var191.wid] & 1 != 0 && var191.collisions[var153 + var166 * var191.wid] & 4 == 0) {
                    if (var109) {
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                            if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                                if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                    var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = true;
                }
            } else {
                if (var109) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                        if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                            if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                            } else {
                                var40 = true;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = false;
                }
            }
            var var42: Bool;
            if (!var40) {
                var var277: LevelMap;
                if (this._level == null) {
                    var277 = null;
                } else {
                    var277 = this._level.map;
                }
                var var279: Int;
                var279 = cast(var25, Int);
                var var282: Int;
                var282 = var153 + var166 * var277.wid;
                if (var282 >= var277.fastSpots.length) {
                    var42 = false;
                } else {
                    var var43: SpotFlags;
                    var43 = var277.fastSpots[var282];
                    if (var43 != null) {
                        var var290: Int;
                        if (var279 > 31) {
                            var290 = var43.high;
                        } else {
                            var290 = var43.low;
                        }
                        var42 = var290 & 1 << var279 != 0;
                    } else {
                        var42 = false;
                    }
                }
            } else {
                var42 = true;
            }
            var var406: Bool;
            if (var42) {
                var var296: LevelMap;
                if (this._level == null) {
                    var296 = null;
                } else {
                    var296 = this._level.map;
                }
                var var38: LevelMap;
                var var44: Bool;
                if (var175 >= 0 && var175 < var296.wid && var188 >= 0 && var188 < var296.hei) {
                    if (var175 < 0 || var175 >= var296.wid || var188 < 0 || var188 >= var296.hei || var296.collisions[var175 + var188 * var296.wid] & 1 != 0 && var296.collisions[var175 + var188 * var296.wid] & 4 == 0) {
                        if (var109) {
                            if (this._level == null) {
                                var38 = null;
                            } else {
                                var38 = this._level.map;
                            }
                            if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                                if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                    if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                        var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                } else {
                    if (var109) {
                        if (this._level == null) {
                            var38 = null;
                        } else {
                            var38 = this._level.map;
                        }
                        if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                            if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                    var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                }
                var var45: Bool;
                if (!var44) {
                    var var387: LevelMap;
                    if (this._level == null) {
                        var387 = null;
                    } else {
                        var387 = this._level.map;
                    }
                    var var389: Int;
                    var389 = cast(var25, Int);
                    var var392: Int;
                    var392 = var175 + var188 * var387.wid;
                    if (var392 >= var387.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var397: SpotFlags;
                        var397 = var387.fastSpots[var392];
                        if (var397 != null) {
                            var var401: Int;
                            if (var389 > 31) {
                                var401 = var397.high;
                            } else {
                                var401 = var397.low;
                            }
                            var45 = var401 & 1 << var389 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var406 = !var45;
            } else {
                var406 = true;
            }
            if (var406) {
                return false;
            }
            var var409: Int = var188 - var166;
            var var410: Int = var175 - var153;
            var var412: Int = (var409 < 0 ? -var409 : var409);
            var var414: Int = (var410 < 0 ? -var410 : var410);
            var var415: Bool = var412 > var414;
            if (var412 > var414) {
                var189 = var166;
                var32 = var153;
                var33 = var188;
                var34 = var175;
            }
            if (var33 < var189) {
                var var416: Int;
                var416 = var189;
                var189 = var33;
                var33 = var416;
                var var417: Int;
                var417 = var32;
                var32 = var34;
                var34 = var417;
            }
            var var418: Int = var33 - var189;
            var var419: Int = var34 - var32;
            var var421: Int = Math.floor((var34 - var32 < 0 ? -var419 : var419));
            var var425: Int = Math.floor(var418 / 2.0);
            var var49: Int = var32;
            var var50: Int = (var32 < var34 ? 1 : -1);
            var var426: Bool = true;
            if (var415) {
                var var52: Int;
                var52 = var33 + 1;
                for (var427 in var189...var52) {
                    var var429: LevelMap;
                    if (var2._level == null) {
                        var429 = null;
                    } else {
                        var429 = var2._level.map;
                    }
                    var var462: LevelMap;
                    var var58: Bool;
                    if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                        var var448: Bool;
                        if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                            var wid2: Int;
                            wid2 = var429.wid;
                            var448 = var429.collisions[var49 + var427 * var429.wid] & 1 != 0;
                        } else {
                            var448 = true;
                        }
                        if (var448) {
                            var wid3: Int;
                            wid3 = var429.wid;
                            if (var429.collisions[var49 + var427 * var429.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var462 = null;
                                    } else {
                                        var462 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                        if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            var58 = true;
                        }
                    } else {
                        if (var109) {
                            if (var2._level == null) {
                                var462 = null;
                            } else {
                                var462 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = false;
                        }
                    }
                    var var60: Bool;
                    if (!var58) {
                        var var516: LevelMap;
                        if (var2._level == null) {
                            var516 = null;
                        } else {
                            var516 = var2._level.map;
                        }
                        var var518: Int;
                        var518 = cast(var25, Int);
                        var wid4: Int;
                        wid4 = var516.wid;
                        var var521: Int;
                        var521 = var49 + var427 * var516.wid;
                        if (var521 >= var516.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var526: SpotFlags;
                            var526 = var516.fastSpots[var521];
                            if (var526 != null) {
                                var var530: Int;
                                if (var518 > 31) {
                                    var530 = var526.high;
                                } else {
                                    var530 = var526.low;
                                }
                                var60 = var530 & 1 << var518 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var426 = false;
                        break;
                    }
                    var var536: Int;
                    var536 = var425 - var421;
                    var425 = var536;
                    if (var536 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            } else {
                var var542: Int;
                var542 = var33 + 1;
                for (var543 in var189...var542) {
                    var var545: LevelMap;
                    if (var2._level == null) {
                        var545 = null;
                    } else {
                        var545 = var2._level.map;
                    }
                    var var581: LevelMap;
                    var var636: Bool;
                    if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                        var var567: Bool;
                        if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                            var wid5: Int;
                            wid5 = var545.wid;
                            var567 = var545.collisions[var543 + var49 * var545.wid] & 1 != 0;
                        } else {
                            var567 = true;
                        }
                        if (var567) {
                            var wid6: Int;
                            wid6 = var545.wid;
                            if (var545.collisions[var543 + var49 * var545.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = var2._level.map;
                                    }
                                    if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                        if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                            if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                                var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                            } else {
                                                var636 = true;
                                            }
                                        } else {
                                            var636 = false;
                                        }
                                    } else {
                                        var636 = false;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = true;
                            }
                        } else {
                            var636 = true;
                        }
                    } else {
                        if (var109) {
                            if (var2._level == null) {
                                var581 = null;
                            } else {
                                var581 = var2._level.map;
                            }
                            if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                    if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                        var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                    } else {
                                        var636 = true;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = false;
                            }
                        } else {
                            var636 = false;
                        }
                    }
                    var var646: Bool;
                    if (!var636) {
                        var var638: LevelMap;
                        if (var2._level == null) {
                            var638 = null;
                        } else {
                            var638 = var2._level.map;
                        }
                        var var640: Int;
                        var640 = cast(var25, Int);
                        var wid7: Int;
                        wid7 = var638.wid;
                        var var643: Int;
                        var643 = var543 + var49 * var638.wid;
                        if (var643 >= var638.fastSpots.length) {
                            var646 = false;
                        } else {
                            var var649: SpotFlags;
                            var649 = var638.fastSpots[var643];
                            if (var649 != null) {
                                var var653: Int;
                                if (var640 > 31) {
                                    var653 = var649.high;
                                } else {
                                    var653 = var649.low;
                                }
                                var646 = var653 & 1 << var640 != 0;
                            } else {
                                var646 = false;
                            }
                        }
                    } else {
                        var646 = true;
                    }
                    if (!var646) {
                        var426 = false;
                        break;
                    }
                    var var659: Int;
                    var659 = var425 - var421;
                    var425 = var659;
                    if (var659 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            }
            return var426;
        }
        var var663: Int = var153;
        var var664: Int = var166;
        var var665: Int = var175;
        var var666: Int = var188;
        var var61: ((Int, Int) -> Bool);
        if (var109) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var671: Int;
        var var673: Int;
        if (var61(var153, var166) && var61(var175, var188)) {
            var var670: Int = var188 - var166;
            var671 = var175 - var153;
            var673 = (var670 < 0 ? -var670 : var670);
        } else {
            return false;
        }
        var var675: Int = (var671 < 0 ? -var671 : var671);
        var var676: Bool = var673 > var675;
        if (var673 > var675) {
            var663 = var166;
            var664 = var153;
            var665 = var188;
            var666 = var175;
        }
        if (var665 < var663) {
            var var677: Int = var663;
            var663 = var665;
            var665 = var677;
            var var678: Int = var664;
            var664 = var666;
            var666 = var678;
        }
        var var679: Int = var665 - var663;
        var var680: Int = var666 - var664;
        var var684: Int = Math.floor((var666 - var664 < 0 ? -var680 : var680));
        var var688: Int = Math.floor(var679 / 2.0);
        var var689: Int = var664;
        var var690: Int = (var664 < var666 ? 1 : -1);
        var var691: Bool = true;
        if (var676) {
            var var694: Int = var665 + 1;
            for (var695 in var663...var694) {
                if (!var61(var689, var695)) {
                    var691 = false;
                    break;
                }
                var var698: Int;
                var698 = var688 - var684;
                var688 = var698;
                if (var698 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        } else {
            var var704: Int = var665 + 1;
            for (var705 in var663...var704) {
                if (!var61(var705, var689)) {
                    var691 = false;
                    break;
                }
                var var708: Int;
                var708 = var688 - var684;
                var688 = var708;
                if (var708 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        }
        return var691;
    }

    public override function behaviourAi(): Void {
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                var var55: LevelMap;
                if (this._level == null) {
                    var55 = null;
                } else {
                    var55 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var57: Int;
                var57 = this.cy + 1;
                var var80: LevelMap;
                var var82: Int;
                var var83: Int;
                if (cx2 < 0 || cx2 >= var55.wid || var57 < 0 || var57 >= var55.hei || var55.collisions[cx2 + var57 * var55.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var80 = null;
                            } else {
                                var80 = this._level.map;
                            }
                            var82 = this.cx;
                            var83 = this.cy;
                            var19 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var80 = null;
                        } else {
                            var80 = this._level.map;
                        }
                        var82 = this.cx;
                        var83 = this.cy;
                        var19 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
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
            var d: Float = (cast 11) * 0.75;
            var aTarget3: Entity = this.aTarget;
            var var102: Float;
            if (aTarget3 == null) {
                var102 = 99999.0;
            } else {
                var var103: Float;
                if (aTarget3 == null) {
                    var103 = 99999.0;
                } else {
                    var var110: Float;
                    var110 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var var123: Float;
                    var123 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var103 = var110 * var110 + var123 * var123;
                }
                var102 = Math.sqrt(var103);
            }
            if ((cast 11) * 0.75 >= var102) {
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var var134: Int;
                    if (aTarget4 == null) {
                        var134 = this.dir;
                    } else {
                        var134 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var var148: Float;
                    if (super.get_pf() == null) {
                        var148 = 0.0;
                    } else {
                        var var152: Float;
                        var152 = this.cx + this.xr;
                        var var156: Int;
                        if (-var134 == -1) {
                            var156 = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            var156 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var var165: Float;
                        var165 = var152 - var156;
                        var148 = (var165 < 0.0 ? -var165 : var165);
                    }
                    if (var148 >= 2.0 && !this.cd._hasSetF(-2120220672, 0.6 * this.cd.baseFps, false)) {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var dodge2: OldSkill;
                        dodge2 = this.dodge;
                        var var196: Int;
                        if (aTarget2 == null) {
                            var196 = this.dir;
                        } else {
                            var196 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        dodge2.prepare(-var196);
                    } else {
                        var var254: Bool;
                        if (this.swap.isReady() && super.get_pf() != null && super.get_pf().wid >= 6) {
                            var aTarget5: Entity;
                            aTarget5 = this.aTarget;
                            var var218: Int;
                            if (aTarget5 == null) {
                                var218 = this.dir;
                            } else {
                                var218 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var var233: Float;
                            if (super.get_pf() == null) {
                                var233 = 0.0;
                            } else {
                                var var237: Float;
                                var237 = this.cx + this.xr;
                                var var241: Int;
                                if (-var218 == -1) {
                                    var241 = super.get_pf().left;
                                } else {
                                    var pf3: Platform;
                                    pf3 = super.get_pf();
                                    var241 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var var250: Float;
                                var250 = var237 - var241;
                                var233 = (var250 < 0.0 ? -var250 : var250);
                            }
                            var254 = var233 < 2.0;
                        } else {
                            var254 = false;
                        }
                        var var48: Bool;
                        if (var254) {
                            var aTarget6: Entity;
                            aTarget6 = this.aTarget;
                            var var257: Float;
                            if (aTarget6 == null) {
                                var257 = 99999.0;
                            } else {
                                var var259: Float;
                                if (aTarget6 == null) {
                                    var259 = 99999.0;
                                } else {
                                    var var269: Float;
                                    var269 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                    var var282: Float;
                                    var282 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                    var259 = var269 * var269 + var282 * var282;
                                }
                                var257 = Math.sqrt(var259);
                            }
                            var48 = var257 <= 3.0;
                        } else {
                            var48 = false;
                        }
                        if (var48 && !this.cd._hasSetF(-2118123520, 3.5 * this.cd.baseFps, false) && !super.moveBlocked()) {
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
                            var swap2: OldSkill;
                            swap2 = this.swap;
                            var var325: Int;
                            if (aTarget7 == null) {
                                var325 = this.dir;
                            } else {
                                var325 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            swap2.prepare(var325);
                        } else {
                            this.move.stop();
                        }
                    }
                }
            } else {
                var aTarget8: Entity;
                aTarget8 = this.aTarget;
                var var342: Float;
                if (aTarget8 == null) {
                    var342 = 99999.0;
                } else {
                    var var344: Float;
                    if (aTarget8 == null) {
                        var344 = 99999.0;
                    } else {
                        var var354: Float;
                        var354 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                        var var369: Float;
                        var369 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                        var344 = var354 * var354 + var369 * var369;
                    }
                    var342 = Math.sqrt(var344);
                }
                if ((cast 11) < var342) {
                    var aTarget9: Entity;
                    aTarget9 = this.aTarget;
                    var var377: Int;
                    if (aTarget9 == null) {
                        var377 = this.dir;
                    } else {
                        var377 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var var392: Float;
                    if (super.get_pf() == null) {
                        var392 = 0.0;
                    } else {
                        var var396: Float;
                        var396 = this.cx + this.xr;
                        var var399: Int;
                        if (var377 == -1) {
                            var399 = super.get_pf().left;
                        } else {
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            var399 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var var408: Float;
                        var408 = var396 - var399;
                        var392 = (var408 < 0.0 ? -var408 : var408);
                    }
                    if (var392 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        var move2: tool.AutoMove;
                        move2 = this.move;
                        var pf5: Platform;
                        pf5 = super.get_pf();
                        var aTarget10: Entity;
                        aTarget10 = this.aTarget;
                        var var423: Int;
                        if (aTarget10 == null) {
                            var423 = this.dir;
                        } else {
                            var423 = ((aTarget10.cx + aTarget10.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var437: Int;
                        if (var423 == -1) {
                            var437 = pf5.left;
                        } else {
                            var437 = pf5.left + pf5.wid - 1;
                        }
                        var pf: Platform;
                        pf = super.get_pf();
                        move2.goto(var437, pf.walkY);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Archer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Archer.__clid;
    }

    public static function __anon_27349(inf: __ClosureCtx_12219, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12219.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_12219.Ctx(__param, _, _): __param; }).power, null);
        a.onHit = function(atk: Entity, this_: Entity) {
        var this_Cd: tool.Cooldown = this_.cd;
        var var20: Int = 1690304512 | ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).__uid & 2097151);
        this_Cd._setF(var20, this_.cd.baseFps, false);
    };
        var ang: Float = ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).dir == 1 ? 0.0 : 3.14);
        var var40: Int = ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).elite ? 2 : 1);
        for (i in 0...var40) {
            var var41: Null<Float>;
            var41 = 0.5;
            if (var41 == null) {
                var41 = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }), a, ang, var41, "smallArrow");
            b.init();
            var var45: Float;
            var45 = i * 22;
            var var53: Float;
            if ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).elite) {
                var53 = 8.0 * (1.0 + ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).sprScaleY - 1.0) * 4.0);
            } else {
                var53 = 0.0;
            }
            var diffHeight: Float;
            diffHeight = var45 - var53;
            var bCx: Int;
            bCx = b.cx;
            var bCx2: Float;
            bCx2 = b.cx;
            var bXr: Float;
            bXr = b.xr;
            var var57: Float;
            var57 = bCx2 + b.xr;
            var bCy: Int;
            bCy = b.cy;
            var bCy2: Float;
            bCy2 = b.cy;
            var bYr: Float;
            bYr = b.yr;
            var var63: Float;
            var63 = bCy2 + b.yr;
            var bHei: Float;
            bHei = b.hei;
            b.setPosPixel(var57 * 24.0, var63 * 24.0 - b.hei * 0.5 + diffHeight);
            var var71: en.mob.Archer;
            var71 = (switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; });
            var var31: pr.Level;
            var31 = var71._level;
            var fx2: Fx;
            fx2 = var71._level.fx;
            var bCx3: Int;
            bCx3 = b.cx;
            var bCx4: Float;
            bCx4 = b.cx;
            var bXr2: Float;
            bXr2 = b.xr;
            var var76: Float;
            var76 = bCx4 + b.xr;
            var bCy3: Int;
            bCy3 = b.cy;
            var bCy4: Float;
            bCy4 = b.cy;
            var bYr2: Float;
            bYr2 = b.yr;
            var var82: Float;
            var82 = bCy4 + b.yr;
            var bHei2: Float;
            bHei2 = b.hei;
            var var87: Float;
            var87 = b.hei * 0.5;
            var var89: en.mob.Archer;
            var89 = (switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; });
            var dir2: Int;
            dir2 = var89.dir;
            fx2.playAnimOld("shot", var76 * 24.0, var82 * 24.0 - var87, var89.dir, null, null, null);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.canHit = (atk) -> !atk.cd.fastCheck.exists(1690304512 | ((switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).__uid & 2097151));
            var var103: en.mob.Archer;
            var103 = (switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; });
            var var104: pr.Level;
            var104 = var103._level;
            var fx3: Fx;
            fx3 = var103._level.fx;
            var shootX: Float;
            shootX = (switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).get_shootX();
            var shootY: Float;
            shootY = (switch (inf) { case __ClosureCtx_12219.Ctx(_, _, __param): __param; }).get_shootY();
            var bBdy: Float;
            bBdy = b.bdy;
            var var112: Float;
            var112 = b.dy + b.bdy;
            var bBdx: Float;
            bBdx = b.bdx;
            fx3.shoot(shootX, shootY, Math.atan2(var112, b.dx + b.bdx), 16711680);
        }
    }
}
