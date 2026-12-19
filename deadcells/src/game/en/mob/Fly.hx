// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12648;
class Fly extends en.Mob {
    public static var __eclids: Array<Int> = [12691, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Fly);

    public var attach: tool.FPoint;
    public var wander: tool.FPoint;
    public var flee: OldSkill;
    public var side: Int;
    public var scale: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Fly", dmgTier, lifeTier);
        super.setPosCase(x, y, null, null);
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        this.baseWeight = 1.0;
        this.frict = 0.92;
        this.circularRepel = 0.02;
        this.wander = new tool.FPoint(0.0, 0.0);
        this.side = 0;
        this.scale = 0.75 + Math.random() * 0.25;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Fly {
        var e: en.mob.Fly = new en.mob.Fly(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/macFly.atlas");
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return Std.is(e, en.mob.Fly);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "fly", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/macFly_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fly", 0, 0.5, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(559939584);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.2;
        }
        this.move.stop();
        var var34: en.mob.Fly = this;
        var34.dx *= 0.1;
        var var37: en.mob.Fly = this;
        var37.dy *= 0.1;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void { __anon_27654(__ClosureCtx_12648.Ctx(atk, this)); };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf1.id, this, this.onFlee);
        this.flee.setTimers(inf1.charge, inf1.coolDown, null);
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.2;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(559939584, (1.2 + Math.random() * 1.0000000000000002) * this.cd.baseFps, false);
        super.cancelVelocities();
        var aTarget2: Entity = this.aTarget;
        var var42: Float;
        if (aTarget2 == null) {
            var42 = 0.0;
        } else {
            var42 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var a: Float = 3.14 + var42 + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        var s: Float = 0.25 + Math.random() * 0.15000000000000002;
        super.bump(Math.cos(a) * s, Math.sin(a) * s, null);
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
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
        var var12: Bool;
        var var13: Null<Int>;
        var var2: Entity;
        var var20: Bool;
        if (var3 < (cast 15) * 0.6) {
            var12 = false;
            var13 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var20 = false;
            } else {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var20 = eCx < 0 || eCx >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[eCx + eCy * var17.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var20) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var125: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var138: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var147: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var160: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var13 != null) {
            var var161: Int = var125;
            var var30: Int = var138;
            var var31: Int = var147;
            var var32: Int = var160;
            var var163: LevelMap;
            if (this._level == null) {
                var163 = null;
            } else {
                var163 = this._level.map;
            }
            var var23: LevelMap;
            var var38: Bool;
            if (var125 >= 0 && var125 < var163.wid && var138 >= 0 && var138 < var163.hei) {
                if (var125 < 0 || var125 >= var163.wid || var138 < 0 || var138 >= var163.hei || var163.collisions[var125 + var138 * var163.wid] & 1 != 0 && var163.collisions[var125 + var138 * var163.wid] & 4 == 0) {
                    if (var12) {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                            if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                                if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
                if (var12) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                        if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                            if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
            var var41: Bool;
            if (!var38) {
                var var249: LevelMap;
                if (this._level == null) {
                    var249 = null;
                } else {
                    var249 = this._level.map;
                }
                var var251: Int;
                var251 = cast(var13, Int);
                var var254: Int;
                var254 = var125 + var138 * var249.wid;
                if (var254 >= var249.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var249.fastSpots[var254];
                    if (var42 != null) {
                        var var259: Int;
                        if (var251 > 31) {
                            var259 = var42.high;
                        } else {
                            var259 = var42.low;
                        }
                        var41 = var259 & 1 << var251 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = true;
            }
            var var375: Bool;
            if (var41) {
                var var265: LevelMap;
                if (this._level == null) {
                    var265 = null;
                } else {
                    var265 = this._level.map;
                }
                var var36: LevelMap;
                var var44: Bool;
                if (var147 >= 0 && var147 < var265.wid && var160 >= 0 && var160 < var265.hei) {
                    if (var147 < 0 || var147 >= var265.wid || var160 < 0 || var160 >= var265.hei || var265.collisions[var147 + var160 * var265.wid] & 1 != 0 && var265.collisions[var147 + var160 * var265.wid] & 4 == 0) {
                        if (var12) {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                                if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                    if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                        var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                    if (var12) {
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                            if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                    var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                    var var356: LevelMap;
                    if (this._level == null) {
                        var356 = null;
                    } else {
                        var356 = this._level.map;
                    }
                    var var358: Int;
                    var358 = cast(var13, Int);
                    var var361: Int;
                    var361 = var147 + var160 * var356.wid;
                    if (var361 >= var356.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var366: SpotFlags;
                        var366 = var356.fastSpots[var361];
                        if (var366 != null) {
                            var var370: Int;
                            if (var358 > 31) {
                                var370 = var366.high;
                            } else {
                                var370 = var366.low;
                            }
                            var45 = var370 & 1 << var358 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var375 = !var45;
            } else {
                var375 = true;
            }
            if (var375) {
                return false;
            }
            var var378: Int = var160 - var138;
            var var379: Int = var147 - var125;
            var var381: Int = (var378 < 0 ? -var378 : var378);
            var var383: Int = (var379 < 0 ? -var379 : var379);
            var var384: Bool = var381 > var383;
            if (var381 > var383) {
                var161 = var138;
                var30 = var125;
                var31 = var160;
                var32 = var147;
            }
            if (var31 < var161) {
                var var385: Int;
                var385 = var161;
                var161 = var31;
                var31 = var385;
                var var386: Int;
                var386 = var30;
                var30 = var32;
                var32 = var386;
            }
            var var387: Int = var31 - var161;
            var var388: Int = var32 - var30;
            var var390: Int = Math.floor((var32 - var30 < 0 ? -var388 : var388));
            var var394: Int = Math.floor(var387 / 2.0);
            var var49: Int = var30;
            var var50: Int = (var30 < var32 ? 1 : -1);
            var var395: Bool = true;
            if (var384) {
                var var52: Int;
                var52 = var31 + 1;
                for (var396 in var161...var52) {
                    var var398: LevelMap;
                    if (var2._level == null) {
                        var398 = null;
                    } else {
                        var398 = var2._level.map;
                    }
                    var var431: LevelMap;
                    var var58: Bool;
                    if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                        var var417: Bool;
                        if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                            var wid2: Int;
                            wid2 = var398.wid;
                            var417 = var398.collisions[var49 + var396 * var398.wid] & 1 != 0;
                        } else {
                            var417 = true;
                        }
                        if (var417) {
                            var wid3: Int;
                            wid3 = var398.wid;
                            if (var398.collisions[var49 + var396 * var398.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var431 = null;
                                    } else {
                                        var431 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                        if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                        if (var12) {
                            if (var2._level == null) {
                                var431 = null;
                            } else {
                                var431 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                        var var485: LevelMap;
                        if (var2._level == null) {
                            var485 = null;
                        } else {
                            var485 = var2._level.map;
                        }
                        var var487: Int;
                        var487 = cast(var13, Int);
                        var wid4: Int;
                        wid4 = var485.wid;
                        var var490: Int;
                        var490 = var49 + var396 * var485.wid;
                        if (var490 >= var485.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var495: SpotFlags;
                            var495 = var485.fastSpots[var490];
                            if (var495 != null) {
                                var var499: Int;
                                if (var487 > 31) {
                                    var499 = var495.high;
                                } else {
                                    var499 = var495.low;
                                }
                                var60 = var499 & 1 << var487 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var395 = false;
                        break;
                    }
                    var var505: Int;
                    var505 = var394 - var390;
                    var394 = var505;
                    if (var505 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            } else {
                var var511: Int;
                var511 = var31 + 1;
                for (var512 in var161...var511) {
                    var var514: LevelMap;
                    if (var2._level == null) {
                        var514 = null;
                    } else {
                        var514 = var2._level.map;
                    }
                    var var550: LevelMap;
                    var var605: Bool;
                    if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                        var var536: Bool;
                        if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                            var wid5: Int;
                            wid5 = var514.wid;
                            var536 = var514.collisions[var512 + var49 * var514.wid] & 1 != 0;
                        } else {
                            var536 = true;
                        }
                        if (var536) {
                            var wid6: Int;
                            wid6 = var514.wid;
                            if (var514.collisions[var512 + var49 * var514.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var550 = null;
                                    } else {
                                        var550 = var2._level.map;
                                    }
                                    if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                        if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                            if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                                var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                            } else {
                                                var605 = true;
                                            }
                                        } else {
                                            var605 = false;
                                        }
                                    } else {
                                        var605 = false;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = true;
                            }
                        } else {
                            var605 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var550 = null;
                            } else {
                                var550 = var2._level.map;
                            }
                            if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                    if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                        var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                    } else {
                                        var605 = true;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = false;
                            }
                        } else {
                            var605 = false;
                        }
                    }
                    var var615: Bool;
                    if (!var605) {
                        var var607: LevelMap;
                        if (var2._level == null) {
                            var607 = null;
                        } else {
                            var607 = var2._level.map;
                        }
                        var var609: Int;
                        var609 = cast(var13, Int);
                        var wid7: Int;
                        wid7 = var607.wid;
                        var var612: Int;
                        var612 = var512 + var49 * var607.wid;
                        if (var612 >= var607.fastSpots.length) {
                            var615 = false;
                        } else {
                            var var618: SpotFlags;
                            var618 = var607.fastSpots[var612];
                            if (var618 != null) {
                                var var622: Int;
                                if (var609 > 31) {
                                    var622 = var618.high;
                                } else {
                                    var622 = var618.low;
                                }
                                var615 = var622 & 1 << var609 != 0;
                            } else {
                                var615 = false;
                            }
                        }
                    } else {
                        var615 = true;
                    }
                    if (!var615) {
                        var395 = false;
                        break;
                    }
                    var var628: Int;
                    var628 = var394 - var390;
                    var394 = var628;
                    if (var628 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            }
            return var395;
        }
        var var632: Int = var125;
        var var633: Int = var138;
        var var634: Int = var147;
        var var635: Int = var160;
        var var61: ((Int, Int) -> Bool);
        if (var12) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var640: Int;
        var var642: Int;
        if (var61(var125, var138) && var61(var147, var160)) {
            var var639: Int = var160 - var138;
            var640 = var147 - var125;
            var642 = (var639 < 0 ? -var639 : var639);
        } else {
            return false;
        }
        var var644: Int = (var640 < 0 ? -var640 : var640);
        var var645: Bool = var642 > var644;
        if (var642 > var644) {
            var632 = var138;
            var633 = var125;
            var634 = var160;
            var635 = var147;
        }
        if (var634 < var632) {
            var var646: Int = var632;
            var632 = var634;
            var634 = var646;
            var var647: Int = var633;
            var633 = var635;
            var635 = var647;
        }
        var var648: Int = var634 - var632;
        var var649: Int = var635 - var633;
        var var653: Int = Math.floor((var635 - var633 < 0 ? -var649 : var649));
        var var657: Int = Math.floor(var648 / 2.0);
        var var658: Int = var633;
        var var659: Int = (var633 < var635 ? 1 : -1);
        var var660: Bool = true;
        if (var645) {
            var var663: Int = var634 + 1;
            for (var664 in var632...var663) {
                if (!var61(var658, var664)) {
                    var660 = false;
                    break;
                }
                var var667: Int;
                var667 = var657 - var653;
                var657 = var667;
                if (var667 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        } else {
            var var673: Int = var634 + 1;
            for (var674 in var632...var673) {
                if (!var61(var674, var658)) {
                    var660 = false;
                    break;
                }
                var var677: Int;
                var677 = var657 - var653;
                var657 = var677;
                if (var677 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        }
        return var660;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var y2: Float = spr2.y;
        var random2: Float = Math.random();
        spr2.posChanged = true;
        spr2.y = y2 - random2;
        if (this.cd.fastCheck.exists(377487360)) {
            this._level.fx.tailLine(this, 5075891, 1.0, 2.0, null);
        }
        if (this.aTarget != null && !super.hasSkillCharging()) {
            if (this.cd.fastCheck.exists(559939584)) {
                this._level.fx.tailLine(this, 5075891, 0.5, 1.0, null);
            } else {
                this._level.fx.tailLine(this, 16711680, 0.5, 1.0, null);
            }
        }
    }

    public override function onAttackTargetChange(old: Entity): Void {
        var var14: Float;
        var var39: Float;
        var var52: Float;
        var var21: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    if (e == null) {
                        var14 = 99999.0;
                    } else {
                        var39 = this.cx + this.xr - (e.cx + e.xr);
                        var52 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var14 = var39 * var39 + var52 * var52;
                    }
                    var21 = var14 <= 4.0;
                } else {
                    var21 = false;
                }
                if (var21) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function tryToFlee(): Bool {
        if (this.flee.isReady() && !super.isUnconscious() && !super.moveBlocked() && Math.random() < cast(super.getOldSkillInfos("flee").props.chance, Float)) {
            super.interruptSkills();
            super.unlockAi();
            this.flee.prepare(null);
            return true;
        }
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null) {
                (cast e : en.mob.Fly).tryToFlee();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null && Std.random(100) < 25) {
                (cast e : en.mob.Fly).tryToFlee();
            }
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function behaviourAi(): Void {
        if (super.hasSkillCharging()) {
            this.dx *= 0.3;
            this.dy *= 0.3;
            return;
        }
        var var15: Bool;
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero)) {
            var aTarget2: en.Hero = (cast this.aTarget : en.Hero);
            if (en.Hero.MAX_NEARBY_DIST < 5) {
                throw 'Cannot count nearby mobs at dist ${5} (max=${en.Hero.MAX_NEARBY_DIST})';
            }
            var15 = aTarget2.nearbyMobCounts[5] > 2;
        } else {
            var15 = false;
        }
        if (var15 && !this.cd.fastCheck.exists(648019968)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(648019968, (1.0 + Math.random() * 0.5) * this.cd.baseFps, false);
            if (Std.random(100) < 40) {
                this.tryToFlee();
            }
        }
        var a: Float;
        var d: Float;
        if (this.aTarget != null) {
            if (super.lookAtDelayed(this.aTarget)) {
                if (this.cd.fastCheck.exists(559939584)) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var var105: Float;
                    if (aTarget5 == null) {
                        var105 = 0.0;
                    } else {
                        var105 = Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    }
                    a = 3.14 + var105 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    d = (4.0 + Math.random() * 2.0) * 24.0;
                    var moveSpeedMul: Float;
                    moveSpeedMul = super.getMoveSpeedMul();
                    super.get_mvFly().speed = 0.6 * moveSpeedMul;
                    var move2: tool.AutoMove;
                    move2 = this.move;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var167: Float;
                    var167 = (aTarget3.cx + aTarget3.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    move2.gotoPixel(var167, (aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5 + Math.sin(a) * d);
                } else {
                    if (!this.cd.fastCheck.exists(650117120)) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3._setF(650117120, (2.0 + Math.random()) * this.cd.baseFps, false);
                        this.side = Std.random(2) * 2 - 1;
                    }
                    super.get_mvFly().speed = super.getMoveSpeedMul();
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    this.move.gotoPixel((aTarget6.cx + aTarget6.xr) * 24.0 + this.side * 25, (aTarget7.cy + aTarget7.yr) * 24.0 - (20.0 + Math.random() * 10.0));
                }
            }
        } else {
            if (this.attach == null) {
                this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._unsetK(645922816);
            }
            if (!this.cd.fastCheck.exists(645922816)) {
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                cd5._setF(645922816, (1.5 + Math.random() * 1.5) * this.cd.baseFps, false);
                a = Math.random() * 6.28;
                d = 2.0 + Math.random() * 18.0;
                var wander2: tool.FPoint;
                wander2 = this.wander;
                var var325: Float;
                var325 = this.attach.x + Math.cos(a) * d;
                var var330: Float;
                var330 = this.attach.y + Math.sin(a) * d;
                wander2.x = var325;
                wander2.y = var330;
                super.setDirDelayed(((this.cx + this.xr) * 24.0 < this.wander.x ? 1 : -1));
            }
            var moveSpeedMul2: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = 0.3 * moveSpeedMul2;
            this.move.gotoPixel(this.wander.x, this.wander.y);
            this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flyRadius: Int = 24;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12691) : Array<en.mob.Fly>)) {
            var var20: Bool;
            if (e != this && !e.destroyed) {
                var var13: Float;
                if (e == null) {
                    var13 = 99999.0;
                } else {
                    var var30: Float;
                    var30 = this.cx + this.xr - (e.cx + e.xr);
                    var var43: Float;
                    var43 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var13 = var30 * var30 + var43 * var43;
                }
                var20 = var13 <= 36.0;
            } else {
                var20 = false;
            }
            if (var20) {
                var d: Float;
                if (e == null) {
                    d = 99999.0;
                } else {
                    var var54: Float;
                    var54 = (this.cx + this.xr) * 24.0;
                    var var64: Float;
                    var64 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var70: Float;
                    var70 = (e.cx + e.xr) * 24.0;
                    var var80: Float;
                    var80 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (var54 - var70) * (var54 - var70) + (var64 - var80) * (var64 - var80);
                }
                var r: Int;
                r = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float;
                    a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float;
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Fly.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Fly.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.attach);
        __ctx.addKnownRef(this.wander);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("attach");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("wander");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Fly.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.attach = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        this.wander = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
    }

    public static function __anon_27654(atk: __ClosureCtx_12648): Void {
        (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).xr) * 24.0 + (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).dir * 25, ((switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).dir, 0.35, (switch (atk) { case __ClosureCtx_12648.Ctx(__param, _): __param; }).getCastSpeed(), null);
        var anim: AnimManager = (switch (atk) { case __ClosureCtx_12648.Ctx(_, __param): __param; }).spr.get_anim();
        anim.play("atk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        (switch (atk) { case __ClosureCtx_12648.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
