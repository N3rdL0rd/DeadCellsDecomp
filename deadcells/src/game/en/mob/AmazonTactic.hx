// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_12071;
import tool.Cooldown.__ClosureCtx_12108;
import tool.Cooldown.__ClosureCtx_12121;
import tool.Cooldown.__ClosureCtx_12125;
import tool.Cooldown.__ClosureCtx_12139;
import tool.Cooldown.__ClosureCtx_12151;
import tool.Cooldown.__ClosureCtx_6337;
class AmazonTactic extends en.mob.AmazonBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AmazonTactic);
    public static var __eclids: Array<Int> = [52880, 31269, 32068, 38538];

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleportPhase: Bool;
    public var forcedTp: Bool;
    public var currentSpot: tool.CPoint;
    public var curTarget: tool.CPoint;
    public var curTargetEntity: Entity;
    public var spawnSpots: Array<tool.CPoint>;
    public var tryToPreventDeathBool: Bool;
    public var startHolding: Bool;
    public var airShoot: Bool;
    public var airShootIsDownAnim: Bool;
    public var curTargetIsHero: Bool;
    public var needResetFromPos: Bool;
    public var nextIsTpOnTopOfHero: Bool;
    public var angle: Float;
    public var shootStarsFx: Array<HParticle>;
    public var targetedShootWidth: Float;
    public var curTargetedShootX: Float;
    public var curTargetedShootY: Float;
    public var curTargetedShootAngle: Float;
    public var amazonTargetFxBig: HParticle;
    public var amazonTargetFxMedium: HParticle;
    public var amazonTargetFxLittle: HParticle;
    public var amazonTargetMediumScale: Float;
    public var amazonTargetMediumAlpha: Float;
    public var amazonTargetMediumDist: Int;
    public var amazonTargetLittleScale: Float;
    public var amazonTargetLittleAlpha: Float;
    public var amazonTargetLittleDist: Int;
    public var amazonTargetedShootArrowFx: HParticle;
    public var airShootTargetX: Float;
    public var airShootTargetY: Float;
    public var amazonAirShootArrowFx: HParticle;
    public var secondBossFightPotionTaken: Bool;
    public var dirOnShootChargeStart: Int;
    public var isChargingTargetedShoot: Bool;
    public var targetedShootRowCounter: Int;
    public var targetedShootMaxRow: Int;
    public var acrossBossRoomAirShootChance: Float;
    public var acrossBossRoomAirShootVertical: Bool;
    public var acrossBossRoomAirShootStartSpot: Marker;
    public var acrossBossRoomAirShootTargetSpot: Marker;
    public var acrossBossRoomAirShootForced: Bool;
    public var acrossBossRoomAirShootForcedFromTp: Bool;
    public var acrossBossRoomAirShootPlayed: Bool;
    public var telejumping: Bool;
    public var bossRoomHitBeforeJump: Int;
    public var bossRoomHitCount: Int;
    public var bossRoomJumpAway: Bool;
    public var tacticBossRushModifiers: { var airShootArrowCount: Int; var shootChargeMultiplier: Float; var shootChargeTriggerDelay: Float; };
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        this.bossRoomJumpAway = false;
        this.bossRoomHitCount = 0;
        this.bossRoomHitBeforeJump = 0;
        this.telejumping = false;
        this.acrossBossRoomAirShootPlayed = false;
        this.acrossBossRoomAirShootForcedFromTp = false;
        this.acrossBossRoomAirShootForced = false;
        this.acrossBossRoomAirShootTargetSpot = null;
        this.acrossBossRoomAirShootStartSpot = null;
        this.acrossBossRoomAirShootVertical = false;
        this.acrossBossRoomAirShootChance = 0.0;
        this.targetedShootMaxRow = 0;
        this.targetedShootRowCounter = 0;
        this.isChargingTargetedShoot = false;
        this.secondBossFightPotionTaken = false;
        this.amazonTargetLittleDist = -72;
        this.amazonTargetLittleAlpha = 0.5;
        this.amazonTargetLittleScale = 0.5;
        this.amazonTargetMediumDist = -42;
        this.amazonTargetMediumAlpha = 0.7;
        this.amazonTargetMediumScale = 0.7;
        this.targetedShootWidth = 2.0;
        this.nextIsTpOnTopOfHero = false;
        this.needResetFromPos = false;
        this.curTargetIsHero = false;
        this.airShootIsDownAnim = false;
        this.airShoot = false;
        this.startHolding = false;
        this.tryToPreventDeathBool = false;
        this.spawnSpots = ([] : Array<tool.CPoint>);
        this.currentSpot = new tool.CPoint(0, 0);
        this.forcedTp = false;
        this.teleportPhase = false;
        super(lvl, x, y, "AmazonTactic", dmgTier, lifeTier, reveal);
        this.hei = 57.599999999999994;
        this.isAlwaysUpdated = true;
        super.setAffectResist(8, 1.0);
        this.tacticBossRushModifiers = { shootChargeMultiplier: 1.0, shootChargeTriggerDelay: 0.0, airShootArrowCount: 3 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonTactic {
        var e: en.mob.AmazonTactic = new en.mob.AmazonTactic(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_avoidLookTowardHero(): Bool {
        if (!this.isChargingTargetedShoot && !this.cd.fastCheck.exists(2097152)) {
            return this.cd.fastCheck.exists(4194304);
        }
        return true;
    }

    public override function get_shootX(): Float {
        if (!this.airShoot) {
            return (this.cx + this.xr) * 24.0 + this.dir * 18;
        }
        if (this.airShootIsDownAnim) {
            return (this.cx + this.xr) * 24.0 - this.dir * 5;
        }
        return (this.cx + this.xr) * 24.0 + this.dir * 28;
    }

    public override function get_shootY(): Float {
        if (!this.airShoot) {
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 8.0;
        }
        if (this.airShootIsDownAnim) {
            return (this.cy + this.yr) * 24.0 - 12.0;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 38.0;
    }

    public function get_shootStartX(): Int {
        return Std.int(this.get_shootX());
    }

    public function get_shootStartY(): Int {
        return Std.int(this.get_shootY());
    }

    public override function registerToManager(): Void {
        this.manager.amazonTactic = this;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxServante: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxServante);
        if (fxServante != null) {
            if (fxServante.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxServante.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/ServanteB.atlas");
        var var49: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var49, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ServanteB0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("ServanteB", "default", null);
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return !this.startHolding;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("jumpUp", 9, null, function(): Bool {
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
        if (!var18 && this.dy < 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.fastCheck.exists(2097152);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("jumpDown", 9, null, function(): Bool {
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
        if (!var18 && this.dy >= 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.fastCheck.exists(2097152);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 9, null, function(): Bool {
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
        if (var18 && this.cd.fastCheck.exists(65011712)) {
            return !this.startHolding;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 1, 1.75, function(): Bool {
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
        var loader: Bool;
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
            loader = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            loader = false;
        }
        if (loader && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return !this.startHolding;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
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
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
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
            return !this.startHolding;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().play("wait", null, null).loop(null);
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var oldSkill2: OldSkill;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "prepareTeleJump":
                this.teleJump.prepare(null);
            case "tpAway":
                super.removeAllAffects(8);
                this.teleJump.interrupt();
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                this.unlockAi();
                var oldSkill: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case "tpInsideBossRoom":
                if (!this.cd.fastCheck.exists(1048576000) && !super.insideRoom()) {
                    this.teleJump.interrupt();
                    this.unlockAi();
                    oldSkill2 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
        }
    }

    public override function unlockAi(): Void {
        if (this.tryToPreventDeathBool == false) {
            super.unlockAi();
        }
    }

    public override function initSkills(): Void {
        var var8: LevelMap;
        var var79: Float;
        super.initSkills();
        super.setAffectS(64, 99999.0, 0.0, null);
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.map;
        }
        for (r in var8.rooms) {
            if (r.tplName != "LH_AmazonTacticBossRoom" && r.tplName != "LH_AmazonBrutalBossRoom") {
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.kind == "SpawnSpot") {
                        this.spawnSpots.push(new tool.CPoint(r.x + m.cx, r.y + m.cy));
                    }
                }
            }
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = this.teleportIf;
        atk.ignoreUnconsciousness = true;
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
        var teleportTo2: tool.CPoint;
        var chaseFleeSpotX: Int;
        var chaseFleeSpotY: Int;
        var manager2: en.AmazonManager;
        var currentHeroRoomRType: String;
        var pickAcrossRoomAirShoot: Bool;
        var activeAmazonLength: Int;
        var var24: hl.Bytes;
        var heroCx: Int;
        var checkX: Array<Int>;
        var var133: hl.Bytes;
        var heroCy: Int;
        var checkY: Array<Int>;
        var ceilY: Int;
        var foundOneWay: Bool;
        var foundCeiling: Bool;
        var pickSecureSpot: (Void -> Void);
        var var33: LevelMap;
        var var156: Int;
        var var34: LevelMap;
        var groundCheckRoom: Room;
        var var179: LevelMap;
        var var189: Int;
        var var225: LevelMap;
        var var235: Int;
        var var292: Int;
        var var308: Bool;
        var var316: Int;
        var var42: Bool;
        var var332: Bool;
        var var343: LevelMap;
        var var353: Int;
        var var388: Bool;
        var var39: LevelMap;
        var var400: Int;
        var var458: Int;
        var var483: Int;
        var var499: Bool;
        var var500: Bool;
        var i: Int;
        var var515: Int;
        var var519: LevelMap;
        var checkRoom: Room;
        var var538: LevelMap;
        var wid4: Int;
        var var593: Bool;
        var var596: LevelMap;
        var wid5: Int;
        var var686: Int;
        var wid6: Int;
        var var721: Bool;
        var var729: Int;
        var wid7: Int;
        var var764: Bool;
        var foundCorrectSpot: Bool;
        var baseCheckX: Int;
        var j: Int;
        var var48: Int;
        var var45: LevelMap;
        var wid8: Int;
        var var833: Bool;
        var var50: LevelMap;
        var wid9: Int;
        var var918: Bool;
        var wid10: Int;
        var var978: Int;
        var wid2: Int;
        var var1012: Bool;
        var var1020: Int;
        var wid3: Int;
        var var51: Bool;
        var var1054: Bool;
        var var1069: Int;
        var var1073: LevelMap;
        var wid11: Int;
        var var1128: Bool;
        var var1131: LevelMap;
        var wid12: Int;
        var var1214: Bool;
        var wid13: Int;
        var var1274: Int;
        var wid14: Int;
        var var1309: Bool;
        var var1317: Int;
        var wid15: Int;
        var var1352: Bool;
        var var1354: Bool;
        var var1366: LevelMap;
        var minDistFromCeil: Int;
        var maxDistFromCeil: Int;
        var var1400: Int;
        var teleportTo3: tool.CPoint;
        var var1403: Int;
        var var1407: LevelMap;
        var var1420: Int;
        var teleportTo4: tool.CPoint;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var1451: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var pickLeft: Bool;
        var teleportTo5: tool.CPoint;
        var currentHeroRoomX: Int;
        var acrossBossRoomAirShootStartSpotCx: Int;
        var teleportTo6: tool.CPoint;
        var currentHeroRoomY: Int;
        var acrossBossRoomAirShootStartSpotCy: Int;
        var cd5: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var1546: en.AmazonManager;
        var var1551: String;
        var newPos: { var x: Int; var y: Int; };
        var cdInst2: tool.Cooldown.CdInst;
        var var1633: LevelMap;
        var var1638: LevelMap;
        var cx2: Int;
        var var1646: Int;
        var yr2: Float;
        var var1667: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var dy2: Float;
        var var1688: LevelMap;
        var var1692: Int;
        var var1694: Int;
        var var1711: Bool;
        var var2: Bool = this.cd.fastCheck.exists(-1746927616);
        if (!var2) {
            this.tpResistance(true);
            this.hasGravity = true;
            this.baseWeight = 1.0;
            this.frict = 0.3;
            this.collisionMode = CollisionMode.Normal;
            if (this.teleportTo == null) {
                this.teleportTo = new tool.CPoint(0, 0);
            }
            var2 = this.fledChase;
            if (var2) {
                this.startHolding = false;
                teleportTo2 = this.teleportTo;
                chaseFleeSpotX = this.manager.getChaseFleeSpotX(1);
                chaseFleeSpotY = this.manager.getChaseFleeSpotY(1);
                teleportTo2.cx = chaseFleeSpotX;
                teleportTo2.cy = chaseFleeSpotY;
            } else {
                var2 = this.tpAwayFromHeroBool;
                if (var2) {
                    this.startHolding = false;
                    this.pickASpotToTP(this.endBossFightBool);
                    this.endBossFightBool = false;
                    this.acrossBossRoomAirShootForced = false;
                } else {
                    if (this.inBossRoom()) {
                        manager2 = this.manager;
                        if (manager2.currentHeroRoom != null) {
                            currentHeroRoomRType = this.manager.currentHeroRoom.rType;
                            if (currentHeroRoomRType == "Boss") {
                                if (!this.cd.fastCheck.exists(1042284544)) {
                                    pickAcrossRoomAirShoot = false;
                                    activeAmazonLength = this.manager.activeAmazon.length;
                                    if (activeAmazonLength > 1) {
                                        pickAcrossRoomAirShoot = Math.random() <= this.acrossBossRoomAirShootChance;
                                    }
                                    if (!pickAcrossRoomAirShoot) {
                                        this.dx = 0.0;
                                        this.dy = 0.0;
                                        var24 = new hl.Bytes(4);
                                        heroCx = this._level.game.hero.cx;
                                        var24.setI32(0 << 2, heroCx);
                                        checkX = cast hl.types.ArrayBase.allocI32(var24, 1);
                                        var133 = new hl.Bytes(4);
                                        heroCy = this._level.game.hero.cy;
                                        var133.setI32(0 << 2, heroCy);
                                        checkY = cast hl.types.ArrayBase.allocI32(var133, 1);
                                        ceilY = checkY[0];
                                        foundOneWay = false;
                                        foundCeiling = false;
                                        pickSecureSpot = () -> {
        var safeMarker: Marker = this.currentBossRoom.getMarker("CustomSpot", "tacticSecureTp");
        var var8: Array<Int> = checkX;
        var8[0] = this.currentBossRoom.x + safeMarker.cx;
        var var19: Array<Int> = checkY;
        var19[0] = this.currentBossRoom.y + safeMarker.cy;
        return;
        };
                                        if (this._level == null) {
                                            var33 = null;
                                        } else {
                                            var33 = this._level.map;
                                        }
                                        var156 = checkX[0];
                                        if (this._level == null) {
                                            var34 = null;
                                        } else {
                                            var34 = this._level.map;
                                        }
                                        groundCheckRoom = var33.getRoomAt(var156, var34.getGroundY(checkX[0], checkY[0]));
                                        if (groundCheckRoom != null && groundCheckRoom.rType == "Boss") {
                                            if (this._level == null) {
                                                var179 = null;
                                            } else {
                                                var179 = this._level.map;
                                            }
                                            var189 = checkX[0] - 1;
                                            if (var189 < 0 || var189 >= var179.wid || checkY[0] < 0 || checkY[0] >= var179.hei || var179.collisions[var189 + checkY[0] * var179.wid] & 1 != 0) {
                                                if (this._level == null) {
                                                    var225 = null;
                                                } else {
                                                    var225 = this._level.map;
                                                }
                                                var235 = checkX[0] - 1;
                                                if (var235 >= 0 && var235 < var225.wid && checkY[0] >= 0 && checkY[0] < var225.hei) {
                                                    if (var235 >= 0 && var235 < var225.wid && checkY[0] >= 0 && checkY[0] < var225.hei) {
                                                        if (var225.collisions[var235 + checkY[0] * var225.wid] & 8 != 0) {
                                                            var292 = checkY[0] + 1;
                                                            if (var235 >= 0 && var235 < var225.wid && var292 >= 0 && var292 < var225.hei) {
                                                                var308 = var225.collisions[var235 + var292 * var225.wid] & 1 != 0;
                                                            } else {
                                                                var308 = true;
                                                            }
                                                            if (var308) {
                                                                var316 = checkY[0] - 1;
                                                                var42 = var235 >= 0 && var235 < var225.wid && var316 >= 0 && var316 < var225.hei && var225.collisions[var235 + var316 * var225.wid] & 512 != 0;
                                                            } else {
                                                                var42 = true;
                                                            }
                                                        } else {
                                                            var42 = false;
                                                        }
                                                    } else {
                                                        var42 = false;
                                                    }
                                                } else {
                                                    var42 = false;
                                                }
                                                var332 = !var42;
                                            } else {
                                                var332 = false;
                                            }
                                            if (var332) {
                                                checkX[0]++;
                                            } else {
                                                if (this._level == null) {
                                                    var343 = null;
                                                } else {
                                                    var343 = this._level.map;
                                                }
                                                var353 = checkX[0] + 1;
                                                if (var353 >= 0 && var353 < var343.wid && checkY[0] >= 0 && checkY[0] < var343.hei) {
                                                    var388 = var343.collisions[var353 + checkY[0] * var343.wid] & 1 != 0;
                                                } else {
                                                    var388 = true;
                                                }
                                                if (var388) {
                                                    if (this._level == null) {
                                                        var39 = null;
                                                    } else {
                                                        var39 = this._level.map;
                                                    }
                                                    var400 = checkX[0] + 1;
                                                    if (var400 >= 0 && var400 < var39.wid && checkY[0] >= 0 && checkY[0] < var39.hei) {
                                                        if (var400 >= 0 && var400 < var39.wid && checkY[0] >= 0 && checkY[0] < var39.hei) {
                                                            if (var39.collisions[var400 + checkY[0] * var39.wid] & 8 != 0) {
                                                                var458 = checkY[0] + 1;
                                                                if (var400 < 0 || var400 >= var39.wid || var458 < 0 || var458 >= var39.hei || var39.collisions[var400 + var458 * var39.wid] & 1 != 0) {
                                                                    var483 = checkY[0] - 1;
                                                                    var499 = var400 >= 0 && var400 < var39.wid && var483 >= 0 && var483 < var39.hei && var39.collisions[var400 + var483 * var39.wid] & 512 != 0;
                                                                } else {
                                                                    var499 = true;
                                                                }
                                                            } else {
                                                                var499 = false;
                                                            }
                                                        } else {
                                                            var499 = false;
                                                        }
                                                    } else {
                                                        var499 = false;
                                                    }
                                                    var500 = !var499;
                                                } else {
                                                    var500 = false;
                                                }
                                                if (var500) {
                                                    checkX[0]--;
                                                }
                                            }
                                            i = 0;
                                            while (i < 30) {
                                                i++;
                                                var515 = checkY[0];
                                                checkY[0]--;
                                                if (this._level == null) {
                                                    var519 = null;
                                                } else {
                                                    var519 = this._level.map;
                                                }
                                                checkRoom = var519.getRoomAt(checkX[0], checkY[0]);
                                                if (checkRoom != null && checkRoom.rType == "Boss") {
                                                    if (this._level == null) {
                                                        var538 = null;
                                                    } else {
                                                        var538 = this._level.map;
                                                    }
                                                    if (checkX[0] >= 0 && checkX[0] < var538.wid && checkY[0] >= 0 && checkY[0] < var538.hei) {
                                                        wid4 = var538.wid;
                                                        var593 = var538.collisions[checkX[0] + checkY[0] * var538.wid] & 1 != 0;
                                                    } else {
                                                        var593 = true;
                                                    }
                                                    if (var593) {
                                                        if (this._level == null) {
                                                            var596 = null;
                                                        } else {
                                                            var596 = this._level.map;
                                                        }
                                                        if (checkX[0] >= 0 && checkX[0] < var596.wid && checkY[0] >= 0 && checkY[0] < var596.hei) {
                                                            if (checkX[0] >= 0 && checkX[0] < var596.wid && checkY[0] >= 0 && checkY[0] < var596.hei) {
                                                                wid5 = var596.wid;
                                                                if (var596.collisions[checkX[0] + checkY[0] * var596.wid] & 8 != 0) {
                                                                    var686 = checkY[0] + 1;
                                                                    if (checkX[0] >= 0 && checkX[0] < var596.wid && var686 >= 0 && var686 < var596.hei) {
                                                                        wid6 = var596.wid;
                                                                        var721 = var596.collisions[checkX[0] + var686 * var596.wid] & 1 != 0;
                                                                    } else {
                                                                        var721 = true;
                                                                    }
                                                                    if (var721) {
                                                                        var729 = checkY[0] - 1;
                                                                        if (checkX[0] >= 0 && checkX[0] < var596.wid && var729 >= 0 && var729 < var596.hei) {
                                                                            wid7 = var596.wid;
                                                                            var764 = var596.collisions[checkX[0] + var729 * var596.wid] & 512 != 0;
                                                                        } else {
                                                                            var764 = false;
                                                                        }
                                                                    } else {
                                                                        var764 = true;
                                                                    }
                                                                } else {
                                                                    var764 = false;
                                                                }
                                                            } else {
                                                                var764 = false;
                                                            }
                                                        } else {
                                                            var764 = false;
                                                        }
                                                        if (var764) {
                                                            foundCorrectSpot = false;
                                                            baseCheckX = checkX[0];
                                                            j = 0;
                                                            while (j < 30) {
                                                                j++;
                                                                var48 = checkX[0];
                                                                checkX[0]--;
                                                                if (this._level == null) {
                                                                    var45 = null;
                                                                } else {
                                                                    var45 = this._level.map;
                                                                }
                                                                if (checkX[0] >= 0 && checkX[0] < var45.wid && checkY[0] >= 0 && checkY[0] < var45.hei) {
                                                                    wid8 = var45.wid;
                                                                    var833 = var45.collisions[checkX[0] + checkY[0] * var45.wid] & 1 != 0;
                                                                } else {
                                                                    var833 = true;
                                                                }
                                                                if (var833) {
                                                                    if (this._level == null) {
                                                                        var50 = null;
                                                                    } else {
                                                                        var50 = this._level.map;
                                                                    }
                                                                    if (checkX[0] >= 0 && checkX[0] < var50.wid && checkY[0] >= 0 && checkY[0] < var50.hei) {
                                                                        if (checkX[0] >= 0 && checkX[0] < var50.wid && checkY[0] >= 0 && checkY[0] < var50.hei) {
                                                                            wid9 = var50.wid;
                                                                            var918 = var50.collisions[checkX[0] + checkY[0] * var50.wid] & 225 == 1;
                                                                        } else {
                                                                            var918 = true;
                                                                        }
                                                                        if (var918) {
                                                                            if (checkX[0] >= 0 && checkX[0] < var50.wid && checkY[0] >= 0 && checkY[0] < var50.hei) {
                                                                                wid10 = var50.wid;
                                                                                if (var50.collisions[checkX[0] + checkY[0] * var50.wid] & 8 != 0) {
                                                                                    var978 = checkY[0] + 1;
                                                                                    if (checkX[0] >= 0 && checkX[0] < var50.wid && var978 >= 0 && var978 < var50.hei) {
                                                                                        wid2 = var50.wid;
                                                                                        var1012 = var50.collisions[checkX[0] + var978 * var50.wid] & 1 != 0;
                                                                                    } else {
                                                                                        var1012 = true;
                                                                                    }
                                                                                    if (var1012) {
                                                                                        var1020 = checkY[0] - 1;
                                                                                        if (checkX[0] >= 0 && checkX[0] < var50.wid && var1020 >= 0 && var1020 < var50.hei) {
                                                                                            wid3 = var50.wid;
                                                                                            var51 = var50.collisions[checkX[0] + var1020 * var50.wid] & 512 != 0;
                                                                                        } else {
                                                                                            var51 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var51 = true;
                                                                                    }
                                                                                } else {
                                                                                    var51 = false;
                                                                                }
                                                                            } else {
                                                                                var51 = false;
                                                                            }
                                                                            var1054 = !var51;
                                                                        } else {
                                                                            var1054 = false;
                                                                        }
                                                                    } else {
                                                                        var1054 = false;
                                                                    }
                                                                    if (var1054) {
                                                                        break;
                                                                    }
                                                                } else {
                                                                    foundCorrectSpot = true;
                                                                    break;
                                                                }
                                                            }
                                                            if (!foundCorrectSpot) {
                                                                checkX[0] = baseCheckX;
                                                                j = 0;
                                                                while (j < 30) {
                                                                    j++;
                                                                    var1069 = checkX[0];
                                                                    checkX[0]++;
                                                                    if (this._level == null) {
                                                                        var1073 = null;
                                                                    } else {
                                                                        var1073 = this._level.map;
                                                                    }
                                                                    if (checkX[0] >= 0 && checkX[0] < var1073.wid && checkY[0] >= 0 && checkY[0] < var1073.hei) {
                                                                        wid11 = var1073.wid;
                                                                        var1128 = var1073.collisions[checkX[0] + checkY[0] * var1073.wid] & 1 != 0;
                                                                    } else {
                                                                        var1128 = true;
                                                                    }
                                                                    if (!var1128) {
                                                                        break;
                                                                    }
                                                                    if (this._level == null) {
                                                                        var1131 = null;
                                                                    } else {
                                                                        var1131 = this._level.map;
                                                                    }
                                                                    if (checkX[0] >= 0 && checkX[0] < var1131.wid && checkY[0] >= 0 && checkY[0] < var1131.hei) {
                                                                        if (checkX[0] >= 0 && checkX[0] < var1131.wid && checkY[0] >= 0 && checkY[0] < var1131.hei) {
                                                                            wid12 = var1131.wid;
                                                                            var1214 = var1131.collisions[checkX[0] + checkY[0] * var1131.wid] & 225 == 1;
                                                                        } else {
                                                                            var1214 = true;
                                                                        }
                                                                        if (var1214) {
                                                                            if (checkX[0] >= 0 && checkX[0] < var1131.wid && checkY[0] >= 0 && checkY[0] < var1131.hei) {
                                                                                wid13 = var1131.wid;
                                                                                if (var1131.collisions[checkX[0] + checkY[0] * var1131.wid] & 8 != 0) {
                                                                                    var1274 = checkY[0] + 1;
                                                                                    if (checkX[0] >= 0 && checkX[0] < var1131.wid && var1274 >= 0 && var1274 < var1131.hei) {
                                                                                        wid14 = var1131.wid;
                                                                                        var1309 = var1131.collisions[checkX[0] + var1274 * var1131.wid] & 1 != 0;
                                                                                    } else {
                                                                                        var1309 = true;
                                                                                    }
                                                                                    if (var1309) {
                                                                                        var1317 = checkY[0] - 1;
                                                                                        if (checkX[0] >= 0 && checkX[0] < var1131.wid && var1317 >= 0 && var1317 < var1131.hei) {
                                                                                            wid15 = var1131.wid;
                                                                                            var1352 = var1131.collisions[checkX[0] + var1317 * var1131.wid] & 512 != 0;
                                                                                        } else {
                                                                                            var1352 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var1352 = true;
                                                                                    }
                                                                                } else {
                                                                                    var1352 = false;
                                                                                }
                                                                            } else {
                                                                                var1352 = false;
                                                                            }
                                                                            var1354 = !var1352;
                                                                        } else {
                                                                            var1354 = false;
                                                                        }
                                                                    } else {
                                                                        var1354 = false;
                                                                    }
                                                                    if (var1354) {
                                                                        break;
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            foundCeiling = true;
                                                        }
                                                        break;
                                                    }
                                                } else {
                                                    pickSecureSpot();
                                                    break;
                                                }
                                            }
                                        } else {
                                            pickSecureSpot();
                                        }
                                        if (foundCeiling) {
                                            ceilY = checkY[0];
                                        } else {
                                            if (this._level == null) {
                                                var1366 = null;
                                            } else {
                                                var1366 = this._level.map;
                                            }
                                            ceilY = var1366.getCeilY(checkX[0], checkY[0], true, null);
                                        }
                                        minDistFromCeil = 3;
                                        maxDistFromCeil = 7;
                                        this.teleportTo.cx = checkX[0];
                                        var1400 = Std.int(this._level.game.hero.get_headY() * 0.041666666666666664) - 1 - ceilY;
                                        teleportTo3 = this.teleportTo;
                                        if (var1400 < minDistFromCeil) {
                                            var1403 = minDistFromCeil;
                                        } else {
                                            if (maxDistFromCeil < var1400) {
                                                var1403 = maxDistFromCeil;
                                            } else {
                                                var1403 = var1400;
                                            }
                                        }
                                        teleportTo3.cy = ceilY + var1403;
                                        if (this._level == null) {
                                            var1407 = null;
                                        } else {
                                            var1407 = this._level.map;
                                        }
                                        var1420 = var1407.getGroundY(this.teleportTo.cx, this.teleportTo.cy) - this.teleportTo.cy;
                                        if (var1420 <= 1) {
                                            teleportTo4 = this.teleportTo;
                                            teleportTo4.cy--;
                                        }
                                        cd2 = this.cd;
                                        get2 = cd2.fastCheck.get(-1744830464);
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                        cd3 = this.cd;
                                        get3 = cd3.fastCheck.get(-1746927616);
                                        if (get3 != null) {
                                            cd3.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            cd3.fastCheck.remove(get3.k);
                                        }
                                        cd4 = this.cd;
                                        var1451 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                                        get4 = cd4.fastCheck.get(-1742733312);
                                        if (get4 == null || var1451 >= get4.frames || !false) {
                                            if (var1451 <= 0.0 && get4 != null) {
                                                if (get4 != null) {
                                                    cd4.cdList.remove(get4);
                                                    get4.frames = 0.0;
                                                    cd4.fastCheck.remove(get4.k);
                                                }
                                            } else {
                                                if (get4 != null) {
                                                    get4.frames = var1451;
                                                } else {
                                                    cdInst = new tool.Cooldown.CdInst(-1742733312, var1451);
                                                    cd4.fastCheck.set(-1742733312, cdInst);
                                                    cd4.cdList.push(cdInst);
                                                }
                                            }
                                        }
                                        this.hasGravity = false;
                                        this.gravity = 0.0;
                                        this.baseWeight = 0.0;
                                    } else {
                                        this.dx = 0.0;
                                        this.dy = 0.0;
                                        this.acrossBossRoomAirShootForced = true;
                                        this.acrossBossRoomAirShootForcedFromTp = true;
                                        pickLeft = Math.random() < 0.5;
                                        this.acrossBossRoomAirShootStartSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootLeft" : "airShootRight"));
                                        this.acrossBossRoomAirShootTargetSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootRight" : "airShootLeft"));
                                        teleportTo5 = this.teleportTo;
                                        currentHeroRoomX = this.manager.currentHeroRoom.x;
                                        acrossBossRoomAirShootStartSpotCx = this.acrossBossRoomAirShootStartSpot.cx;
                                        teleportTo5.cx = currentHeroRoomX + acrossBossRoomAirShootStartSpotCx;
                                        teleportTo6 = this.teleportTo;
                                        currentHeroRoomY = this.manager.currentHeroRoom.y;
                                        acrossBossRoomAirShootStartSpotCy = this.acrossBossRoomAirShootStartSpot.cy;
                                        teleportTo6.cy = currentHeroRoomY + acrossBossRoomAirShootStartSpotCy;
                                        cd5 = this.cd;
                                        get5 = cd5.fastCheck.get(-1744830464);
                                        if (get5 != null) {
                                            cd5.cdList.remove(get5);
                                            get5.frames = 0.0;
                                            cd5.fastCheck.remove(get5.k);
                                        }
                                        cd6 = this.cd;
                                        get6 = cd6.fastCheck.get(-1746927616);
                                        if (get6 != null) {
                                            cd6.cdList.remove(get6);
                                            get6.frames = 0.0;
                                            cd6.fastCheck.remove(get6.k);
                                        }
                                    }
                                } else {
                                    if (!this.tpAwayFromHeroBool) {
                                        if (!this.inBossRoom()) {
                                            var1546 = this.manager;
                                            if (var1546.currentHeroRoom != null) {
                                                var1551 = this.manager.currentHeroRoom.rType;
                                                if (var1551 != "Boss") {
                                                    newPos = this.getSpotPosition();
                                                    if (newPos == null) {
                                                        this.teleportCloseToHero();
                                                    } else {
                                                        this.teleportTo.cx = newPos.x;
                                                        this.teleportTo.cy = newPos.y;
                                                    }
                                                } else {
                                                    this.teleportCloseToHero();
                                                }
                                            } else {
                                                this.teleportCloseToHero();
                                            }
                                        } else {
                                            this.teleportCloseToHero();
                                        }
                                    }
                                }
                            } else {
                                if (!this.tpAwayFromHeroBool) {
                                    if (!this.inBossRoom()) {
                                        var1546 = this.manager;
                                        if (var1546.currentHeroRoom != null) {
                                            var1551 = this.manager.currentHeroRoom.rType;
                                            if (var1551 != "Boss") {
                                                newPos = this.getSpotPosition();
                                                if (newPos == null) {
                                                    this.teleportCloseToHero();
                                                } else {
                                                    this.teleportTo.cx = newPos.x;
                                                    this.teleportTo.cy = newPos.y;
                                                }
                                            } else {
                                                this.teleportCloseToHero();
                                            }
                                        } else {
                                            this.teleportCloseToHero();
                                        }
                                    } else {
                                        this.teleportCloseToHero();
                                    }
                                }
                            }
                        } else {
                            if (!this.tpAwayFromHeroBool) {
                                if (!this.inBossRoom()) {
                                    var1546 = this.manager;
                                    if (var1546.currentHeroRoom != null) {
                                        var1551 = this.manager.currentHeroRoom.rType;
                                        if (var1551 != "Boss") {
                                            newPos = this.getSpotPosition();
                                            if (newPos == null) {
                                                this.teleportCloseToHero();
                                            } else {
                                                this.teleportTo.cx = newPos.x;
                                                this.teleportTo.cy = newPos.y;
                                            }
                                        } else {
                                            this.teleportCloseToHero();
                                        }
                                    } else {
                                        this.teleportCloseToHero();
                                    }
                                } else {
                                    this.teleportCloseToHero();
                                }
                            }
                        }
                    } else {
                        if (!this.tpAwayFromHeroBool) {
                            if (!this.inBossRoom()) {
                                var1546 = this.manager;
                                if (var1546.currentHeroRoom != null) {
                                    var1551 = this.manager.currentHeroRoom.rType;
                                    if (var1551 != "Boss") {
                                        newPos = this.getSpotPosition();
                                        if (newPos == null) {
                                            this.teleportCloseToHero();
                                        } else {
                                            this.teleportTo.cx = newPos.x;
                                            this.teleportTo.cy = newPos.y;
                                        }
                                    } else {
                                        this.teleportCloseToHero();
                                    }
                                } else {
                                    this.teleportCloseToHero();
                                }
                            } else {
                                this.teleportCloseToHero();
                            }
                        }
                    }
                }
            }
        } else {
            var cd7: tool.Cooldown = this.cd;
            var get7: tool.Cooldown.CdInst = cd7.fastCheck.get(1044381696);
            if (get7 != null) {
                cd7.cdList.remove(get7);
                get7.frames = 0.0;
                cd7.fastCheck.remove(get7.k);
            }
        }
        if (this.inBossRoom()) {
            this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
        }
        this.forcedTp = false;
        var cd8: tool.Cooldown = this.cd;
        var var22: Float = this.cd.baseFps * 1000.0;
        var22 = Math.ffloor(var22);
        var22 /= 1000.0;
        var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(1061158912);
        if (get8 == null || var22 >= get8.frames || !false) {
            if (var22 <= 0.0 && get8 != null) {
                if (get8 != null) {
                    cd8.cdList.remove(get8);
                    get8.frames = 0.0;
                    cd8.fastCheck.remove(get8.k);
                }
            } else {
                if (get8 != null) {
                    get8.frames = var22;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1061158912, var22);
                    cd8.fastCheck.set(1061158912, cdInst2);
                    cd8.cdList.push(cdInst2);
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var1633 = null;
            } else {
                var1633 = this._level.map;
            }
            if (var1633 != null) {
                if (this._level == null) {
                    var1638 = null;
                } else {
                    var1638 = this._level.map;
                }
                cx2 = this.cx;
                var1646 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var1638.wid || var1646 < 0 || var1646 >= var1638.hei || var1638.collisions[cx2 + var1646 * var1638.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var1667 = null;
                    } else {
                        var1667 = this._level.map;
                    }
                    cx3 = this.cx;
                    cy2 = this.cy;
                    var22 = this.xr;
                    var22 = var1667.getGroundYr(cx3, cy2, var22, this.yr);
                    if (yr2 >= var22) {
                        dy2 = this.dy;
                        if (dy2 != 0.0) {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1688 = null;
                                } else {
                                    var1688 = this._level.map;
                                }
                                var1692 = this.cx;
                                var1694 = this.cy;
                                if (var1692 >= 0 && var1692 < var1688.wid && var1694 >= 0 && var1694 < var1688.hei) {
                                    var1711 = var1688.collisions[var1692 + var1694 * var1688.wid] & 512 != 0;
                                } else {
                                    var1711 = false;
                                }
                            } else {
                                var1711 = false;
                            }
                        } else {
                            var1711 = true;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var1688 = null;
                            } else {
                                var1688 = this._level.map;
                            }
                            var1692 = this.cx;
                            var1694 = this.cy;
                            if (var1692 >= 0 && var1692 < var1688.wid && var1694 >= 0 && var1694 < var1688.hei) {
                                var1711 = var1688.collisions[var1692 + var1694 * var1688.wid] & 512 != 0;
                            } else {
                                var1711 = false;
                            }
                        } else {
                            var1711 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var1688 = null;
                        } else {
                            var1688 = this._level.map;
                        }
                        var1692 = this.cx;
                        var1694 = this.cy;
                        if (var1692 >= 0 && var1692 < var1688.wid && var1694 >= 0 && var1694 < var1688.hei) {
                            var1711 = var1688.collisions[var1692 + var1694 * var1688.wid] & 512 != 0;
                        } else {
                            var1711 = false;
                        }
                    } else {
                        var1711 = false;
                    }
                }
            } else {
                var1711 = false;
            }
        } else {
            var1711 = false;
        }
        if (var1711) {
            this.spr.get_anim().play(inf.chargeAnim, null, null);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.targetedShootRowCounter = 0;
        this.bossRoomHitCount = 0;
        this.bossRoomJumpAway = false;
        this.acrossBossRoomAirShootPlayed = false;
        var oldSkill: OldSkill = this.getOldSkill("shoot");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shoot";
        }
        var shootAtk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (shootAtk.chargeF > 0.0) {
            shootAtk.interrupt();
        }
        return;
    };
        atk.dynOnInterrupt = function(_arg: Float) {
        this.tpResistance(false);
        this.forcedTp = false;
        this.bossRoomJumpAway = false;
        this.acrossBossRoomAirShootForced = false;
        this.acrossBossRoomAirShootForcedFromTp = false;
    };
        atk.dynOnCharging = (this_) -> {
        var var17: Bool;
        var var42: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var58: Bool;
        if (this_ > 0.3) {
            this.spr.get_anim().play(inf.execAnim, null, null);
        }
        if (this_ >= 0.4) {
            var cd2: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(-1740636160)) {
                var17 = true;
            } else {
                var42 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1740636160);
                if (get2 == null || var42 >= get2.frames || !false) {
                    if (var42 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var42;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1740636160, var42);
                            cd2.fastCheck.set(-1740636160, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var58 = !var17;
        } else {
            var58 = false;
        }
        if (var58) {
            var var59: en.mob.AmazonTactic = this;
            var var61: Null<Int> = 16776960;
            var var4: Float = inf.charge * 0.8;
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(var59, null, var61, cast 1, var4, false);
            var var71: Float = (this.teleportTo.cx + 0.5) * 24.0;
            var var77: Int = (this.teleportTo.cy + 1) * 24;
            o.posChanged = true;
            o.x = var71;
            o.posChanged = true;
            o.y = var77;
            if (!this.inBossRoom()) {
                this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
            }
        }
        this._level.fx.chargeCaster(this, this_, 15286550);
        return;
    };
        atk.dynOnChargeComplete = (__anon_27208).bind(__ClosureCtx_12108.Ctx(inf, atk, this));
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        if (this.bossRushModifiers.modifiersEnabled && this.tacticBossRushModifiers.shootChargeTriggerDelay > 0.0) {
            var79 = this.tacticBossRushModifiers.shootChargeTriggerDelay;
        } else {
            var79 = cast(inf1.props.triggerDelay, Float);
        }
        this.targetedShootMaxRow = Std.int(var79);
        atk1.addFrontRect(cast(inf1.props.range, Int), 3.0, null, null, null);
        var targetedShootArrowFxStarted: Array<Dynamic> = [false];
        var killTargetedShootFx: (Void -> Void) = function() {
        if (this.amazonTargetedShootArrowFx != null) {
            this.amazonTargetedShootArrowFx.kill();
            this.amazonTargetedShootArrowFx.resetAnimCursor();
        }
        this.amazonTargetFxBig.kill();
        this.amazonTargetFxBig.resetAnimCursor();
        this.amazonTargetFxMedium.kill();
        this.amazonTargetFxMedium.resetAnimCursor();
        this.amazonTargetFxLittle.kill();
        this.amazonTargetFxLittle.resetAnimCursor();
        if (this.shootStarsFx != null) {
            for (p in this.shootStarsFx) {
                p.kill();
                p.resetAnimCursor();
            }
        }
        this.amazonTargetedShootArrowFx = null;
        this.shootStarsFx = null;
    };
        atk1.dynOnChargeStart = () -> {
        var var6: Float;
        if (this.curTarget == null) {
            return;
        }
        var var5: tool.skill.OldMobSkill = atk1;
        var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.modifiersEnabled) {
            var6 = this.tacticBossRushModifiers.shootChargeMultiplier;
        } else {
            var6 = 1.0;
        }
        var5.setChargeMul(var6);
        this.airShootIsDownAnim = false;
        this.startHolding = false;
        var var10: Array<Dynamic> = targetedShootArrowFxStarted;
        var10[0] = false;
        this.dirOnShootChargeStart = this.dir;
        atk1.playChargeSfx(null, null, false, 0.0, null);
        this.airShoot = false;
        this.spr.get_anim().play(inf1.chargeAnim, null, null).onEnd(this.holdBeforeShot);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        this.curTargetedShootX = this.get_shootStartX();
        this.curTargetedShootY = this.get_shootStartY();
        var var117: Int = this.get_shootStartY() - this.curTarget.cy;
        var var122: Int = this.get_shootStartX() - this.curTarget.cx;
        this.angle = Math.atan2(var117, var122);
        this.curTargetedShootAngle = this.angle;
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var curTargetedShootX2: Float = this.curTargetedShootX;
        var curTargetedShootY4: Float = this.curTargetedShootY;
        var dir4: Int = this.dir;
        var var138: Float = 2.0 * atk1.getCastSpeed();
        this.amazonTargetFxBig = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX2, curTargetedShootY4, dir4, false, true, 90, 1.0, var138);
        var fx3: Fx = this._level.fx;
        var sbFx3: HSpriteBatch = this.sbFx;
        var curTargetedShootX3: Float = this.curTargetedShootX;
        var curTargetedShootY2: Float = this.curTargetedShootY;
        var dir2: Int = this.dir;
        var var151: Float = 2.0 * atk1.getCastSpeed();
        this.amazonTargetFxMedium = fx3.playDynamicAtlasAnim(sbFx3, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX3, curTargetedShootY2, dir2, false, true, 90, 1.0, var151);
        this.amazonTargetFxMedium.a = this.amazonTargetMediumAlpha;
        var amazonTargetFxMedium3: HParticle = this.amazonTargetFxMedium;
        var amazonTargetFxMedium2: HParticle = this.amazonTargetFxMedium;
        var var168: en.mob.AmazonTactic = this;
        amazonTargetFxMedium3.scaleX = amazonTargetFxMedium2.scaleY = var168.amazonTargetMediumScale;
        var fx4: Fx = this._level.fx;
        var sbFx4: HSpriteBatch = this.sbFx;
        var curTargetedShootX4: Float = this.curTargetedShootX;
        var curTargetedShootY3: Float = this.curTargetedShootY;
        var dir3: Int = this.dir;
        var var178: Float = 2.0 * atk1.getCastSpeed();
        this.amazonTargetFxLittle = fx4.playDynamicAtlasAnim(sbFx4, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX4, curTargetedShootY3, dir3, false, true, 90, 1.0, var178);
        this.amazonTargetFxLittle.a = this.amazonTargetLittleAlpha;
        var amazonTargetFxLittle2: HParticle = this.amazonTargetFxLittle;
        var amazonTargetFxLittle3: HParticle = this.amazonTargetFxLittle;
        var var196: en.mob.AmazonTactic = this;
        amazonTargetFxLittle2.scaleX = amazonTargetFxLittle3.scaleY = var196.amazonTargetLittleScale;
        var fx5: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        this.shootStarsFx = fx5.chargeStarFree(shootX, shootY, inf1.charge, 11836390);
        this.isChargingTargetedShoot = true;
        var var207: en.mob.AmazonTactic = this;
        var207.targetedShootRowCounter++;
        return;
    };
        atk1.dynOnCharging = (atk) -> {
        var var29: Int;
        var var180: Array<Dynamic>;
        var fx2: Fx;
        var sbFx2: HSpriteBatch;
        var var192: Float;
        var var200: Float;
        var dir2: Int;
        var castSpeed: Float;
        if (atk <= 0.66) {
            var curTargetEntity2: Entity = this.curTargetEntity;
            var targetX: Float = (curTargetEntity2.cx + curTargetEntity2.xr) * 24.0;
            var curTargetEntity3: Entity = this.curTargetEntity;
            var targetY: Float = (curTargetEntity3.cy + curTargetEntity3.yr) * 24.0 - curTargetEntity3.hei * 0.5;
            var var62: en.mob.AmazonTactic = this;
            var curTargetedShootX3: Float = var62.curTargetedShootX;
            var var64: Float = targetX - this.curTargetedShootX;
            var62.curTargetedShootX = curTargetedShootX3 + var64 / 15.0;
            var var68: en.mob.AmazonTactic = this;
            var curTargetedShootY2: Float = var68.curTargetedShootY;
            var var72: Float = targetY - this.curTargetedShootY;
            var68.curTargetedShootY = curTargetedShootY2 + var72 / 15.0;
            var shootStartY: Int = this.get_shootStartY();
            var var79: en.mob.AmazonTactic = this;
            var var81: Float = shootStartY - var79.curTargetedShootY;
            var shootStartX: Int = this.get_shootStartX();
            var var85: en.mob.AmazonTactic = this;
            var var87: Float = shootStartX - var85.curTargetedShootX;
            this.angle = Math.atan2(var81, var87);
            this.curTargetedShootAngle = this.angle;
            this.amazonTargetFxBig.x = this.curTargetedShootX;
            this.amazonTargetFxBig.y = this.curTargetedShootY;
            this.amazonTargetFxBig.rotation = this.angle;
            var otherTargetsDistRatio: Float = atk * 2.0;
            if (otherTargetsDistRatio > 1.0) {
                otherTargetsDistRatio = 1.0;
            }
            var curTargetedShootX2: Float = this.curTargetedShootX;
            var var112: Int = Std.int(Math.cos(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
            this.amazonTargetFxMedium.x = curTargetedShootX2 - var112;
            var curTargetedShootY3: Float = this.curTargetedShootY;
            var var124: Int = Std.int(Math.sin(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
            this.amazonTargetFxMedium.y = curTargetedShootY3 - var124;
            this.amazonTargetFxMedium.rotation = this.angle;
            var curTargetedShootX4: Float = this.curTargetedShootX;
            var var20: Int = Std.int(Math.cos(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
            this.amazonTargetFxLittle.x = curTargetedShootX4 - var20;
            var curTargetedShootY4: Float = this.curTargetedShootY;
            var var151: Int = Std.int(Math.sin(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
            this.amazonTargetFxLittle.y = curTargetedShootY4 - var151;
            this.amazonTargetFxLittle.rotation = this.angle;
            var var167: Float = this.curTargetedShootX - (this.cx + this.xr) * 24.0;
            var tempDiff: Int = (var167 > 0.0 ? 1 : (var167 < 0.0 ? -1 : 0));
            if (tempDiff != 0) {
                var29 = (tempDiff >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var29) {
                    this.onDirChange(var29);
                }
                this.dir = var29;
            }
        }
        if (atk >= 0.2) {
            var var33: Bool = targetedShootArrowFxStarted[0];
            if (!var33) {
                var180 = targetedShootArrowFxStarted;
                var180[0] = true;
                fx2 = this._level.fx;
                sbFx2 = this.sbFx;
                var192 = this.cx + this.xr;
                var200 = this.cy + this.yr;
                dir2 = this.dir;
                castSpeed = atk1.getCastSpeed();
                this.amazonTargetedShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxServanteBAtkALoad", var192 * 24.0, var200 * 24.0, dir2, false, true, 90, 1.0, castSpeed);
                this._level.fx.attachToEntity(this.amazonTargetedShootArrowFx, this, null, null);
            }
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var var164: Float;
        var var172: Float;
        var var52: Float;
        var var173: Float;
        var var178: Float;
        var var180: Float;
        var barrelTouchesLine: Bool;
        var pulleyPlate: en.inter.PulleyAttachPoint;
        var var213: Float;
        var var223: Float;
        var var225: Float;
        var var227: Float;
        var var234: Float;
        var var237: Float;
        var pulleyTouchesLine: Bool;
        var var268: Float;
        var hitDir: Int;
        var dir2: Int;
        var var435: Float;
        var var447: Int;
        var var455: en.mob.AmazonTactic;
        var var456: pr.Level;
        var cdInst: tool.Cooldown.CdInst;
        var hero: en.Hero = this._level.game.hero;
        this.spr.get_anim().play(inf1.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this.startHolding = false;
        if (inf1.fxId != null) {
            var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, atk1.getCastSpeed());
            this._level.fx.attachToEntity(p, this, null, null);
        }
        var ang: Float = this.curTargetedShootAngle;
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 16711680);
        var shootStartX: Float = this.get_shootStartX();
        var shootStartY: Float = this.get_shootStartY();
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(14);
        a.addTag(19);
        var arBarrel: Array<Dynamic> = pr.Level.inlineL41(this._level.entitiesByClass, 51275);
        for (barrel in (cast arBarrel : Array<en.inter.ExplosiveBarrel>)) {
            if (barrel != null && barrel.isOnScreen) {
                var164 = (barrel.cx + barrel.xr) * 24.0;
                var172 = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                var52 = shootStartX + Math.cos(ang);
                var173 = shootStartY + Math.sin(ang);
                var178 = (var164 - shootStartX) * (var52 - shootStartX) + (var172 - shootStartY) * (var173 - shootStartY);
                var180 = shootStartX + ((var164 - shootStartX) * (var52 - shootStartX) + (var172 - shootStartY) * (var173 - shootStartY)) * (var52 - shootStartX);
                barrelTouchesLine = Math.sqrt((var164 - var180) * (var164 - var180) + (var172 - (shootStartY + var178 * (var173 - shootStartY))) * (var172 - (shootStartY + var178 * (var173 - shootStartY)))) <= barrel.radius + this.targetedShootWidth;
                if (barrelTouchesLine) {
                    tool.atk.AttackUtils.hit(a, barrel);
                }
            }
        }
        var arPulley: Array<Dynamic> = pr.Level.inlineL41(this._level.entitiesByClass, 29422);
        for (pulley in (cast arPulley : Array<en.ltrap.Pulley>)) {
            if (this.inBossRoom()) {
                break;
            }
            if (pulley != null) {
                pulleyPlate = pulley.triggerPlate;
                if (!pulleyPlate.active || pulleyPlate == null || !pulleyPlate.isOnScreen) {
                    continue;
                }
                var213 = (pulleyPlate.cx + pulleyPlate.xr) * 24.0;
                var223 = (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5;
                var225 = shootStartX + Math.cos(ang);
                var227 = shootStartY + Math.sin(ang);
                var234 = (var213 - shootStartX) * (var225 - shootStartX) + (var223 - shootStartY) * (var227 - shootStartY);
                var237 = shootStartX + ((var213 - shootStartX) * (var225 - shootStartX) + (var223 - shootStartY) * (var227 - shootStartY)) * (var225 - shootStartX);
                pulleyTouchesLine = Math.sqrt((var213 - var237) * (var213 - var237) + (var223 - (shootStartY + var234 * (var227 - shootStartY))) * (var223 - (shootStartY + var234 * (var227 - shootStartY)))) <= pulleyPlate.radius + this.targetedShootWidth;
                if (pulleyTouchesLine) {
                    tool.atk.AttackUtils.hit(a, pulleyPlate);
                    pulley.overrideSuspendedWeightSource(this);
                    var268 = (pulleyPlate.cx + pulleyPlate.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    hitDir = (var268 > 0.0 ? 1 : (var268 < 0.0 ? -1 : 0));
                    this._level.fx.pulleyExplosion((pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, 14063996, 16776960);
                    this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 50, hitDir);
                    this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, null, null, null);
                }
            }
        }
        var dist: Int = 1440;
        var var343: Int = this.get_shootStartX() - Std.int(Math.cos(ang) * dist);
        var shootStartY2: Int = this.get_shootStartY();
        var var75: Int = Std.int(Math.sin(ang) * dist);
        var farTarget: tool.FPoint = new tool.FPoint(var343, shootStartY2 - var75);
        var ptUnderLine: Array<Dynamic> = Bresenham.getFatLine(Math.floor(this.get_shootStartX() / 24.0), Math.floor(this.get_shootStartY() / 24.0), Math.floor(farTarget.x / 24.0), Math.floor(farTarget.y / 24.0), null);
        a.removeTag(19);
        var var376: Float = (hero.cx + hero.xr) * 24.0;
        var var385: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
        var var387: Float = shootStartX + Math.cos(ang);
        var var389: Float = shootStartY + Math.sin(ang);
        var var396: Float = (var376 - shootStartX) * (var387 - shootStartX) + (var385 - shootStartY) * (var389 - shootStartY);
        var var399: Float = shootStartX + ((var376 - shootStartX) * (var387 - shootStartX) + (var385 - shootStartY) * (var389 - shootStartY)) * (var387 - shootStartX);
        var heroTouchesLine: Bool = Math.sqrt((var376 - var399) * (var376 - var399) + (var385 - (shootStartY + var396 * (var389 - shootStartY))) * (var385 - (shootStartY + var396 * (var389 - shootStartY)))) <= hero.radius + this.targetedShootWidth;
        if (heroTouchesLine) {
            if ((hero.cx + hero.xr) * 24.0 < (this.cx + this.xr) * 24.0) {
                dir2 = this.dir;
                if (dir2 != -1) {
                    var435 = hero.cx + hero.xr;
                    if ((this.cx + this.xr) * 24.0 < var435 * 24.0) {
                        var447 = this.dir;
                        if (var447 == 1) {
                            tool.atk.AttackUtils.hit(a, hero);
                        }
                    }
                } else {
                    tool.atk.AttackUtils.hit(a, hero);
                }
            } else {
                var435 = hero.cx + hero.xr;
                if ((this.cx + this.xr) * 24.0 < var435 * 24.0) {
                    var447 = this.dir;
                    if (var447 == 1) {
                        tool.atk.AttackUtils.hit(a, hero);
                    }
                }
            }
        }
        for (pt in ptUnderLine) {
            var455 = this;
            var456 = var455._level;
            for (entity in var455._level.listCurrentQuadElements) {
                if (entity.cx == pt.x && entity.cy == pt.y) {
                    if (Std.is(entity, en.Mob)) {
                        a.onHit = __anon_27214;
                    }
                    tool.atk.AttackUtils.hit(a, entity);
                }
            }
        }
        this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y + 2.0, 16711680, 1.0, 2.0, 0.3);
        this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y - 2.0, 16711680, 1.0, 2.0, 0.3);
        this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16711680, 1.0, 2.0, 0.3);
        this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16772710, 1.0, 2.0, 0.5);
        killTargetedShootFx();
        this.isChargingTargetedShoot = false;
        var cd2: tool.Cooldown = this.cd;
        var var532: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(4194304);
        if (get2 == null || var532 >= get2.frames || !false) {
            if (var532 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var532;
                } else {
                    cdInst = new tool.Cooldown.CdInst(4194304, var532);
                    cd2.fastCheck.set(4194304, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk1.dynOnInterrupt = (this_) -> {
        this.isChargingTargetedShoot = false;
        killTargetedShootFx();
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("topDownShoot");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.dynOnChargeStart = () -> {
        var var31: LevelMap;
        var var102: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var ox: Int;
        var var108: LevelMap;
        var var111: en.mob.AmazonTactic;
        var cx2: Int;
        var var112: Int;
        if (this.curTarget == null) {
            return;
        }
        atk2.playChargeSfx(null, null, false, 0.0, null);
        this.hasGravity = false;
        this.gravity = 0.0;
        this.baseWeight = 0.0;
        this.lockAiS(1.5);
        this.spr.get_anim().play(inf2.chargeAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 100.0, null);
        if (this._level == null) {
            var31 = null;
        } else {
            var31 = this._level.map;
        }
        var targetGroundCy: Int = var31.getGroundY(this.cx, this.cy) + 1;
        var var101: Int = (Std.int(cast(inf2.props.distance, Float)) : Int) * 2 + 1;
        for (i in 0...var101) {
            var102 = inf2;
            props2 = var102.props;
            ox = (Std.int(cast(var102.props.distance, Float)) : Int) - i;
            if (this._level == null) {
                var108 = null;
            } else {
                var108 = this._level.map;
            }
            var111 = this;
            cx2 = var111.cx;
            var112 = var111.cx + ox;
            if (var112 < 0 || var112 >= var108.wid || targetGroundCy < 0 || targetGroundCy >= var108.hei || var108.collisions[var112 + targetGroundCy * var108.wid] & 1 != 0) {
                this._level.fx.tacticServantDiveAttackSign((this.cx + 0.5 + ox) * 24.0, targetGroundCy * 24, 16724787, inf2.charge, 0.7);
            }
        }
        this.targetedShootRowCounter = 0;
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var hero: en.Hero = this._level.game.hero;
        this.spr.get_anim().play(inf2.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        this.teleJump.interrupt();
        var cd2: tool.Cooldown = this.cd;
        var var58: Float = Math.ffloor(1.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1738539008);
        if (get2 == null || var58 >= get2.frames || !false) {
            if (var58 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var58;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1738539008, var58);
                    cd2.fastCheck.set(-1738539008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.bump(0.0, cast(inf2.props.speed, Float), null);
        var cd3: tool.Cooldown = this.cd;
        var var90: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2097152);
        if (get3 == null || var90 >= get3.frames || !false) {
            if (var90 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var90;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(2097152, var90);
                    cd3.fastCheck.set(2097152, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.collisionMode = CollisionMode.Normal;
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("airShoot");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect((cast 11) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
        var var59: en.Hero;
        var var71: Float;
        var sideDist: Float;
        var var17: en.Hero;
        var downDist: Float;
        var game2: pr.Game = this._level.game;
        if (game2.hero == null) {
            return;
        }
        this.startHolding = false;
        atk3.playChargeSfx(null, null, false, 0.0, null);
        this.airShoot = true;
        this.dirOnShootChargeStart = this.dir;
        this.airShootIsDownAnim = false;
        var var7: Bool = this.acrossBossRoomAirShootForced;
        if (var7) {
            var7 = this.acrossBossRoomAirShootVertical;
            if (var7) {
                this.airShootIsDownAnim = true;
            } else {
                var59 = this._level.game.hero;
                var71 = (var59.cx + var59.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                sideDist = (var71 < 0.0 ? -var71 : var71);
                var17 = this._level.game.hero;
                downDist = (var17.cy + var17.yr) * 24.0 - (this.cy + this.yr) * 24.0;
                this.airShootIsDownAnim = downDist > sideDist;
            }
        } else {
            var59 = this._level.game.hero;
            var71 = (var59.cx + var59.xr) * 24.0 - (this.cx + this.xr) * 24.0;
            sideDist = (var71 < 0.0 ? -var71 : var71);
            var17 = this._level.game.hero;
            downDist = (var17.cy + var17.yr) * 24.0 - (this.cy + this.yr) * 24.0;
            this.airShootIsDownAnim = downDist > sideDist;
        }
        var chargeAnimId: String = '${inf3.chargeAnim}${(this.airShootIsDownAnim ? "_down" : "_side")}';
        this.spr.get_anim().play(chargeAnimId, null, null).onEnd(this.holdBeforeShot);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        var chargeFxId: String = (this.airShootIsDownAnim ? "fxServanteBAtkBLoad_down" : "fxServanteBAtkBLoad_side");
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var117: Float = this.cx + this.xr;
        var var125: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var var135: Float = cast(inf3.chargeAnimSpd, Float) * atk3.getCastSpeed();
        this.amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, chargeFxId, var117 * 24.0, var125 * 24.0, dir2, false, true, 90, 1.0, var135);
        this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
        this.lookAt(this.aTarget);
        this.shootStarsFx = this._level.fx.chargeStar(this, inf3.charge, 11836390, null);
        var gameHero: en.Hero = this._level.game.hero;
        this.airShootTargetX = (gameHero.cx + gameHero.xr) * 24.0;
        var gameHero2: en.Hero = this._level.game.hero;
        this.airShootTargetY = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
        this.targetedShootRowCounter = 0;
        return;
    };
        atk3.dynOnExecute = (__anon_27219).bind(__ClosureCtx_12121.Ctx(this, inf3, atk3), _);
        atk3.dynOnInterrupt = function(r: Float) {
        if (this.amazonAirShootArrowFx != null) {
            this.amazonAirShootArrowFx.kill();
            this.amazonAirShootArrowFx.resetAnimCursor();
            this.amazonAirShootArrowFx = null;
        }
    };
        this.acrossBossRoomAirShootChance = cast(inf3.props.chance, Float);
        this.acrossBossRoomAirShootVertical = inf3.props.lock != (cast 0);
        this.bossRoomHitBeforeJump = Std.int(cast(inf3.props.triggerDelay2, Float) * this.maxLife);
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.chooseDestination = this.getSpotPosition;
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)) {
            var1.push(var8);
        }
        return var1;
    };
        this.teleJump.onJumpChargeStartCallback = function() {
        this.playingDelayTpAction = true;
        this.telejumping = true;
    };
        this.teleJump.dynOnInterrupt = function(r: Float) {
        this.playingDelayTpAction = false;
        this.telejumping = false;
        if (this.nextIsTPBool) {
            this.nextIsTPBool = false;
            this.tpAwayFromHero(0.15, true);
        }
    };
        this.teleJump.onJumpEndCallback = function() {
        this.telejumping = false;
        var arg0BossRoomJumpAway: Bool = this.bossRoomJumpAway;
        if (arg0BossRoomJumpAway) {
            this.bossRoomJumpAway = false;
            this.acrossBossRoomAirShootForced = true;
            this.teleJump.resetCoolDown();
        } else {
            if (this.acrossBossRoomAirShootForced) {
                this.acrossBossRoomAirShootForced = false;
                this.acrossBossRoomAirShootPlayed = true;
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("airShoot");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "airShoot";
        }
        var airShootAttack: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (airShootAttack.chargeF > 0.0) {
            airShootAttack.interrupt();
        }
        this.playingDelayTpAction = false;
        if (this.nextIsTPBool) {
            this.nextIsTPBool = false;
            this.tpAwayFromHero(0.15, true);
        }
        this.airShoot = false;
        this.shootStarsFx = null;
        if (this.amazonAirShootArrowFx != null) {
            this.amazonAirShootArrowFx.kill();
            this.amazonAirShootArrowFx.resetAnimCursor();
            this.amazonAirShootArrowFx = null;
        }
    };
    }

    public function updateShootFxLocations(): Void {
        var shootX: Float;
        var shootY: Float;
        if (!this.airShoot && !this.isChargingTargetedShoot) {
            return;
        }
        if (this.dir != this.dirOnShootChargeStart) {
            this.dirOnShootChargeStart = this.dir;
            this.flipShootsChargeFx();
        }
        if (this.shootStarsFx != null) {
            for (p in this.shootStarsFx) {
                shootX = this.get_shootX();
                shootY = this.get_shootY();
                p.x = shootX;
                p.y = shootY;
            }
        }
    }

    public function flipShootsChargeFx(): Void {
        if (this.amazonTargetedShootArrowFx != null) {
            this.amazonTargetedShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
        if (this.amazonAirShootArrowFx != null) {
            this.amazonAirShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
    }

    public function checkDiveAttackHit(): Void {
        var var84: Float;
        var var92: Float;
        var var99: Float;
        var infPower: Dynamic;
        var var110: Float;
        var typeof2: Type.ValueType;
        var var44: String;
        var var36: Array<Float>;
        var var126: Float;
        var var132: Float;
        var var137: Float;
        var var149: Float;
        var var162: Float;
        var var180: Float;
        var var196: Float;
        var var204: Float;
        var atkData: tool.atk.AttackData;
        var targetHeroCd: tool.Cooldown;
        var var243: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("topDownShoot");
        var atkX: Float = (this.cx + this.xr) * 24.0 + cast(inf.props.x, Float) * 24.0 * this.dir;
        var atkY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf.props.y, Float) * 24.0;
        var targetHero: en.Hero = this._level.game.hero;
        if (targetHero.canBeHitBy(this) && !targetHero.cd.fastCheck.exists(-1736441856) && targetHero._team != this._team) {
            if (targetHero.affects[3].length <= 0) {
                var84 = (targetHero.cx + targetHero.xr) * 24.0;
                var92 = (targetHero.cy + targetHero.yr) * 24.0 - targetHero.hei * 0.5;
                var99 = Math.sqrt((var84 - atkX) * (var84 - atkX) + (var92 - atkY) * (var92 - atkY));
                if (cast(inf.props.width, Float) * 24.0 + targetHero.radius >= var99) {
                    infPower = inf.power;
                    if (infPower == null) {
                        var110 = 0.0;
                    } else {
                        typeof2 = Type.typeof(infPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var110 = cast(infPower, Float);
                            case TBool:
                                var110 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(var33):
                                if (var33 != hl.types.ArrayBase) {
                                    if (var33 != String) {
                                        var110 = 0.0;
                                    } else {
                                        if (infPower == null) {
                                            var44 = null;
                                        } else {
                                            var44 = Std.string(infPower);
                                        }
                                        var110 = cast(Std.parseInt("0x" + var44.substr(1, 999)), Int);
                                    }
                                } else {
                                    var36 = infPower;
                                    if (var36.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var126 = var36[0];
                                            if (null == null) {
                                                var132 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var137 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var137;
                                                var132 = 0.9 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var149 = var126 * var132;
                                            if (Type.typeof(var36[0]) == Type.ValueType.TInt) {
                                                var162 = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0)));
                                            } else {
                                                var162 = var149;
                                            }
                                            var110 = var162;
                                        } else {
                                            var110 = var36[0];
                                        }
                                    } else {
                                        if (false) {
                                            var110 = (var36[0] + var36[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var180 = var36[0];
                                                var110 = var180 + Math.random() * (var36[1] - var180);
                                            } else {
                                                var196 = var36[0];
                                                var204 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var204;
                                                var110 = var196 + ((Std.int(var204) & 1073741823) : Int) % 10007 / 10007.0 * (var36[1] - var196);
                                            }
                                        }
                                    }
                                }
                            default:
                                var110 = 0.0;
                        }
                    }
                    atkData = tool.atk.AttackUtils.createFromMob(this, var110, null);
                    atkData.addTag(7);
                    tool.atk.AttackUtils.hit(atkData, targetHero);
                    if (atkData.hitResult != HitResult.Miss) {
                        targetHeroCd = targetHero.cd;
                        var243 = Math.ffloor(cast(inf.props.triggerDelay, Float) * targetHero.cd.baseFps * 1000.0) / 1000.0;
                        get2 = targetHeroCd.fastCheck.get(-1736441856);
                        if (get2 == null || var243 >= get2.frames || !false) {
                            if (var243 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    targetHeroCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    targetHeroCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var243;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-1736441856, var243);
                                    targetHeroCd.fastCheck.set(-1736441856, cdInst);
                                    targetHeroCd.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
                return;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
    }

    public override function onTouchGround(): Void {
        var var9: String;
        var var66: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cx: Int;
        var var30: LevelMap;
        var var119: Int;
        var var33: LevelMap;
        var cy2: Int;
        var var37: Bool;
        var oldSkill: OldSkill;
        var is2: Bool;
        var check: Bool;
        var var42: tool.skill.OldMobSkill;
        var delayer2: Delayer;
        var shockWaveHit2: ((Float, Float) -> Void);
        var groundY: Int;
        var var45: __ClosureCtx_12071;
        var var44: (Void -> Void);
        var var46: Float;
        var var180: LevelMap;
        var var184: Int;
        var var203: LevelMap;
        var cy3: Int;
        var var222: Bool;
        var oldSkill2: OldSkill;
        var is3: Bool;
        var check2: Bool;
        var var232: tool.skill.OldMobSkill;
        var delayer3: Delayer;
        var shockWaveHit3: ((Float, Float) -> Void);
        var groundY2: Int;
        var var250: __ClosureCtx_12071;
        var var251: (Void -> Void);
        super.onTouchGround();
        if (this.cd.fastCheck.exists(2097152)) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var9 = anim.stack[0].group;
            } else {
                var9 = null;
            }
            var66 = var9 != "atkCLand";
        } else {
            var66 = false;
        }
        if (var66) {
            this.checkDiveAttackHit();
            this.dy = 0.0;
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1738539008);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2097152);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            var cd4: tool.Cooldown = this.cd;
            var var94: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(4194304);
            if (get4 == null || var94 >= get4.frames || !false) {
                if (var94 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var94;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(4194304, var94);
                        cd4.fastCheck.set(4194304, cdInst);
                        cd4.cdList.push(cdInst);
                    }
                }
            }
            var dist: Int = Std.int(cast(super.getOldSkillInfos("topDownShoot").props.distance, Float));
            var var25: Int = dist + 1;
            for (d in 1...var25) {
                cx = this.cx + d * this.dir;
                if (this._level == null) {
                    var30 = null;
                } else {
                    var30 = this._level.map;
                }
                var119 = this.cy + 1;
                if (cx < 0 || cx >= var30.wid || var119 < 0 || var119 >= var30.hei || var30.collisions[cx + var119 * var30.wid] & 1 != 0) {
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
                    cy2 = this.cy;
                    var37 = cx < 0 || cx >= var33.wid || cy2 < 0 || cy2 >= var33.hei || var33.collisions[cx + cy2 * var33.wid] & 1 != 0;
                } else {
                    var37 = true;
                }
                if (var37) {
                    break;
                }
                oldSkill = super.getOldSkill("topDownShoot");
                is2 = Std.is(oldSkill, tool.skill.OldMobSkill);
                if (!is2) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                check = Std.is(oldSkill, tool.skill.OldMobSkill);
                if (check) {
                    var42 = (cast oldSkill : tool.skill.OldMobSkill);
                } else {
                    var42 = null;
                }
                delayer2 = var42.delayer;
                shockWaveHit2 = this.shockWaveHit;
                groundY = this._level.map.getGroundY(cx, this.cy);
                var45 = __ClosureCtx_12071.Ctx(shockWaveHit2, (cx + 0.5) * 24.0, (groundY + 1) * 24);
                var44 = () -> (switch (var45) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (var45) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (var45) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
                var46 = d;
                var46 *= 0.05;
                delayer2.addS(null, var44, var46);
            }
            var var175: Int = dist + 1;
            for (d in 1...var175) {
                cx = this.cx - d * this.dir;
                if (this._level == null) {
                    var180 = null;
                } else {
                    var180 = this._level.map;
                }
                var184 = this.cy + 1;
                if (cx < 0 || cx >= var180.wid || var184 < 0 || var184 >= var180.hei || var180.collisions[cx + var184 * var180.wid] & 1 != 0) {
                    if (this._level == null) {
                        var203 = null;
                    } else {
                        var203 = this._level.map;
                    }
                    cy3 = this.cy;
                    var222 = cx < 0 || cx >= var203.wid || cy3 < 0 || cy3 >= var203.hei || var203.collisions[cx + cy3 * var203.wid] & 1 != 0;
                } else {
                    var222 = true;
                }
                if (var222) {
                    break;
                }
                oldSkill2 = super.getOldSkill("topDownShoot");
                is3 = Std.is(oldSkill2, tool.skill.OldMobSkill);
                if (!is3) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                check2 = Std.is(oldSkill2, tool.skill.OldMobSkill);
                if (check2) {
                    var232 = (cast oldSkill2 : tool.skill.OldMobSkill);
                } else {
                    var232 = null;
                }
                delayer3 = var232.delayer;
                shockWaveHit3 = this.shockWaveHit;
                groundY2 = this._level.map.getGroundY(cx, this.cy);
                var250 = __ClosureCtx_12071.Ctx(shockWaveHit3, (cx + 0.5) * 24.0, (groundY2 + 1) * 24);
                var251 = () -> (switch (var250) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (var250) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (var250) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
                var46 = d;
                var46 *= 0.05;
                delayer3.addS(null, var251, var46);
            }
            this.spr.get_anim().play("atkCLand", null, null).stopOnLastFrame();
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                anim2.stack[anim2.stack.length - 1].speed = 0.5;
            }
            super.lockAiS(0.5);
            this.hasGravity = true;
            this.gravity = 0.065;
            this.baseWeight = 1.0;
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, super.getOldSkillInfos("topDownShoot").fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, false, 1.0, 1.0);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
        }
    }

    public function shockWaveHit(x: Float, y: Float): Void {
        var e: tool.Team.TeamIterator;
        var var40: Float;
        var var49: Float;
        var var26: Bool;
        var var66: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var82: Bool;
        this._level.fx.groundExplosion(x, y, 13117457, cast 0);
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var40 = (e1.cx + e1.xr) * 24.0;
            var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var40 - x) * (var40 - x) + (var49 - y) * (var49 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var60: Float = cast(super.getOldSkillInfos("topDownShoot").props.triggerDelay, Float) * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(-1736441856)) {
                    var26 = true;
                } else {
                    var66 = Math.ffloor(var60 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(-1736441856);
                    if (get2 == null || var66 >= get2.frames || !false) {
                        if (var66 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var66;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1736441856, var66);
                                e1Cd.fastCheck.set(-1736441856, cdInst);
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
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("topDownShoot").power, null);
                a.addTag(7);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function teleportIf(): Bool {
        var var4: Float;
        var var14: Float;
        var var20: Float;
        var var33: Float;
        if (this.nemesisTarget != null && super.get_pf() != null || this.forcedTp) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var4 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var14 = 99999.0;
                } else {
                    var20 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var14 = var20 * var20 + var33 * var33;
                }
                var4 = Math.sqrt(var14);
            }
            if (14.0 < var4 || this.forcedTp) {
                return true;
            }
        }
        return false;
    }

    public override function getNextIsTpWaitTime(): Float {
        return (this.manager.activeAmazon.length != 1 && super.get_inBossFight() ? 1.2 : 0.35);
    }

    public function holdBeforeShot(): Void {
        var var6: String;
        var holdFxId: String;
        var var5: String;
        this.spr.get_anim().stopWithStateAnims();
        this.startHolding = true;
        if (this.airShoot) {
            var holdAnimId: String = (this.airShootIsDownAnim ? "atkBHold_down" : "atkBHold_side");
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var6 = anim.stack[0].group;
            } else {
                var6 = null;
            }
            if (var6 != holdAnimId) {
                this.spr.get_anim().play(holdAnimId, null, null).loop(null);
            }
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                holdFxId = (this.airShootIsDownAnim ? "fxServanteBAtkBHold_down" : "fxServanteBAtkBHold_side");
                this.amazonAirShootArrowFx = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, holdFxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, 1.0);
                this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
            }
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                var5 = anim2.stack[0].group;
            } else {
                var5 = null;
            }
            if (var5 != "atkAHold") {
                this.spr.get_anim().play("atkAHold", null, null).loop(null);
            }
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteBAtkAHold", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, false, 1.0, 1.0);
        }
        if (this.airShoot) {
            return;
        }
        var dist: Int = 20;
        var var37: Int = this.get_shootStartX() - Std.int(Math.cos(this.angle) * dist);
        var var39: Int = this.get_shootStartY() - Std.int(Math.sin(this.angle) * dist);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        this._level.fx.tailLineSlash(this.get_shootX(), this.get_shootY(), var37, var39, 3355647, 1.0, 2.0, 1.0, this.holdBeforeShootParticleUpdate);
    }

    public function holdBeforeShootParticleUpdate(lineParticle: HParticle): Void {
        lineParticle.rotation = this.angle + 3.141592653589793;
        lineParticle.x = this.get_shootStartX();
        lineParticle.y = this.get_shootStartY();
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var62: Float;
        var var68: Float;
        var var81: Float;
        var var16: LevelMap;
        var var108: Bool;
        var var109: Bool;
        var var25: Null<Int>;
        var var2: Entity;
        var var29: Bool;
        var var112: LevelMap;
        var eCx2: Int;
        var eCy2: Int;
        var var191: LevelMap;
        var var21: LevelMap;
        var var40: Bool;
        var var277: LevelMap;
        var var279: Int;
        var var282: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var290: Int;
        var var296: LevelMap;
        var var38: LevelMap;
        var var44: Bool;
        var var387: LevelMap;
        var var389: Int;
        var var392: Int;
        var var45: Bool;
        var var397: SpotFlags;
        var var401: Int;
        var var406: Bool;
        var var416: Int;
        var var417: Int;
        var var52: Int;
        var var429: LevelMap;
        var wid2: Int;
        var var448: Bool;
        var wid3: Int;
        var var462: LevelMap;
        var var58: Bool;
        var var516: LevelMap;
        var var518: Int;
        var wid4: Int;
        var var521: Int;
        var var60: Bool;
        var var526: SpotFlags;
        var var530: Int;
        var var536: Int;
        var var542: Int;
        var var545: LevelMap;
        var wid5: Int;
        var var567: Bool;
        var wid6: Int;
        var var581: LevelMap;
        var var636: Bool;
        var var638: LevelMap;
        var var640: Int;
        var wid7: Int;
        var var643: Int;
        var var646: Bool;
        var var649: SpotFlags;
        var var653: Int;
        var var659: Int;
        var var61: ((Int, Int) -> Bool);
        var var671: Int;
        var var673: Int;
        var var698: Int;
        var var708: Int;
        if (e == null) {
            var3 = 99999.0;
        } else {
            if (e == null) {
                var62 = 99999.0;
            } else {
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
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
        if (var108) {
            var109 = false;
            var25 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var29 = false;
            } else {
                if (this._level == null) {
                    var112 = null;
                } else {
                    var112 = this._level.map;
                }
                eCx2 = e.cx;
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
            if (this._level == null) {
                var191 = null;
            } else {
                var191 = this._level.map;
            }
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
            if (!var40) {
                if (this._level == null) {
                    var277 = null;
                } else {
                    var277 = this._level.map;
                }
                var279 = cast(var25, Int);
                var282 = var153 + var166 * var277.wid;
                if (var282 >= var277.fastSpots.length) {
                    var42 = false;
                } else {
                    var43 = var277.fastSpots[var282];
                    if (var43 != null) {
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
            if (var42) {
                if (this._level == null) {
                    var296 = null;
                } else {
                    var296 = this._level.map;
                }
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
                if (!var44) {
                    if (this._level == null) {
                        var387 = null;
                    } else {
                        var387 = this._level.map;
                    }
                    var389 = cast(var25, Int);
                    var392 = var175 + var188 * var387.wid;
                    if (var392 >= var387.fastSpots.length) {
                        var45 = false;
                    } else {
                        var397 = var387.fastSpots[var392];
                        if (var397 != null) {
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
                var416 = var189;
                var189 = var33;
                var33 = var416;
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
                var52 = var33 + 1;
                for (var427 in var189...var52) {
                    if (var2._level == null) {
                        var429 = null;
                    } else {
                        var429 = var2._level.map;
                    }
                    if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                        if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                            wid2 = var429.wid;
                            var448 = var429.collisions[var49 + var427 * var429.wid] & 1 != 0;
                        } else {
                            var448 = true;
                        }
                        if (var448) {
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
                    if (!var58) {
                        if (var2._level == null) {
                            var516 = null;
                        } else {
                            var516 = var2._level.map;
                        }
                        var518 = cast(var25, Int);
                        wid4 = var516.wid;
                        var521 = var49 + var427 * var516.wid;
                        if (var521 >= var516.fastSpots.length) {
                            var60 = false;
                        } else {
                            var526 = var516.fastSpots[var521];
                            if (var526 != null) {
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
                    var536 = var425 - var421;
                    var425 = var536;
                    if (var536 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            } else {
                var542 = var33 + 1;
                for (var543 in var189...var542) {
                    if (var2._level == null) {
                        var545 = null;
                    } else {
                        var545 = var2._level.map;
                    }
                    if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                        if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                            wid5 = var545.wid;
                            var567 = var545.collisions[var543 + var49 * var545.wid] & 1 != 0;
                        } else {
                            var567 = true;
                        }
                        if (var567) {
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
                    if (!var636) {
                        if (var2._level == null) {
                            var638 = null;
                        } else {
                            var638 = var2._level.map;
                        }
                        var640 = cast(var25, Int);
                        wid7 = var638.wid;
                        var643 = var543 + var49 * var638.wid;
                        if (var643 >= var638.fastSpots.length) {
                            var646 = false;
                        } else {
                            var649 = var638.fastSpots[var643];
                            if (var649 != null) {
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
        if (var109) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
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

    public function scream(): Void {
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_t_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var78: Int;
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088) && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.teleJump.updateJump();
        }
        if (!this.cd.fastCheck.exists(1061158912) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this._level.game.hasCinematic() && !this.playingDeathAnim && !this.playingPotionAnim) {
            if (this.needResetFromPos) {
                this.teleJump.jumpData.jumpFrom.x = (this.cx + this.xr) * 24.0;
                this.teleJump.jumpData.jumpFrom.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this.needResetFromPos = false;
            }
            this.teleJump.updateJump();
        } else {
            this.needResetFromPos = true;
            if (super.inBossRoom() && !this.acrossBossRoomAirShootForced) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(73400320);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (!this.cd.fastCheck.exists(1061158912) && !this.playingDeathAnim && !this.playingPotionAnim) {
                    this.teleJump.updateJump();
                }
            }
        }
        if (!this.get_avoidLookTowardHero()) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var78 = this.dir;
            } else {
                var78 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var91: Int = (var78 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var91) {
                this.onDirChange(var91);
            }
            this.dir = var91;
        }
        this.updateShootFxLocations();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var65: Bool;
        var var73: Float;
        var var74: Float;
        var var81: Float;
        var var94: Float;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1738539008)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var9 = true;
            } else {
                var49 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || var49 >= get2.frames || !false) {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var49);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var65 = !var9;
        } else {
            var65 = false;
        }
        if (var65) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
        if (this.cd.fastCheck.exists(2097152)) {
            this.checkDiveAttackHit();
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var73 = 99999.0;
        } else {
            if (gameHero == null) {
                var74 = 99999.0;
            } else {
                var81 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var94 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var74 = var81 * var81 + var94 * var94;
            }
            var73 = Math.sqrt(var74);
        }
        var distToHero: Float = Math.abs(var73);
        if (distToHero > 40.0 && this.didIntroduce && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" && !this.forcedTp && !this.cd.fastCheck.exists(1061158912) && !this.manager.noChase && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(1048576000) && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic()) {
            this.forcedTp = true;
            this.teleJump.interrupt();
            var oldSkill: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    }

    public override function destroy(): Void {
        this.amazonTargetFxBig = null;
        this.amazonTargetFxMedium = null;
        this.amazonTargetFxLittle = null;
        super.destroy();
    }

    public function getSpotPosition(): { var x: Int; var y: Int; } {
        var targetSpotMarker: Marker;
        var gameHero: en.Hero;
        var var9: Room;
        var var11: LevelMap;
        var var68: Int;
        var gameHero2: en.Hero;
        var var72: Room;
        var var74: LevelMap;
        var gameHero3: en.Hero;
        var var82: Room;
        var var84: LevelMap;
        var var90: Int;
        var gameHero4: en.Hero;
        var var18: { var x: Int; var y: Int; };
        var var94: Room;
        var var96: LevelMap;
        var checkSpot: tool.CPoint;
        var gameHero5: en.Hero;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var140: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var143: Float;
        var hei2: Float;
        var var146: Float;
        var var150: Float;
        var var153: Float;
        var selectSpot: (Void -> Void);
        var ang: Float;
        var gameHero6: en.Hero;
        var var199: Float;
        var gameHero7: en.Hero;
        var var210: Float;
        var checkLineCenterX: Float;
        var checkLineCenterY: Float;
        var checkLineAngle: Float;
        var var54: Float;
        var var213: Float;
        var var218: Float;
        var var220: Float;
        if (super.inBossRoom()) {
            if (this.bossRoomJumpAway) {
                targetSpotMarker = this.acrossBossRoomAirShootStartSpot;
            } else {
                targetSpotMarker = this.acrossBossRoomAirShootTargetSpot;
            }
            if (targetSpotMarker != null) {
                gameHero = this._level.game.hero;
                if (gameHero._level == null) {
                    var9 = null;
                } else {
                    if (gameHero._level == null) {
                        var11 = null;
                    } else {
                        var11 = gameHero._level.map;
                    }
                    var9 = var11.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var68 = var9.x + targetSpotMarker.cx;
                gameHero2 = this._level.game.hero;
                if (gameHero2._level == null) {
                    var72 = null;
                } else {
                    if (gameHero2._level == null) {
                        var74 = null;
                    } else {
                        var74 = gameHero2._level.map;
                    }
                    var72 = var74.getRoomAt(gameHero2.cx, gameHero2.cy);
                }
                this.currentSpot = new tool.CPoint(var68, var72.y + targetSpotMarker.cy);
                gameHero3 = this._level.game.hero;
                if (gameHero3._level == null) {
                    var82 = null;
                } else {
                    if (gameHero3._level == null) {
                        var84 = null;
                    } else {
                        var84 = gameHero3._level.map;
                    }
                    var82 = var84.getRoomAt(gameHero3.cx, gameHero3.cy);
                }
                var90 = var82.x + targetSpotMarker.cx;
                gameHero4 = this._level.game.hero;
                var18 = cast {};
                var18.x = var90;
                if (gameHero4._level == null) {
                    var94 = null;
                } else {
                    if (gameHero4._level == null) {
                        var96 = null;
                    } else {
                        var96 = gameHero4._level.map;
                    }
                    var94 = var96.getRoomAt(gameHero4.cx, gameHero4.cy);
                }
                var18.y = var94.y + targetSpotMarker.cy;
                return var18;
            }
        }
        var minPreferredDistance: Int = 6;
        var maxPreferredDistance: Int = 12;
        var maxPreferredUpDist: Int = 6;
        var heroOnTrajectoryCheckWidth: Int = 120;
        var bestSpotDistanceFromHero: Array<Float> = [999.0];
        var bestSpotDistanceUpFromHero: Array<Float> = [999.0];
        var bestSpotIndex: Array<Int> = [-1];
        var bestSpotHasHeroOnTrajectory: Bool = true;
        var oldSpot: tool.CPoint = this.currentSpot;
        var checkHeroDistToSpot: Float = 0.0;
        var checkHeroDistUpToSpot: Array<Float> = [0.0];
        var checkSpotHasHeroOnTrajectory: Bool = true;
        var checkLine: { var angle: Float; var centerX: Float; var centerY: Float; } = null;
        var isInIdealRange: ((Float) -> Bool) = (__anon_27230).bind(__ClosureCtx_6337.Ctx(minPreferredDistance, maxPreferredDistance), _);
        var spawnSpotsLength: Int = this.spawnSpots.length;
        for (i in 0...spawnSpotsLength) {
            checkSpot = this.spawnSpots[i];
            if (oldSpot.cx == checkSpot.cx && oldSpot.cy == checkSpot.cy) {
                continue;
            }
            gameHero5 = this._level.game.hero;
            cx2 = gameHero5.cx;
            cx3 = gameHero5.cx;
            xr2 = gameHero5.xr;
            var140 = cx3 + gameHero5.xr;
            cy2 = gameHero5.cy;
            cy3 = gameHero5.cy;
            yr2 = gameHero5.yr;
            var143 = cy3 + gameHero5.yr;
            hei2 = gameHero5.hei;
            var146 = var143 - 0.020833333333333332 * gameHero5.hei;
            var150 = checkSpot.cx + 0.5;
            var153 = checkSpot.cy + 0.5;
            checkHeroDistToSpot = Math.sqrt((var140 - var150) * (var140 - var150) + (var146 - var153) * (var146 - var153));
            selectSpot = () -> {
        var var1: Array<Float> = bestSpotDistanceFromHero;
        var1[0] = checkHeroDistToSpot;
        var var7: Array<Int> = bestSpotIndex;
        var7[0] = i;
        this.currentSpot = checkSpot;
        var var19: Array<Float> = bestSpotDistanceUpFromHero;
        var19[0] = checkHeroDistUpToSpot[0];
        return;
    };
            if (bestSpotIndex[0] == -1) {
                selectSpot();
            } else {
                if (isInIdealRange(bestSpotDistanceFromHero[0])) {
                    if (isInIdealRange(checkHeroDistToSpot)) {
                        ang = Math.atan2(this.cy - 1 - (checkSpot.cy - 1), this.cx - checkSpot.cx);
                        checkLine = { centerX: this.cx, centerY: this.cy - 1, angle: ang };
                        gameHero6 = this._level.game.hero;
                        var199 = (gameHero6.cx + gameHero6.xr) * 24.0;
                        gameHero7 = this._level.game.hero;
                        var210 = (gameHero7.cy + gameHero7.yr) * 24.0 - gameHero7.hei * 0.5;
                        checkLineCenterX = checkLine.centerX;
                        checkLineCenterY = checkLine.centerY;
                        checkLineAngle = checkLine.angle;
                        var54 = checkLineCenterX + Math.cos(checkLineAngle);
                        var213 = checkLineCenterY + Math.sin(checkLineAngle);
                        var218 = (var199 - checkLineCenterX) * (var54 - checkLineCenterX) + (var210 - checkLineCenterY) * (var213 - checkLineCenterY);
                        var220 = checkLineCenterX + ((var199 - checkLineCenterX) * (var54 - checkLineCenterX) + (var210 - checkLineCenterY) * (var213 - checkLineCenterY)) * (var54 - checkLineCenterX);
                        checkSpotHasHeroOnTrajectory = Math.sqrt((var199 - var220) * (var199 - var220) + (var210 - (checkLineCenterY + var218 * (var213 - checkLineCenterY))) * (var210 - (checkLineCenterY + var218 * (var213 - checkLineCenterY)))) <= this._level.game.hero.radius + heroOnTrajectoryCheckWidth;
                        if (checkSpotHasHeroOnTrajectory == bestSpotHasHeroOnTrajectory) {
                            checkHeroDistUpToSpot[0] = -(checkSpot.cy - this._level.game.hero.cy);
                            if (maxPreferredUpDist < checkHeroDistUpToSpot[0] && bestSpotDistanceUpFromHero[0] > 0.0 && bestSpotDistanceUpFromHero[0] < maxPreferredUpDist) {
                                continue;
                            }
                            if (checkSpot.cy < this.currentSpot.cy) {
                                selectSpot();
                            }
                        } else {
                            if (bestSpotHasHeroOnTrajectory) {
                                bestSpotHasHeroOnTrajectory = false;
                                selectSpot();
                            }
                        }
                    }
                } else {
                    if (bestSpotDistanceFromHero[0] < minPreferredDistance) {
                        if (checkHeroDistToSpot < maxPreferredDistance && bestSpotDistanceFromHero[0] < checkHeroDistToSpot) {
                            selectSpot();
                        }
                    } else {
                        if (checkHeroDistToSpot < bestSpotDistanceFromHero[0]) {
                            selectSpot();
                        }
                    }
                }
            }
        }
        if (oldSpot.cx == this.currentSpot.cx && oldSpot.cy == this.currentSpot.cy) {
            return null;
        }
        return { x: this.currentSpot.cx, y: this.currentSpot.cy };
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public function getShootingTarget(): tool.CPoint {
        var distSelfToHero: Float;
        var var28: Room;
        var var29: LevelMap;
        var var101: Room;
        var var103: LevelMap;
        var var110: en.Hero;
        var var112: Room;
        var var114: LevelMap;
        var var34: en.Hero;
        var var121: Room;
        var var123: LevelMap;
        var var35: Bool;
        var pulleyPressurePlate: en.inter.PulleyAttachPoint;
        var distSelfToPulley: Float;
        var var139: Float;
        var var149: Float;
        var var155: Float;
        var var163: Float;
        var zone: Int;
        var safeDistFromHero: Bool;
        var gameHero3: en.Hero;
        var var233: Float;
        var lateralDistHeroToPulley: Float;
        var gameHero2: en.Hero;
        var distHeroToPulley: Float;
        var var188: Float;
        var var198: Float;
        var var204: Float;
        var var214: Float;
        var var49: en.ltrap.Pulley;
        var targetPoint: tool.CPoint;
        var var241: Room;
        var var243: LevelMap;
        var var248: Room;
        var var250: LevelMap;
        var var259: en.Hero;
        var var261: Room;
        var var263: LevelMap;
        var var269: en.Hero;
        var var271: Room;
        var var273: LevelMap;
        var var56: Bool;
        var distSelfToBarrel: Float;
        var var294: Float;
        var var304: Float;
        var var310: Float;
        var var320: Float;
        var gameHero4: en.Hero;
        var distHeroToBarrel: Float;
        var var346: Float;
        var var356: Float;
        var var362: Float;
        var var372: Float;
        var heroMaxDistToBarrel: Int;
        var var62: Entity;
        this.curTargetIsHero = false;
        this.curTargetEntity = null;
        var decisionIsHigh: Bool = Math.random() > 0.5;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            distSelfToHero = 99999.0;
        } else {
            var var67: Float = (this.cx + this.xr) * 24.0;
            var var75: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var81: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var var89: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            distSelfToHero = Math.sqrt((var67 - var81) * (var67 - var81) + (var75 - var89) * (var75 - var89));
        }
        var skillRange: Null<Int> = super.getOldSkillInfos("shoot").props.range;
        var heroSafeDistanceOffset: Int = 192;
        var checkHeroSafeDist: ((Entity, Float, Bool) -> Bool) = (__anon_27232).bind(__ClosureCtx_12139.Ctx(distSelfToHero, heroSafeDistanceOffset), _, _, _);
        var getEntityZone: ((Entity, Int, Int, Int) -> Int) = function(entity: Entity, lowY: Int, middleY: Int, highY: Int): Int {
        var verticalDistToHero: Int = entity.cy - this._level.game.hero.cy;
        if (verticalDistToHero < highY) {
            return -2;
        }
        if (verticalDistToHero >= highY && verticalDistToHero < middleY) {
            return -1;
        }
        return (verticalDistToHero >= middleY && lowY >= verticalDistToHero ? 0 : 1);
    };
        var isFarEnough: ((Float, ?Null<Float>) -> Bool) = (distSelfToEntity, safeDist = 60.0) -> distSelfToEntity >= safeDist;
        var isAtAttackRange: ((Float, Bool) -> Bool) = (this_, distSelfToEntity) -> this_ <= (cast(skillRange, Int) : Int) * 24 * (distSelfToEntity ? 1.5 : 1.0) * (this.insideRoom() ? 1.5 : 1.0);
        if (this._level == null) {
            var28 = null;
        } else {
            if (this._level == null) {
                var29 = null;
            } else {
                var29 = this._level.map;
            }
            var28 = var29.getRoomAt(this.cx, this.cy);
        }
        if (var28 != null) {
            if (this._level == null) {
                var101 = null;
            } else {
                if (this._level == null) {
                    var103 = null;
                } else {
                    var103 = this._level.map;
                }
                var101 = var103.getRoomAt(this.cx, this.cy);
            }
            var hasMarker2: Bool = var101.hasMarker("Pulley", null);
            if (!hasMarker2) {
                var110 = this._level.game.hero;
                if (var110._level == null) {
                    var112 = null;
                } else {
                    if (var110._level == null) {
                        var114 = null;
                    } else {
                        var114 = var110._level.map;
                    }
                    var112 = var114.getRoomAt(var110.cx, var110.cy);
                }
                if (var112 != null) {
                    var34 = this._level.game.hero;
                    if (var34._level == null) {
                        var121 = null;
                    } else {
                        if (var34._level == null) {
                            var123 = null;
                        } else {
                            var123 = var34._level.map;
                        }
                        var121 = var123.getRoomAt(var34.cx, var34.cy);
                    }
                    var35 = var121.hasMarker("Pulley", null);
                } else {
                    var35 = false;
                }
            } else {
                var35 = true;
            }
        } else {
            var110 = this._level.game.hero;
            if (var110._level == null) {
                var112 = null;
            } else {
                if (var110._level == null) {
                    var114 = null;
                } else {
                    var114 = var110._level.map;
                }
                var112 = var114.getRoomAt(var110.cx, var110.cy);
            }
            if (var112 != null) {
                var34 = this._level.game.hero;
                if (var34._level == null) {
                    var121 = null;
                } else {
                    if (var34._level == null) {
                        var123 = null;
                    } else {
                        var123 = var34._level.map;
                    }
                    var121 = var123.getRoomAt(var34.cx, var34.cy);
                }
                var35 = var121.hasMarker("Pulley", null);
            } else {
                var35 = false;
            }
        }
        if (var35) {
            var arPulley: Array<en.ltrap.Pulley> = pr.Level.inlineL41(this._level.entitiesByClass, 29422);
            var selectedClosePulley: en.ltrap.Pulley = null;
            var selectedClosePulleyMinDist: Float = 0.0;
            var selectedHighPulley: en.ltrap.Pulley = null;
            var selectedHighPulleyMinDist: Float = 0.0;
            var pulleysLowZoneY: Int = 2;
            var pulleysMediumZoneY: Int = -4;
            var pulleysHighZoneY: Int = -8;
            var maxHeroDistanceFromClosePulley: Int = 144;
            var maxHeroDistanceFromHighPulley: Int = 288;
            for (pulley in arPulley) {
                if (pulley.triggered) {
                    continue;
                }
                pulleyPressurePlate = pulley.triggerPlate;
                if (pulleyPressurePlate == null) {
                    distSelfToPulley = 99999.0;
                } else {
                    var139 = (this.cx + this.xr) * 24.0;
                    var149 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var155 = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                    var163 = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                    distSelfToPulley = Math.sqrt((var139 - var155) * (var139 - var155) + (var149 - var163) * (var149 - var163));
                }
                if (!isAtAttackRange(distSelfToPulley, true) || !isFarEnough(distSelfToPulley)) {
                    continue;
                }
                zone = getEntityZone(pulleyPressurePlate, pulleysLowZoneY, pulleysMediumZoneY, pulleysHighZoneY);
                if (zone >= -1 && zone <= 0) {
                    safeDistFromHero = checkHeroSafeDist(pulleyPressurePlate, distSelfToPulley, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
                    if (zone != -1) {
                        if (zone != 0) {
                            continue;
                        }
                        gameHero3 = this._level.game.hero;
                        var233 = (gameHero3.cx + gameHero3.xr) * 24.0 - pulley.get_ballCenterX();
                        lateralDistHeroToPulley = (var233 < 0.0 ? -var233 : var233);
                        if (lateralDistHeroToPulley < maxHeroDistanceFromClosePulley && (lateralDistHeroToPulley < selectedClosePulleyMinDist || selectedClosePulley == null)) {
                            selectedClosePulley = pulley;
                        }
                    } else {
                        gameHero2 = this._level.game.hero;
                        if (pulleyPressurePlate == null) {
                            distHeroToPulley = 99999.0;
                        } else {
                            var188 = (gameHero2.cx + gameHero2.xr) * 24.0;
                            var198 = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                            var204 = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                            var214 = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                            distHeroToPulley = Math.sqrt((var188 - var204) * (var188 - var204) + (var198 - var214) * (var198 - var214));
                        }
                        if (distHeroToPulley < maxHeroDistanceFromHighPulley && (distHeroToPulley < selectedHighPulleyMinDist || selectedHighPulley == null)) {
                            selectedHighPulley = pulley;
                        }
                    }
                }
            }
            var pickedPulley: en.ltrap.Pulley = null;
            if (selectedClosePulley != null && selectedHighPulley != null) {
                if (decisionIsHigh) {
                    var49 = selectedHighPulley;
                } else {
                    var49 = selectedClosePulley;
                }
                pickedPulley = var49;
            } else {
                if (selectedClosePulley != null) {
                    pickedPulley = selectedClosePulley;
                } else {
                    if (selectedHighPulley != null) {
                        pickedPulley = selectedHighPulley;
                    }
                }
            }
            if (pickedPulley != null) {
                this.curTargetEntity = pickedPulley.triggerPlate;
                targetPoint = new tool.CPoint(pickedPulley.triggerPlate.cx, pickedPulley.triggerPlate.cy);
                return targetPoint;
            }
        }
        if (this._level == null) {
            var241 = null;
        } else {
            if (this._level == null) {
                var243 = null;
            } else {
                var243 = this._level.map;
            }
            var241 = var243.getRoomAt(this.cx, this.cy);
        }
        if (var241 != null) {
            if (this._level == null) {
                var248 = null;
            } else {
                if (this._level == null) {
                    var250 = null;
                } else {
                    var250 = this._level.map;
                }
                var248 = var250.getRoomAt(this.cx, this.cy);
            }
            var hasMarker3: Bool = var248.hasMarker("Barrel", null);
            if (!hasMarker3) {
                var259 = this._level.game.hero;
                if (var259._level == null) {
                    var261 = null;
                } else {
                    if (var259._level == null) {
                        var263 = null;
                    } else {
                        var263 = var259._level.map;
                    }
                    var261 = var263.getRoomAt(var259.cx, var259.cy);
                }
                if (var261 != null) {
                    var269 = this._level.game.hero;
                    if (var269._level == null) {
                        var271 = null;
                    } else {
                        if (var269._level == null) {
                            var273 = null;
                        } else {
                            var273 = var269._level.map;
                        }
                        var271 = var273.getRoomAt(var269.cx, var269.cy);
                    }
                    var56 = var271.hasMarker("Barrel", null);
                } else {
                    var56 = false;
                }
            } else {
                var56 = true;
            }
        } else {
            var259 = this._level.game.hero;
            if (var259._level == null) {
                var261 = null;
            } else {
                if (var259._level == null) {
                    var263 = null;
                } else {
                    var263 = var259._level.map;
                }
                var261 = var263.getRoomAt(var259.cx, var259.cy);
            }
            if (var261 != null) {
                var269 = this._level.game.hero;
                if (var269._level == null) {
                    var271 = null;
                } else {
                    if (var269._level == null) {
                        var273 = null;
                    } else {
                        var273 = var269._level.map;
                    }
                    var271 = var273.getRoomAt(var269.cx, var269.cy);
                }
                var56 = var271.hasMarker("Barrel", null);
            } else {
                var56 = false;
            }
        }
        if (var56) {
            var arBarrel: Array<en.inter.ExplosiveBarrel> = pr.Level.inlineL41(this._level.entitiesByClass, 51275);
            var selectedCloseBarrel: en.inter.ExplosiveBarrel = null;
            var selectedCloseBarrelMinDist: Float = 0.0;
            var selectedHighBarrel: en.inter.ExplosiveBarrel = null;
            var selectedHighBarrelMinDist: Float = 0.0;
            var barrelsLowZoneY: Int = 2;
            var barrelsMediumZoneY: Int = -4;
            var barrelsHighZoneY: Int = -8;
            var maxHeroDistanceFromCloseBarrel: Int = 144;
            var maxHeroDistanceFromHighBarrel: Int = 288;
            for (barrel in arBarrel) {
                if (barrel == null) {
                    distSelfToBarrel = 99999.0;
                } else {
                    var294 = (this.cx + this.xr) * 24.0;
                    var304 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var310 = (barrel.cx + barrel.xr) * 24.0;
                    var320 = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                    distSelfToBarrel = Math.sqrt((var294 - var310) * (var294 - var310) + (var304 - var320) * (var304 - var320));
                }
                if (!isAtAttackRange(distSelfToBarrel, true) || !isFarEnough(distSelfToBarrel)) {
                    continue;
                }
                zone = getEntityZone(barrel, barrelsLowZoneY, barrelsMediumZoneY, barrelsHighZoneY);
                if (zone >= -1 && zone <= 0) {
                    safeDistFromHero = checkHeroSafeDist(barrel, distSelfToBarrel, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
                    gameHero4 = this._level.game.hero;
                    if (barrel == null) {
                        distHeroToBarrel = 99999.0;
                    } else {
                        var346 = (gameHero4.cx + gameHero4.xr) * 24.0;
                        var356 = (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5;
                        var362 = (barrel.cx + barrel.xr) * 24.0;
                        var372 = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                        distHeroToBarrel = Math.sqrt((var346 - var362) * (var346 - var362) + (var356 - var372) * (var356 - var372));
                    }
                    if (zone == 0) {
                        heroMaxDistToBarrel = maxHeroDistanceFromCloseBarrel;
                    } else {
                        heroMaxDistToBarrel = maxHeroDistanceFromHighBarrel;
                    }
                    if (heroMaxDistToBarrel < distHeroToBarrel) {
                        continue;
                    }
                    if (zone != -1) {
                        if (zone != 0 || !(distHeroToBarrel < selectedCloseBarrelMinDist) && selectedCloseBarrel != null) {
                            continue;
                        }
                        selectedCloseBarrel = barrel;
                    } else {
                        if (!(distHeroToBarrel < selectedHighBarrelMinDist) && selectedHighBarrel != null) {
                            continue;
                        }
                        selectedHighBarrel = barrel;
                    }
                }
            }
            var pickedBarrel: Entity = null;
            if (selectedCloseBarrel != null && selectedHighBarrel != null) {
                if (decisionIsHigh) {
                    var62 = selectedHighBarrel;
                } else {
                    var62 = selectedCloseBarrel;
                }
                pickedBarrel = var62;
            } else {
                if (selectedCloseBarrel != null) {
                    pickedBarrel = selectedCloseBarrel;
                } else {
                    if (selectedHighBarrel != null) {
                        pickedBarrel = selectedHighBarrel;
                    }
                }
            }
            if (pickedBarrel != null) {
                this.curTargetEntity = pickedBarrel;
                return new tool.CPoint(pickedBarrel.cx, pickedBarrel.cy);
            }
        }
        if (isAtAttackRange(distSelfToHero, false)) {
            this.curTargetIsHero = true;
            this.curTargetEntity = this._level.game.hero;
            return new tool.CPoint(this.curTargetEntity.cx, this.curTargetEntity.cy - 1);
        }
        return null;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function behaviourAi(): Void {
        if (this.didIntroduce) {
            if (this.manager.activeAmazon.length == 1) {
                this.behaviourAloneBossFight();
            } else {
                this.defaultBehaviour();
            }
        }
    }

    public function behaviourAloneBossFight(): Void {
        var var38: String;
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !super.insideRoom() && !this.cd.fastCheck.exists(1056964608) && !this.cd.fastCheck.exists(-1744830464)) {
            super.tpInsideBossRoom(0.1);
            return;
        }
        if (this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1734344704)) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var38 = anim.stack[0].group;
            } else {
                var38 = null;
            }
            if (var38 != "stun") {
                this.spr.get_anim().play("stun", null, null).stopOnLastFrame();
            }
        }
        this.defaultBehaviour(true);
    }

    public function defaultBehaviour(aloneInBossRoom: Bool = false): Void {
        var aTargetCx: Float;
        var var9: Float;
        var cx2: Float;
        var var11: Float;
        var var12: Bool;
        var var28: LevelMap;
        var var160: LevelMap;
        var var163: LevelMap;
        var cx3: Int;
        var var167: Int;
        var yr2: Float;
        var var31: LevelMap;
        var var37: Bool;
        var var192: LevelMap;
        var var194: Int;
        var var195: Int;
        var var210: Bool;
        var var245: Float;
        var var14: Float;
        var var256: Float;
        var var16: Float;
        var aTarget3: Entity;
        var var278: Float;
        var var284: Float;
        var var298: Bool;
        var var300: Bool;
        var oldSkill2: OldSkill;
        var var355: LevelMap;
        var var358: LevelMap;
        var cx4: Int;
        var var363: Int;
        var yr3: Float;
        var var383: LevelMap;
        var var415: Bool;
        var var395: LevelMap;
        var var397: Int;
        var var398: Int;
        var var58: Bool;
        var var451: LevelMap;
        var var454: LevelMap;
        var cx5: Int;
        var var459: Int;
        var yr4: Float;
        var var479: LevelMap;
        var var60: Bool;
        var var491: LevelMap;
        var var493: Int;
        var var494: Int;
        var var536: LevelMap;
        var var539: LevelMap;
        var cx6: Int;
        var var544: Int;
        var yr5: Float;
        var var564: LevelMap;
        var var61: Bool;
        var var578: LevelMap;
        var var580: Int;
        var var581: Int;
        var oldSkill4: OldSkill;
        if (this.aTarget != null && !super.inBossRoom()) {
            if (this.cy < this.aTarget.cy) {
                aTargetCx = this.aTarget.cx;
                var9 = this.aTarget.cy;
                cx2 = this.cx;
                var11 = this.cy;
                var12 = Math.sqrt((aTargetCx - cx2) * (aTargetCx - cx2) + (var9 - var11) * (var9 - var11)) < 8.0;
            } else {
                var12 = true;
            }
        } else {
            var12 = false;
        }
        if (var12 && !this.cd.fastCheck.exists(-1732247552) && (this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(1048576000))) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1744830464);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1746927616);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            var cd4: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1048576000);
            if (get4 != null) {
                cd4.cdList.remove(get4);
                get4.frames = 0.0;
                cd4.fastCheck.remove(get4.k);
            }
        }
        if (super.inBossRoom() && !super.insideRoom()) {
            return;
        }
        if (this.didIntroduce == false || this.cd.fastCheck.exists(1042284544) && !this.acrossBossRoomAirShootForced || this._level.game.hasCinematic() || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(1048576000)) {
            return;
        }
        if (this.aTarget == null || this.nemesisTarget == null) {
            super.setNemesisTarget(pr.Game.ME.hero);
        }
        var bossFightForcedTelejump: Bool = this.acrossBossRoomAirShootForced || this.bossRoomJumpAway;
        if (super.inBossRoom() && !this.manager.noChase && !super.hasSkillCharging()) {
            if (this._level == null) {
                var28 = null;
            } else {
                var28 = this._level.map;
            }
            var var153: Float = Math.abs(var28.getGroundY(this.cx, this.cy) - this.cy);
            if (var153 > 1.0) {
                if (!this.cd.fastCheck.exists(-1742733312)) {
                    if (this._level != null) {
                        if (this._level == null) {
                            var160 = null;
                        } else {
                            var160 = this._level.map;
                        }
                        if (var160 != null) {
                            if (this._level == null) {
                                var163 = null;
                            } else {
                                var163 = this._level.map;
                            }
                            cx3 = this.cx;
                            var167 = this.cy + 1;
                            if (cx3 < 0 || cx3 >= var163.wid || var167 < 0 || var167 >= var163.hei || var163.collisions[cx3 + var167 * var163.wid] & 1 != 0) {
                                yr2 = this.yr;
                                if (this._level == null) {
                                    var31 = null;
                                } else {
                                    var31 = this._level.map;
                                }
                                var9 = var31.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr2 >= var9 && this.dy == 0.0) {
                                    var37 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var192 = null;
                                        } else {
                                            var192 = this._level.map;
                                        }
                                        var194 = this.cx;
                                        var195 = this.cy;
                                        var37 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                                    } else {
                                        var37 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var192 = null;
                                    } else {
                                        var192 = this._level.map;
                                    }
                                    var194 = this.cx;
                                    var195 = this.cy;
                                    var37 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                                } else {
                                    var37 = false;
                                }
                            }
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = false;
                    }
                    var210 = !var37;
                } else {
                    var210 = true;
                }
            } else {
                var210 = false;
            }
        } else {
            var210 = false;
        }
        if (var210 && !bossFightForcedTelejump) {
            var cd5: tool.Cooldown = this.cd;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(-1742733312);
            if (get5 != null) {
                cd5.cdList.remove(get5);
                get5.frames = 0.0;
                cd5.fastCheck.remove(get5.k);
            }
            this.curTarget = new tool.CPoint(this._level.game.hero.cx, this._level.game.hero.cy);
            var oldSkill: OldSkill = super.getOldSkill("topDownShoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "topDownShoot";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            return;
        }
        if (this.aTarget != null && this.cd.fastCheck.exists(73400320) && !this.bossRoomJumpAway) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var245 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var11 = 99999.0;
                } else {
                    var14 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var256 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var16 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                    var11 = var14 * var14 + (var256 - var16) * (var256 - var16);
                }
                var245 = Math.sqrt(var11);
            }
            var propsRange: Float = cast(super.getOldSkillInfos("airShoot").props.range, Int);
            if (var245 < propsRange && this.isOnScreen && !this.cd.fastCheck.exists(-1742733312) && Math.abs(this.cy - this.aTarget.cy) <= 8.0) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var11 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var278 = 99999.0;
                    } else {
                        var284 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var16 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var278 = var284 * var284 + var16 * var16;
                    }
                    var11 = Math.sqrt(var278);
                }
                var298 = var11 > 3.0;
            } else {
                var298 = false;
            }
            var300 = var298 || this.acrossBossRoomAirShootForced;
        } else {
            var300 = false;
        }
        if (var300) {
            var gameHero: en.Hero = this._level.game.hero;
            var var307: Float = this.get_shootStartX() / 24.0;
            var11 = this.get_shootStartY() / 24.0;
            var var312: Float = gameHero.cx + gameHero.xr;
            var14 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var var317: Float = var307 + 0.5;
            var distToHero: Float = Math.sqrt((var312 - var317) * (var312 - var317) + (var14 - (var11 + 0.5)) * (var14 - (var11 + 0.5)));
            if (super.inBossRoom() || cast(super.getOldSkillInfos("airShoot").props.triggerDelay, Float) < distToHero) {
                this.curTarget = this.getShootingTarget();
                if (this.curTarget != null && !super.isChargingSkill("airShoot")) {
                    oldSkill2 = super.getOldSkill("airShoot");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "airShoot";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    return;
                }
            }
        }
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" || bossFightForcedTelejump) {
            if (this._level != null) {
                if (this._level == null) {
                    var355 = null;
                } else {
                    var355 = this._level.map;
                }
                if (var355 != null) {
                    if (this._level == null) {
                        var358 = null;
                    } else {
                        var358 = this._level.map;
                    }
                    cx4 = this.cx;
                    var363 = this.cy + 1;
                    if (cx4 < 0 || cx4 >= var358.wid || var363 < 0 || var363 >= var358.hei || var358.collisions[cx4 + var363 * var358.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var383 = null;
                        } else {
                            var383 = this._level.map;
                        }
                        var11 = var383.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var11 && this.dy == 0.0) {
                            var415 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var395 = null;
                                } else {
                                    var395 = this._level.map;
                                }
                                var397 = this.cx;
                                var398 = this.cy;
                                var415 = var397 >= 0 && var397 < var395.wid && var398 >= 0 && var398 < var395.hei && var395.collisions[var397 + var398 * var395.wid] & 512 != 0;
                            } else {
                                var415 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var395 = null;
                            } else {
                                var395 = this._level.map;
                            }
                            var397 = this.cx;
                            var398 = this.cy;
                            var415 = var397 >= 0 && var397 < var395.wid && var398 >= 0 && var398 < var395.hei && var395.collisions[var397 + var398 * var395.wid] & 512 != 0;
                        } else {
                            var415 = false;
                        }
                    }
                } else {
                    var415 = false;
                }
            } else {
                var415 = false;
            }
        } else {
            var415 = false;
        }
        if (var415 && this.aTarget != null && !this.cd.fastCheck.exists(73400320)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var429: Float = gameHero2.cy + gameHero2.yr - (this.cy + this.yr);
            var58 = (var429 < 0.0 ? -var429 : var429) > 4.0 || this.targetedShootRowCounter >= this.targetedShootMaxRow || bossFightForcedTelejump;
        } else {
            var58 = false;
        }
        if (var58 && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && !this.cd.fastCheck.exists(1044381696) && this.teleJump.isReady() && !super.hasSkillCharging()) {
            this.startHolding = false;
            this.teleJump.prepare(null);
            return;
        }
        if (aloneInBossRoom) {
            if (this._level != null) {
                if (this._level == null) {
                    var451 = null;
                } else {
                    var451 = this._level.map;
                }
                if (var451 != null) {
                    if (this._level == null) {
                        var454 = null;
                    } else {
                        var454 = this._level.map;
                    }
                    cx5 = this.cx;
                    var459 = this.cy + 1;
                    if (cx5 < 0 || cx5 >= var454.wid || var459 < 0 || var459 >= var454.hei || var454.collisions[cx5 + var459 * var454.wid] & 1 != 0) {
                        yr4 = this.yr;
                        if (this._level == null) {
                            var479 = null;
                        } else {
                            var479 = this._level.map;
                        }
                        var14 = var479.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr4 >= var14 && this.dy == 0.0) {
                            var60 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var491 = null;
                                } else {
                                    var491 = this._level.map;
                                }
                                var493 = this.cx;
                                var494 = this.cy;
                                var60 = var493 >= 0 && var493 < var491.wid && var494 >= 0 && var494 < var491.hei && var491.collisions[var493 + var494 * var491.wid] & 512 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var491 = null;
                            } else {
                                var491 = this._level.map;
                            }
                            var493 = this.cx;
                            var494 = this.cy;
                            var60 = var493 >= 0 && var493 < var491.wid && var494 >= 0 && var494 < var491.hei && var491.collisions[var493 + var494 * var491.wid] & 512 != 0;
                        } else {
                            var60 = false;
                        }
                    }
                } else {
                    var60 = false;
                }
            } else {
                var60 = false;
            }
        } else {
            var60 = false;
        }
        if (var60 && this.aTarget != null && !super.hasSkillCharging() && this.nextIsTpOnTopOfHero && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.nextIsTpOnTopOfHero = false;
            var oldSkill3: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
        if (this._level != null) {
            if (this._level == null) {
                var536 = null;
            } else {
                var536 = this._level.map;
            }
            if (var536 != null) {
                if (this._level == null) {
                    var539 = null;
                } else {
                    var539 = this._level.map;
                }
                cx6 = this.cx;
                var544 = this.cy + 1;
                if (cx6 < 0 || cx6 >= var539.wid || var544 < 0 || var544 >= var539.hei || var539.collisions[cx6 + var544 * var539.wid] & 1 != 0) {
                    yr5 = this.yr;
                    if (this._level == null) {
                        var564 = null;
                    } else {
                        var564 = this._level.map;
                    }
                    var16 = var564.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr5 >= var16 && this.dy == 0.0) {
                        var61 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var578 = null;
                            } else {
                                var578 = this._level.map;
                            }
                            var580 = this.cx;
                            var581 = this.cy;
                            var61 = var580 >= 0 && var580 < var578.wid && var581 >= 0 && var581 < var578.hei && var578.collisions[var580 + var581 * var578.wid] & 512 != 0;
                        } else {
                            var61 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var578 = null;
                        } else {
                            var578 = this._level.map;
                        }
                        var580 = this.cx;
                        var581 = this.cy;
                        var61 = var580 >= 0 && var580 < var578.wid && var581 >= 0 && var581 < var578.hei && var578.collisions[var580 + var581 * var578.wid] & 512 != 0;
                    } else {
                        var61 = false;
                    }
                }
            } else {
                var61 = false;
            }
        } else {
            var61 = false;
        }
        if (var61 && this.aTarget != null && !this.manager.noChase && !super.moveBlocked() && this.isOnScreen && super.canBeDetected() && !super.hasSkillCharging() && !this.cd.fastCheck.exists(1044381696) && !this.cd.fastCheck.exists(1046478848) && !this.cd.fastCheck.exists(-1742733312) && !bossFightForcedTelejump) {
            this.curTarget = this.getShootingTarget();
            if (this.curTarget != null) {
                oldSkill4 = super.getOldSkill("shoot");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                if (aloneInBossRoom) {
                    this.nextIsTpOnTopOfHero = true;
                }
                return;
            }
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var7: LevelMap;
        var var48: LevelMap;
        var cx2: Int;
        var var52: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var76: LevelMap;
        var var78: Int;
        var var79: Int;
        var leftMarker: Marker;
        var rightMarker: Marker;
        var var112: Float;
        var var118: Float;
        var var126: Float;
        var var133: Float;
        var var139: Float;
        var var143: Float;
        var var149: Float;
        var var157: Float;
        var var164: Float;
        var pickLeft: Bool;
        var var32: Marker;
        var var170: Marker;
        super.applyAttackResult(a);
        if (this.life > 0 && super.inBossRoom() && !this.bossRoomJumpAway && !this.acrossBossRoomAirShootForced && !this.acrossBossRoomAirShootPlayed) {
            if (this._level != null) {
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                    cx2 = this.cx;
                    var52 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var48.wid || var52 < 0 || var52 >= var48.hei || var48.collisions[cx2 + var52 * var48.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var76 = null;
                                } else {
                                    var76 = this._level.map;
                                }
                                var78 = this.cx;
                                var79 = this.cy;
                                var20 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var76 = null;
                            } else {
                                var76 = this._level.map;
                            }
                            var78 = this.cx;
                            var79 = this.cy;
                            var20 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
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
        } else {
            var20 = false;
        }
        if (var20) {
            this.bossRoomHitCount += a.inflictedDmg;
            if (this.manager.inFightAmazon == 1 && this.bossRoomHitCount >= this.bossRoomHitBeforeJump) {
                this.bossRoomJumpAway = true;
                this.bossRoomHitCount = 0;
                leftMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootLeft");
                rightMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootRight");
                var112 = this.cx + this.xr;
                var118 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var126 = this.manager.currentHeroRoom.x + leftMarker.cx + 0.5;
                var133 = this.manager.currentHeroRoom.y + leftMarker.cy + 0.5;
                var139 = Math.sqrt((var112 - var126) * (var112 - var126) + (var118 - var133) * (var118 - var133));
                var143 = this.cx + this.xr;
                var149 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var157 = this.manager.currentHeroRoom.x + rightMarker.cx + 0.5;
                var164 = this.manager.currentHeroRoom.y + rightMarker.cy + 0.5;
                pickLeft = var139 < Math.sqrt((var143 - var157) * (var143 - var157) + (var149 - var164) * (var149 - var164));
                if (pickLeft) {
                    var32 = leftMarker;
                } else {
                    var32 = rightMarker;
                }
                this.acrossBossRoomAirShootStartSpot = var32;
                if (pickLeft) {
                    var170 = rightMarker;
                } else {
                    var170 = leftMarker;
                }
                this.acrossBossRoomAirShootTargetSpot = var170;
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var managerAmazonSurvival3: en.mob.AmazonSurvival;
        var var111: Bool;
        var gameHero: en.Hero;
        var var38: Room;
        var var40: LevelMap;
        var markerBehindDoor: Marker;
        var markerBehindDoorCx: Int;
        var var131: Room;
        var var133: LevelMap;
        var markerBehindDoorCy: Int;
        var var44: Room;
        var var142: LevelMap;
        var cd4: tool.Cooldown;
        var var155: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var183: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var212: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var oldSkill2: OldSkill;
        var oldSkill3: OldSkill;
        var amazonSurvivalCx: Float;
        var amazonSurvivalCy: Float;
        var cx2: Float;
        var cy2: Float;
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.tryToPreventDeathBool = true;
        this.life = 1;
        super.lockAiS(99999.0);
        this._level.viewport.track(this, null);
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var teleportSkill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        this.teleJump.interrupt();
        var cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1044381696);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1046478848);
        if (get4 != null) {
            cd3.cdList.remove(get4);
            get4.frames = 0.0;
            cd3.fastCheck.remove(get4.k);
        }
        super.cancelVelocities();
        super.setAffectS(5, 99999.0, 0.0, null);
        super.setAffectS(27, 99999.0, 0.0, null);
        super.setAffectS(80, 99999.0, 0.0, null);
        super.setAffectS(76, 99999.0, 0.0, null);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        if (this.inSecondBossFight) {
            if (this.manager.amazonSurvival != null) {
                managerAmazonSurvival3 = this.manager.amazonSurvival;
                var111 = managerAmazonSurvival3.life > 0 && !managerAmazonSurvival3.destroyed;
            } else {
                var111 = false;
            }
            if (var111 && !this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                gameHero = this._level.game.hero;
                if (gameHero._level == null) {
                    var38 = null;
                } else {
                    if (gameHero._level == null) {
                        var40 = null;
                    } else {
                        var40 = gameHero._level.map;
                    }
                    var38 = var40.getRoomAt(gameHero.cx, gameHero.cy);
                }
                markerBehindDoor = var38.getMarker("CustomSpot", "behindDoor");
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                markerBehindDoorCx = markerBehindDoor.cx;
                if (this._level == null) {
                    var131 = null;
                } else {
                    if (this._level == null) {
                        var133 = null;
                    } else {
                        var133 = this._level.map;
                    }
                    var131 = var133.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cx = markerBehindDoorCx + var131.x;
                markerBehindDoorCy = markerBehindDoor.cy;
                if (this._level == null) {
                    var44 = null;
                } else {
                    if (this._level == null) {
                        var142 = null;
                    } else {
                        var142 = this._level.map;
                    }
                    var44 = var142.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cy = markerBehindDoorCy + var44.y;
                cd4 = this.cd;
                var155 = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get5 = cd4.fastCheck.get(-1732247552);
                if (get5 == null || var155 >= get5.frames || !false) {
                    if (var155 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var155;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1732247552, var155);
                            cd4.fastCheck.set(-1732247552, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                cd5 = this.cd;
                var183 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get6 = cd5.fastCheck.get(-1746927616);
                if (get6 == null || var183 >= get6.frames || !false) {
                    if (var183 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd5.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd5.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var183;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(-1746927616, var183);
                            cd5.fastCheck.set(-1746927616, cdInst3);
                            cd5.cdList.push(cdInst3);
                        }
                    }
                }
                cd6 = this.cd;
                var212 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get7 = cd6.fastCheck.get(-1744830464);
                if (get7 == null || var212 >= get7.frames || !false) {
                    if (var212 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd6.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd6.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var212;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(-1744830464, var212);
                            cd6.fastCheck.set(-1744830464, cdInst4);
                            cd6.cdList.push(cdInst4);
                        }
                    }
                }
                super.interruptSkills();
                this.unlockAi();
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).resetCoolDown();
                oldSkill3 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this._level.viewport.track(this._level.game.hero, null);
                this.inSecondBossFight = false;
                this.tryToPreventDeathBool = false;
                this.spr.get_anim().play("weak", null, null).loop(null);
                return false;
            }
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        if (this.inSecondBossFight) {
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1744830464);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1744830464, var18);
                    arg0Cd.fastCheck.set(-1744830464, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.tpAwayFromHeroBool = false, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                if (Std.is(this.manager.activeAmazon[0].amazon, en.mob.AmazonTactic)) {
                    gc.cm.__add(() -> this.spr.get_anim().play("death", null, null), 0, null);
                    gc.cm.__add(() -> this.startPotionAnim(), 0, null);
                    gc.cm.__add(() -> this.gravity = 0.065, 0, null);
                    gc.cm.__add(__anon_27242, 800, null);
                }
            }
            gc.cm.__add(() -> this.drinkPotion(cast 0), 0, null);
            gc.cm.__add(__anon_27244, 400, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.inSecondBossFight = false, 0, null);
                gc.cm.__add(() -> this.secondBossFightPotionTaken = true, 0, null);
            }
            if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null) {
                if (this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(() -> this.manager.amazonSurvival.drinkPotion(), 0, null);
                    if (this.inSecondBossFight) {
                        gc.cm.__add(() -> this.manager.amazonSurvival.secondBossFightPotionTaken = true, 0, null);
                        gc.cm.__add(() -> this.manager.amazonSurvival.inSecondBossFight = false, 0, null);
                        gc.cm.__add(() -> this.manager.amazonSurvival.tpAwayFromHeroBool = false, 0, null);
                    }
                }
                amazonSurvivalCx = this.manager.amazonSurvival.cx;
                amazonSurvivalCy = this.manager.amazonSurvival.cy;
                cx2 = this.cx;
                cy2 = this.cy;
                if (Math.sqrt((amazonSurvivalCx - cx2) * (amazonSurvivalCx - cx2) + (amazonSurvivalCy - cy2) * (amazonSurvivalCy - cy2)) > 16.0) {
                    gc.cm.__add(() -> this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null), 0, null);
                } else {
                    gc.cm.__add(function() {
        var managerAmazonSurvival: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        var managerAmazonSurvival2: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        this._level.viewport.goTo(((managerAmazonSurvival.cx + managerAmazonSurvival.xr) * 24.0 + (this.cx + this.xr) * 24.0) / 2.0, ((managerAmazonSurvival2.cy + managerAmazonSurvival2.yr) * 24.0 - managerAmazonSurvival2.hei * 0.5 + ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / 2.0, null);
    }, 0, null);
                }
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(__anon_27253, 500, null);
            }
            gc.cm.__add(__anon_27254, 1000, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.endBossFight(0.1), 0, null);
                gc.cm.__add(() -> this.inFirstBossFight = false, 0, null);
                if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null && this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(() -> this.manager.amazonSurvival.interruptSkills(), 0, null);
                    gc.cm.__add(() -> this.manager.amazonSurvival.unlockAi(), 0, null);
                    gc.cm.__add(function() {
        var amazonSurvivalCd: tool.Cooldown = this.manager.amazonSurvival.cd;
        var get2: tool.Cooldown.CdInst = amazonSurvivalCd.fastCheck.get(-1746927616);
        if (get2 != null) {
            amazonSurvivalCd.cdList.remove(get2);
            get2.frames = 0.0;
            amazonSurvivalCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                    gc.cm.__add(() -> this.manager.amazonSurvival.endBossFight(0.1), 0, null);
                }
            }
            gc.cm.__add(() -> this.manager.fireScroll = false, 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var managerCd: tool.Cooldown = this.manager.cd;
        var cd2: Float = Math.ffloor(3.0 * this.manager.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = managerCd.fastCheck.get(-1723858944);
        if (get2 == null || cd2 >= get2.frames || !false) {
            if (cd2 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    managerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    managerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = cd2;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1723858944, cd2);
                    managerCd.fastCheck.set(-1723858944, cdInst);
                    managerCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.secondBossFightPotionTaken = true, 0, null);
            }
            gc.cm.__add(__anon_27264, 500, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.inSecondBossFight = false, 0, null);
            }
            gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
            gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_27269).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            gc.cm.__add(() -> this.tryToPreventDeathBool = false, 0, null);
            gc.cm.__add(() -> this.unlockAi(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
            gc.cm.__add(() -> this.endPotionAnim(), 0, null);
        } else {
            gc.cm.__add(() -> this.startDeathAnim(), 0, null);
            gc.cm.__add(() -> this.gravity = 0.065, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1738539008);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(2097152);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                gc.cm.__add((__anon_27278).bind(__ClosureCtx_12151.Ctx(gc, this)), 0, null);
                gc.cm.__add(__anon_27280, 0, "deathAnim");
                gc.cm.__add((__anon_27281).bind(__ClosureCtx_12151.Ctx(gc, this)), 0, null);
                gc.cm.__add((__anon_27283).bind(__ClosureCtx_12151.Ctx(gc, this)), 0, null);
            } else {
                gc.cm.__add(() -> this.checkForBossRushEnrage(), 0, null);
                gc.cm.__add(() -> this.spr.get_anim().play("death", null, null).stopOnLastFrame(), 0, null);
                gc.cm.__add(__anon_27287, 1300, null);
                gc.cm.__add((__anon_27288).bind(__ClosureCtx_12151.Ctx(gc, this)), 0, null);
                gc.cm.__add((__anon_27290).bind(__ClosureCtx_12151.Ctx(gc, this)), 0, null);
            }
            gc.cm.__add(__anon_27292, 350, null);
            gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
            gc.cm.__add(() -> this.tryToPreventDeathBool = false, 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
        }
        return false;
    }

    public override function onDie(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onDie();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        if (this._level.game.hero != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var var67: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
            if (get2 == null || var67 >= get2.frames || !false) {
                if (var67 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var67;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1809842176, var67);
                        heroCd.fastCheck.set(1809842176, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("ServanteB", "bossRushHard", null);
        if (bossRushProps.mul != null) {
            this.tacticBossRushModifiers.shootChargeMultiplier = cast(bossRushProps.mul, Float);
        }
        if (bossRushProps.delay != null) {
            this.tacticBossRushModifiers.shootChargeTriggerDelay = cast(bossRushProps.delay, Float);
        }
        if (bossRushProps.max != null) {
            this.tacticBossRushModifiers.airShootArrowCount = Std.int(cast(bossRushProps.max, Float));
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.AmazonTactic.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
        var v: { var airShootArrowCount: Int; var shootChargeMultiplier: Float; var shootChargeTriggerDelay: Float; } = this.tacticBossRushModifiers;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            var var22: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var22;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var22);
                @:privateAccess out5.pos += 4;
            }
            var vAirShootArrowCount: Int = v.airShootArrowCount;
            if (vAirShootArrowCount >= 0 && vAirShootArrowCount < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = vAirShootArrowCount;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), vAirShootArrowCount);
                @:privateAccess out8.pos += 4;
            }
            var vShootChargeMultiplier: Float = v.shootChargeMultiplier;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vShootChargeMultiplier);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vShootChargeMultiplier);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vShootChargeTriggerDelay: Float = v.shootChargeTriggerDelay;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            if ((@:privateAccess out10.pos) & 3 == 0) {
                (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), vShootChargeTriggerDelay);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vShootChargeTriggerDelay);
                ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out10.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("tacticBossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "airShootArrowCount", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "shootChargeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "shootChargeTriggerDelay", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AmazonTactic.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.teleportPhase = false;
        this.forcedTp = false;
        this.currentSpot = new tool.CPoint(0, 0);
        this.spawnSpots = ([] : Array<tool.CPoint>);
        this.tryToPreventDeathBool = false;
        this.startHolding = false;
        this.airShoot = false;
        this.airShootIsDownAnim = false;
        this.curTargetIsHero = false;
        this.needResetFromPos = false;
        this.nextIsTpOnTopOfHero = false;
        this.targetedShootWidth = 2.0;
        this.amazonTargetMediumScale = 0.7;
        this.amazonTargetMediumAlpha = 0.7;
        this.amazonTargetMediumDist = -42;
        this.amazonTargetLittleScale = 0.5;
        this.amazonTargetLittleAlpha = 0.5;
        this.amazonTargetLittleDist = -72;
        this.secondBossFightPotionTaken = false;
        this.isChargingTargetedShoot = false;
        this.targetedShootRowCounter = 0;
        this.targetedShootMaxRow = 0;
        this.acrossBossRoomAirShootChance = 0.0;
        this.acrossBossRoomAirShootVertical = false;
        this.acrossBossRoomAirShootStartSpot = null;
        this.acrossBossRoomAirShootTargetSpot = null;
        this.acrossBossRoomAirShootForced = false;
        this.acrossBossRoomAirShootForcedFromTp = false;
        this.acrossBossRoomAirShootPlayed = false;
        this.telejumping = false;
        this.bossRoomHitBeforeJump = 0;
        this.bossRoomHitCount = 0;
        this.bossRoomJumpAway = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var19;
        if (var19 == 0) {
            this.tacticBossRushModifiers = null;
        } else {
            fbits--;
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            var var28: Int = inPos3;
            __ctx.inPos = inPos3 + 1;
            var airShootArrowCount: Int = input3.get(inPos3);
            if (airShootArrowCount == 128) {
                airShootArrowCount = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var shootChargeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var shootChargeTriggerDelay: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.tacticBossRushModifiers = { airShootArrowCount: airShootArrowCount, shootChargeMultiplier: shootChargeMultiplier, shootChargeTriggerDelay: shootChargeTriggerDelay };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonTactic.__eclids;
    }

    public static function __anon_27208(inf: __ClosureCtx_12108): Void {
        var var10: Fx;
        var var48: Float;
        var var61: Float;
        var var65: Float;
        var var72: Int;
        var var75: Float;
        var fx2: Fx;
        var var97: Float;
        var var112: Float;
        var var118: Float;
        var var125: Int;
        var var130: Float;
        var var201: Int;
        var var254: tool.Cooldown;
        var var258: tool.Cooldown.CdInst;
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).needResetFromPos = true;
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool) {
            if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).fledChase) {
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
                var10 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
                var48 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
                var61 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var65 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
                var72 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
                var75 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var10.entityTeleport(var48 * 24.0, var61, var65, var72 - var75, 16612096);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool = false;
            } else {
                fx2 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
                var97 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
                var112 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var118 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
                var125 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
                var130 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                fx2.entityTeleport(var97 * 24.0, var112, var118, var125 - var130, 16612096);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
            }
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
            var10 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
            var48 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
            var61 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
            var65 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
            var72 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
            var75 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
            var10.entityTeleport(var48 * 24.0, var61, var65, var72 - var75, 16612096);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool = false;
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.interrupt();
        var teleJump2: tool.skill.mobSkill.TeleJump = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump;
        if (teleJump2.jumpData != null) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.jumpData.jumpFrom = new tool.FPoint((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy * 24);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.jumpData.jumpTo = new tool.FPoint((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy * 24);
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpResistance(false);
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(1056964608)) {
            var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1056964608);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        var aTarget2: Entity = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).aTarget;
        if (aTarget2 == null) {
            var201 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir;
        } else {
            var var207: Float = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
            var201 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var207 * 24.0 ? -1 : 1);
        }
        var var217: Int = (var201 >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir != var217) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).onDirChange(var217);
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir = var217;
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(-1746927616)) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().play("weak", null, null).loop(null);
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12108.Ctx(__param, _, _): __param; }).execAnim, null, null).onEnd(() -> (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims());
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).bossRoomJumpAway = false;
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForcedFromTp) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForced = false;
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForcedFromTp = false;
        }
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).inSecondBossFight) {
            if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).inThirdBossFight) {
                var254 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
                var258 = var254.fastCheck.get(1061158912);
                if (var258 != null) {
                    var254.cdList.remove(var258);
                    var258.frames = 0.0;
                    var254.fastCheck.remove(var258.k);
                }
            }
        } else {
            var254 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
            var258 = var254.fastCheck.get(1061158912);
            if (var258 != null) {
                var254.cdList.remove(var258);
                var258.frames = 0.0;
                var254.fastCheck.remove(var258.k);
            }
        }
    }

    public static function __anon_27214(b: Entity, entity: Entity): Void {
        var var4: LevelMap;
        var var29: LevelMap;
        var entityCx: Int;
        var var31: Int;
        var entityYr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var54: LevelMap;
        var var56: Int;
        var var57: Int;
        if (entity._level != null) {
            if (entity._level == null) {
                var4 = null;
            } else {
                var4 = entity._level.map;
            }
            if (var4 != null) {
                if (entity._level == null) {
                    var29 = null;
                } else {
                    var29 = entity._level.map;
                }
                entityCx = entity.cx;
                var31 = entity.cy + 1;
                if (entityCx < 0 || entityCx >= var29.wid || var31 < 0 || var31 >= var29.hei || var29.collisions[entityCx + var31 * var29.wid] & 1 != 0) {
                    entityYr = entity.yr;
                    if (entity._level == null) {
                        var10 = null;
                    } else {
                        var10 = entity._level.map;
                    }
                    groundYr = var10.getGroundYr(entity.cx, entity.cy, entity.xr, entity.yr);
                    if (entityYr >= groundYr && entity.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) {
                            if (entity._level == null) {
                                var54 = null;
                            } else {
                                var54 = entity._level.map;
                            }
                            var56 = entity.cx;
                            var57 = entity.cy;
                            var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) {
                        if (entity._level == null) {
                            var54 = null;
                        } else {
                            var54 = entity._level.map;
                        }
                        var56 = entity.cx;
                        var57 = entity.cy;
                        var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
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
            var var77: Float = b.dir * (0.02 + Math.random() * 0.06999999999999999);
            var var88: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            entity.bump(var77, var88, null);
        } else {
            var var96: Float = b.dir * (0.01 + Math.random() * 0.03);
            entity.bump(var96, 0.0, null);
        }
    }

    public static function __anon_27219(arg0: __ClosureCtx_12121, inf: Float): Void {
        var var113: { var enabled: Bool; var modifiersEnabled: Bool; };
        var charge: Float;
        var execAnimId: String = '${(switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).execAnim}${((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).airShootIsDownAnim ? "_down" : "_side")}';
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).spr.get_anim().play(execAnimId, null, null);
        var anim: AnimManager = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12121.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).startHolding = false;
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx.kill();
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx.resetAnimCursor();
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx = null;
        if ((switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).fxId != null) {
            var shotFxId: String = '${(switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).fxId}${((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).airShootIsDownAnim ? "_down" : "_side")}';
            var fx2: Fx = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; })._level.fx;
            var sbFx2: HSpriteBatch = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).sbFx;
            var var85: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).xr;
            var var92: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).yr;
            var dir2: Int = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).dir;
            var castSpeed: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(_, _, __param): __param; }).getCastSpeed();
            (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, shotFxId, var85 * 24.0, var92 * 24.0, dir2, false, true, 90, 1.0, castSpeed);
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).power, null);
        a.onHit = function(inf: Entity, atk: Entity) {
        var cdInst: tool.Cooldown.CdInst;
        var atkCd: tool.Cooldown = atk.cd;
        var var20: Int = 1690304512 | ((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).__uid & 2097151);
        var var23: Float = Math.ffloor(atk.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = atkCd.fastCheck.get(var20);
        if (get2 == null || var23 >= get2.frames || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    atkCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    atkCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var20, var23);
                    atkCd.fastCheck.set(var20, cdInst);
                    atkCd.cdList.push(cdInst);
                }
            }
        }
    };
        var arrowCount: Int = 3;
        var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
            if (!bossRushModifiers3.modifiersEnabled) {
                arrowCount = 2;
            } else {
                var113 = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
                if (var113.modifiersEnabled) {
                    arrowCount = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).tacticBossRushModifiers.airShootArrowCount;
                }
            }
        } else {
            var113 = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
            if (var113.modifiersEnabled) {
                arrowCount = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).tacticBossRushModifiers.airShootArrowCount;
            }
        }
        for (i in 0...arrowCount) {
            charge = (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).charge / (2 * arrowCount / 3.0) * i;
            (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).delayer.addS(null, (__anon_27221).bind(__ClosureCtx_12125.Ctx((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }), a)), charge);
        }
    }

    public static function __anon_27221(arg0: __ClosureCtx_12125): Void {
        var propsTriggerDelay: Float;
        var shootStartY: Int;
        var var101: en.mob.AmazonTactic;
        var var103: Float;
        var shootStartX: Int;
        var var107: en.mob.AmazonTactic;
        var var108: Float;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var165: LibGroup;
        var var45: FrameData;
        if ((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).telejumping && !(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).playingDeathAnim && !(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).playingPotionAnim) {
            var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; })._level.game.hero;
            var var67: Float = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartX() / 24.0;
            var var71: Float = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartY() / 24.0;
            var var74: Float = gameHero.cx + gameHero.xr;
            var var80: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var var82: Float = var67 + 0.5;
            var distToHero: Float = Math.sqrt((var74 - var82) * (var74 - var82) + (var80 - (var71 + 0.5)) * (var80 - (var71 + 0.5)));
            if (!(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).inBossRoom()) {
                propsTriggerDelay = cast((switch (arg0) { case __ClosureCtx_12125.Ctx(_, __param, _): __param; }).props.triggerDelay, Float);
                if (distToHero < propsTriggerDelay) {
                    return;
                }
            }
            var shootDown: Bool = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).acrossBossRoomAirShootForced && (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).acrossBossRoomAirShootVertical;
            if (shootDown) {
                (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle = -1.5707963267948966;
            } else {
                shootStartY = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartY();
                var101 = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; });
                var103 = shootStartY - var101.airShootTargetY;
                shootStartX = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartX();
                var107 = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; });
                var108 = shootStartX - var107.airShootTargetX;
                (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle = Math.atan2(var103, var108);
            }
            var var112: Null<Float> = 0.5;
            if (var112 == null) {
                var112 = 1.0;
            }
            var b: en.Bullet = new en.Bullet((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12125.Ctx(_, _, __param): __param; }), (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle + 3.141592653589793, var112, "smallArrow");
            b.init();
            var diffHeight: Float = 5.0;
            b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16772710, 1.0, null);
            var bSpr: HSprite = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = null;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                if (bSpr.pivot.isUndefined) {
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bSpr.groupName != "amazonArrow") {
                bSpr.groupName = "amazonArrow";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                lib3 = bSpr.lib;
                groupName2 = bSpr.groupName;
                if (groupName2 == null) {
                    var40 = lib3.currentGroup;
                } else {
                    var40 = lib3.groups.get(groupName2);
                }
                bSpr.group = var40;
                lib2 = bSpr.lib;
                groupName3 = bSpr.groupName;
                if (groupName3 == null) {
                    var165 = lib2.currentGroup;
                } else {
                    var165 = lib2.groups.get(groupName3);
                }
                if (var165 == null) {
                    var45 = null;
                } else {
                    var45 = var165.frames[0];
                }
                bSpr.frameData = var45;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${0})';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(0);
            } else {
                bSpr.setEmptyTexture();
            }
            b.ammoSkin = "brokenAmazonArrow";
            var var205: Null<Float> = cast 2;
            if (var205 == null) {
                var205 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16772710, 1.2 * cast(var205, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.radius = 24.0 * cast((switch (arg0) { case __ClosureCtx_12125.Ctx(_, __param, _): __param; }).props.width, Float);
            b.canHit = (inf) -> !inf.cd.fastCheck.exists(1690304512 | ((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).__uid & 2097151));
            (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; })._level.fx.shoot((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootX(), (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16772710);
            return;
        }
    }

    public static function __anon_27230(minPreferredDistance: __ClosureCtx_6337, maxPreferredDistance: Float): Bool {
        return maxPreferredDistance >= (switch (minPreferredDistance) { case __ClosureCtx_6337.Ctx(__param, _): __param; }) && maxPreferredDistance <= (switch (minPreferredDistance) { case __ClosureCtx_6337.Ctx(_, __param): __param; });
    }

    public static function __anon_27232(distSelfToHero: __ClosureCtx_12139, heroSafeDistanceOffset: Entity, entity: Float, distSelfToEntity: Bool): Bool {
        if (entity < (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(__param, _): __param; })) {
            return true;
        }
        var distOffset: Float = entity - (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(__param, _): __param; });
        return distOffset < (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(_, __param): __param; });
    }

    public static function __anon_27242(): Void {
    }

    public static function __anon_27244(): Void {
    }

    public static function __anon_27253(): Void {
    }

    public static function __anon_27254(): Void {
    }

    public static function __anon_27264(): Void {
    }

    public static function __anon_27269(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_27278(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).spr.get_anim().play("death", null, null).onEnd(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.signal("deathAnim")).stopOnLastFrame();
    }

    public static function __anon_27280(): Void {
    }

    public static function __anon_27281(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27283(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27287(): Void {
    }

    public static function __anon_27288(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27290(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27292(): Void {
    }
}
