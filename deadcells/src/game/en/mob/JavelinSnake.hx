// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class JavelinSnake extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.JavelinSnake {
        var e: en.mob.JavelinSnake = new en.mob.JavelinSnake(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [6131, 32068, 38538];
    public var stuckInGroundJavelin: en.bu.JavelinAmmo;
    public var currentJavelinBullet: en.bu.Javelin;
    public var angMax: Float;
    public var javelinThrowDistMax: Float;
    public var javelinThrowDistMin: Float;
    public var runningMoveSpeedMul: Float;
    public var baseMoveSpeedMulCache: Float;
    public var isRunning: Bool;
    public var lastAttackUsed: Bool;
    public var tailHasBeenQueued: Bool;
    public var javelinAndTeleportPhase: Bool;
    public var hasJavelinTarget: Bool;
    public var javelinTargetCX: Int;
    public var javelinTargetCY: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.javelinTargetCY = 0;
        this.javelinTargetCX = 0;
        this.hasJavelinTarget = false;
        this.javelinAndTeleportPhase = false;
        this.tailHasBeenQueued = false;
        this.lastAttackUsed = true;
        this.javelinThrowDistMin = 14400.0;
        this.javelinThrowDistMax = 705600.0;
        this.angMax = 3.14;
        super(lvl, x, y, "JavelinSnake", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 19.200000000000003;
        this.pfEndMinDist = 2;
        this.stuckInGroundJavelin = null;
        this.isRunning = false;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.JavelinSnake);

    public override function init(): Void {
        super.init();
        this.runningMoveSpeedMul = this.baseMoveSpeedMul * 5.0;
        this.baseMoveSpeedMulCache = this.baseMoveSpeedMul;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * -24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 80.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Serpent0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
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
                if (var26.hasColl(arg0Cx, var28)) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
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
                if (var26.hasColl(arg0Cx, var28)) {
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
        this.spr.get_anim().registerStateAnim("run", 2, 0.5, () -> this.isRunning);
        this.spr.get_anim().registerStateAnim("walk", 1, 0.5, function(): Bool {
        if (this.isWalking()) {
            return !this.isRunning;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, 0.5, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 0.5, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.stuckInGroundJavelin != null) {
            this.stuckInGroundJavelin.destroy();
            this.stuckInGroundJavelin = null;
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Room;
        if (this._level == null) {
            var2 = null;
        } else {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        var var123: Bool;
        if (var2 != null) {
            var var69: Room;
            if (e._level == null) {
                var69 = null;
            } else {
                var var71: LevelMap = (e._level == null ? null : e._level.map);
                var69 = var71.getRoomAt(e.cx, e.cy);
            }
            if (var69 != null) {
                var var77: Int;
                if (this._level == null) {
                    var77 = -1;
                } else {
                    var var79: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var87: Int = (cx2 >= 0 && cx2 < var79.wid && cy2 >= 0 && cy2 < var79.hei ? var79.cellToRoom[cx2 + cy2 * var79.wid] : -1);
                    var77 = var87;
                }
                var var92: Int;
                if (e._level == null) {
                    var92 = -1;
                } else {
                    var var94: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var var106: Int = (eCx >= 0 && eCx < var94.wid && eCy >= 0 && eCy < var94.hei ? var94.cellToRoom[eCx + eCy * var94.wid] : -1);
                    var92 = var106;
                }
                if (var77 != var92) {
                    var var111: Room;
                    if (this._level == null) {
                        var111 = null;
                    } else {
                        var var113: LevelMap = (this._level == null ? null : this._level.map);
                        var111 = var113.getRoomAt(this.cx, this.cy);
                    }
                    var var17: Room;
                    if (e._level == null) {
                        var17 = null;
                    } else {
                        var var119: LevelMap = (e._level == null ? null : e._level.map);
                        var17 = var119.getRoomAt(e.cx, e.cy);
                    }
                    var123 = var111.isConnected(var17);
                } else {
                    var123 = true;
                }
            } else {
                var123 = false;
            }
        } else {
            var123 = false;
        }
        var var26: Bool;
        if (var123) {
            var var18: Float;
            if (e == null) {
                var18 = 99999.0;
            } else {
                var var124: Float;
                if (e == null) {
                    var124 = 99999.0;
                } else {
                    var var131: Float;
                    var131 = this.cx + this.xr - (e.cx + e.xr);
                    var var144: Float;
                    var144 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var124 = var131 * var131 + var144 * var144;
                }
                var18 = Math.sqrt(var124);
            }
            var26 = var18 <= (cast 15) * (this.affects[33].length > 0 ? 1 : 2);
        } else {
            var26 = false;
        }
        var var180: Bool;
        if (var26) {
            var var160: LevelMap = (this._level == null ? null : this._level.map);
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            var180 = !(var160.hasColl(eCx2, eCy2));
        } else {
            var180 = false;
        }
        var var181: Bool;
        var var31: Null<Int>;
        var var7: Entity;
        var var35: Bool;
        if (var180) {
            var181 = false;
            var31 = null;
            var7 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var35 = false;
            } else {
                var var184: LevelMap = (this._level == null ? null : this._level.map);
                var eCx3: Int;
                eCx3 = e.cx;
                var eCy3: Int;
                eCy3 = e.cy;
                var35 = var184.hasColl(eCx3, eCy3);
            }
        } else {
            return false;
        }
        if (var35) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var225: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var238: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var247: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var260: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var31 != null) {
            var var261: Int = var225;
            var var262: Int = var238;
            var var263: Int = var247;
            var var38: Int = var260;
            var var265: LevelMap = (this._level == null ? null : this._level.map);
            var var11: LevelMap;
            var var44: Bool;
            if (var225 >= 0 && var225 < var265.wid && var238 >= 0 && var238 < var265.hei) {
                if (var265.hasColl(var225, var238) && var265.collisions[var225 + var238 * var265.wid] & 4 == 0) {
                    if (var181) {
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        if (var225 >= 0 && var225 < var11.wid && var238 >= 0 && var238 < var11.hei) {
                            if (var11.collisions[var225 + var238 * var11.wid] & 8 != 0) {
                                if (var225 < 0 || var225 >= var11.wid || var238 + 1 < 0 || var238 + 1 >= var11.hei || var11.collisions[var225 + (var238 + 1) * var11.wid] & 1 != 0) {
                                    var44 = var225 >= 0 && var225 < var11.wid && var238 - 1 >= 0 && var238 - 1 < var11.hei && var11.collisions[var225 + (var238 - 1) * var11.wid] & 512 != 0;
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
                if (var181) {
                    if (this._level == null) {
                        var11 = null;
                    } else {
                        var11 = this._level.map;
                    }
                    if (var225 >= 0 && var225 < var11.wid && var238 >= 0 && var238 < var11.hei) {
                        if (var11.collisions[var225 + var238 * var11.wid] & 8 != 0) {
                            if (var225 < 0 || var225 >= var11.wid || var238 + 1 < 0 || var238 + 1 >= var11.hei || var11.collisions[var225 + (var238 + 1) * var11.wid] & 1 != 0) {
                                var44 = var225 >= 0 && var225 < var11.wid && var238 - 1 >= 0 && var238 - 1 < var11.hei && var11.collisions[var225 + (var238 - 1) * var11.wid] & 512 != 0;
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
            var var46: Bool;
            if (!var44) {
                var var351: LevelMap = (this._level == null ? null : this._level.map);
                var var353: Int;
                var353 = cast(var31, Int);
                var var356: Int;
                var356 = var225 + var238 * var351.wid;
                if (var356 >= var351.fastSpots.length) {
                    var46 = false;
                } else {
                    var var47: SpotFlags;
                    var47 = var351.fastSpots[var356];
                    if (var47 != null && (var353 > 31 ? var47.high : var47.low) & 1 << var353 != 0) { var46 = true; } else { var46 = false; }
                }
            } else {
                var46 = true;
            }
            var var480: Bool;
            if (var46) {
                var var370: LevelMap = (this._level == null ? null : this._level.map);
                var var42: LevelMap;
                var var48: Bool;
                if (var247 >= 0 && var247 < var370.wid && var260 >= 0 && var260 < var370.hei) {
                    if (var370.hasColl(var247, var260) && var370.collisions[var247 + var260 * var370.wid] & 4 == 0) {
                        if (var181) {
                            if (this._level == null) {
                                var42 = null;
                            } else {
                                var42 = this._level.map;
                            }
                            if (var247 >= 0 && var247 < var42.wid && var260 >= 0 && var260 < var42.hei) {
                                if (var42.collisions[var247 + var260 * var42.wid] & 8 != 0) {
                                    if (var247 < 0 || var247 >= var42.wid || var260 + 1 < 0 || var260 + 1 >= var42.hei || var42.collisions[var247 + (var260 + 1) * var42.wid] & 1 != 0) {
                                        var48 = var247 >= 0 && var247 < var42.wid && var260 - 1 >= 0 && var260 - 1 < var42.hei && var42.collisions[var247 + (var260 - 1) * var42.wid] & 512 != 0;
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = true;
                    }
                } else {
                    if (var181) {
                        if (this._level == null) {
                            var42 = null;
                        } else {
                            var42 = this._level.map;
                        }
                        if (var247 >= 0 && var247 < var42.wid && var260 >= 0 && var260 < var42.hei) {
                            if (var42.collisions[var247 + var260 * var42.wid] & 8 != 0) {
                                if (var247 < 0 || var247 >= var42.wid || var260 + 1 < 0 || var260 + 1 >= var42.hei || var42.collisions[var247 + (var260 + 1) * var42.wid] & 1 != 0) {
                                    var48 = var247 >= 0 && var247 < var42.wid && var260 - 1 >= 0 && var260 - 1 < var42.hei && var42.collisions[var247 + (var260 - 1) * var42.wid] & 512 != 0;
                                } else {
                                    var48 = true;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                }
                var var49: Bool;
                if (!var48) {
                    var var461: LevelMap = (this._level == null ? null : this._level.map);
                    var var463: Int;
                    var463 = cast(var31, Int);
                    var var466: Int;
                    var466 = var247 + var260 * var461.wid;
                    if (var466 >= var461.fastSpots.length) {
                        var49 = false;
                    } else {
                        var var471: SpotFlags;
                        var471 = var461.fastSpots[var466];
                        if (var471 != null && (var463 > 31 ? var471.high : var471.low) & 1 << var463 != 0) { var49 = true; } else { var49 = false; }
                    }
                } else {
                    var49 = true;
                }
                var480 = !var49;
            } else {
                var480 = true;
            }
            if (var480) {
                return false;
            }
            var var483: Int = var260 - var238;
            var var484: Int = var247 - var225;
            var var486: Int = (var483 < 0 ? -var483 : var483);
            var var488: Int = (var484 < 0 ? -var484 : var484);
            var var489: Bool = var486 > var488;
            if (var486 > var488) {
                var261 = var238;
                var262 = var225;
                var263 = var260;
                var38 = var247;
            }
            if (var263 < var261) {
                var var490: Int;
                var490 = var261;
                var261 = var263;
                var263 = var490;
                var var491: Int;
                var491 = var262;
                var262 = var38;
                var38 = var491;
            }
            var var492: Int = var263 - var261;
            var var493: Int = var38 - var262;
            var var495T: Int = (var493 < 0 ? -var493 : var493);
            var var495: Int = Math.floor(var495T);
            var var499: Int = Math.floor(var492 / 2.0);
            var var53: Int = var262;
            var var54: Int = (var262 < var38 ? 1 : -1);
            var var500: Bool = true;
            if (var489) {
                var var56: Int;
                var56 = var263 + 1;
                for (var501 in var261...var56) {
                    var var503: LevelMap = (var7._level == null ? null : var7._level.map);
                    var var536: LevelMap;
                    var var62: Bool;
                    if (var53 >= 0 && var53 < var503.wid && var501 >= 0 && var501 < var503.hei) {
                        var var522: Bool;
                        if (var53 >= 0 && var53 < var503.wid && var501 >= 0 && var501 < var503.hei) {
                            var wid2: Int;
                            wid2 = var503.wid;
                            var522 = var503.collisions[var53 + var501 * var503.wid] & 1 != 0;
                        } else {
                            var522 = true;
                        }
                        if (var522) {
                            var wid3: Int;
                            wid3 = var503.wid;
                            if (var503.collisions[var53 + var501 * var503.wid] & 4 == 0) {
                                if (var181) {
                                    if (var7._level == null) {
                                        var536 = null;
                                    } else {
                                        var536 = var7._level.map;
                                    }
                                    if (var53 >= 0 && var53 < var536.wid && var501 >= 0 && var501 < var536.hei) {
                                        if (var536.collisions[var53 + var501 * var536.wid] & 8 != 0) {
                                            if (var53 < 0 || var53 >= var536.wid || var501 + 1 < 0 || var501 + 1 >= var536.hei || var536.collisions[var53 + (var501 + 1) * var536.wid] & 1 != 0) {
                                                var62 = var53 >= 0 && var53 < var536.wid && var501 - 1 >= 0 && var501 - 1 < var536.hei && var536.collisions[var53 + (var501 - 1) * var536.wid] & 512 != 0;
                                            } else {
                                                var62 = true;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                } else {
                                    var62 = false;
                                }
                            } else {
                                var62 = true;
                            }
                        } else {
                            var62 = true;
                        }
                    } else {
                        if (var181) {
                            if (var7._level == null) {
                                var536 = null;
                            } else {
                                var536 = var7._level.map;
                            }
                            if (var53 >= 0 && var53 < var536.wid && var501 >= 0 && var501 < var536.hei) {
                                if (var536.collisions[var53 + var501 * var536.wid] & 8 != 0) {
                                    if (var53 < 0 || var53 >= var536.wid || var501 + 1 < 0 || var501 + 1 >= var536.hei || var536.collisions[var53 + (var501 + 1) * var536.wid] & 1 != 0) {
                                        var62 = var53 >= 0 && var53 < var536.wid && var501 - 1 >= 0 && var501 - 1 < var536.hei && var536.collisions[var53 + (var501 - 1) * var536.wid] & 512 != 0;
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    var62 = false;
                                }
                            } else {
                                var62 = false;
                            }
                        } else {
                            var62 = false;
                        }
                    }
                    var var64: Bool;
                    if (!var62) {
                        var var590: LevelMap = (var7._level == null ? null : var7._level.map);
                        var var592: Int;
                        var592 = cast(var31, Int);
                        var wid4: Int;
                        wid4 = var590.wid;
                        var var595: Int;
                        var595 = var53 + var501 * var590.wid;
                        if (var595 >= var590.fastSpots.length) {
                            var64 = false;
                        } else {
                            var var600: SpotFlags;
                            var600 = var590.fastSpots[var595];
                            if (var600 != null && (var592 > 31 ? var600.high : var600.low) & 1 << var592 != 0) { var64 = true; } else { var64 = false; }
                        }
                    } else {
                        var64 = true;
                    }
                    if (!var64) {
                        var500 = false;
                        break;
                    }
                    var var610: Int;
                    var610 = var499 - var495;
                    var499 = var610;
                    if (var610 < 0) {
                        var53 += var54;
                        var499 += var492;
                    }
                }
            } else {
                var var616: Int;
                var616 = var263 + 1;
                for (var617 in var261...var616) {
                    var var619: LevelMap = (var7._level == null ? null : var7._level.map);
                    var var655: LevelMap;
                    var var710: Bool;
                    if (var617 >= 0 && var617 < var619.wid && var53 >= 0 && var53 < var619.hei) {
                        var var641: Bool;
                        if (var617 >= 0 && var617 < var619.wid && var53 >= 0 && var53 < var619.hei) {
                            var wid5: Int;
                            wid5 = var619.wid;
                            var641 = var619.collisions[var617 + var53 * var619.wid] & 1 != 0;
                        } else {
                            var641 = true;
                        }
                        if (var641) {
                            var wid6: Int;
                            wid6 = var619.wid;
                            if (var619.collisions[var617 + var53 * var619.wid] & 4 == 0) {
                                if (var181) {
                                    if (var7._level == null) {
                                        var655 = null;
                                    } else {
                                        var655 = var7._level.map;
                                    }
                                    if (var617 >= 0 && var617 < var655.wid && var53 >= 0 && var53 < var655.hei) {
                                        if (var655.collisions[var617 + var53 * var655.wid] & 8 != 0) {
                                            if (var617 < 0 || var617 >= var655.wid || var53 + 1 < 0 || var53 + 1 >= var655.hei || var655.collisions[var617 + (var53 + 1) * var655.wid] & 1 != 0) {
                                                var710 = var617 >= 0 && var617 < var655.wid && var53 - 1 >= 0 && var53 - 1 < var655.hei && var655.collisions[var617 + (var53 - 1) * var655.wid] & 512 != 0;
                                            } else {
                                                var710 = true;
                                            }
                                        } else {
                                            var710 = false;
                                        }
                                    } else {
                                        var710 = false;
                                    }
                                } else {
                                    var710 = false;
                                }
                            } else {
                                var710 = true;
                            }
                        } else {
                            var710 = true;
                        }
                    } else {
                        if (var181) {
                            if (var7._level == null) {
                                var655 = null;
                            } else {
                                var655 = var7._level.map;
                            }
                            if (var617 >= 0 && var617 < var655.wid && var53 >= 0 && var53 < var655.hei) {
                                if (var655.collisions[var617 + var53 * var655.wid] & 8 != 0) {
                                    if (var617 < 0 || var617 >= var655.wid || var53 + 1 < 0 || var53 + 1 >= var655.hei || var655.collisions[var617 + (var53 + 1) * var655.wid] & 1 != 0) {
                                        var710 = var617 >= 0 && var617 < var655.wid && var53 - 1 >= 0 && var53 - 1 < var655.hei && var655.collisions[var617 + (var53 - 1) * var655.wid] & 512 != 0;
                                    } else {
                                        var710 = true;
                                    }
                                } else {
                                    var710 = false;
                                }
                            } else {
                                var710 = false;
                            }
                        } else {
                            var710 = false;
                        }
                    }
                    var var720: Bool;
                    if (!var710) {
                        var var712: LevelMap = (var7._level == null ? null : var7._level.map);
                        var var714: Int;
                        var714 = cast(var31, Int);
                        var wid7: Int;
                        wid7 = var712.wid;
                        var var717: Int;
                        var717 = var617 + var53 * var712.wid;
                        if (var717 >= var712.fastSpots.length) {
                            var720 = false;
                        } else {
                            var var723: SpotFlags;
                            var723 = var712.fastSpots[var717];
                            if (var723 != null && (var714 > 31 ? var723.high : var723.low) & 1 << var714 != 0) { var720 = true; } else { var720 = false; }
                        }
                    } else {
                        var720 = true;
                    }
                    if (!var720) {
                        var500 = false;
                        break;
                    }
                    var var733: Int;
                    var733 = var499 - var495;
                    var499 = var733;
                    if (var733 < 0) {
                        var53 += var54;
                        var499 += var492;
                    }
                }
            }
            return var500;
        }
        var var737: Int = var225;
        var var738: Int = var238;
        var var739: Int = var247;
        var var740: Int = var260;
        var var65: ((Int, Int) -> Bool) = (var181 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var var745: Int;
        var var747: Int;
        if (var65(var225, var238) && var65(var247, var260)) {
            var var744: Int = var260 - var238;
            var745 = var247 - var225;
            var747 = (var744 < 0 ? -var744 : var744);
        } else {
            return false;
        }
        var var749: Int = (var745 < 0 ? -var745 : var745);
        var var750: Bool = var747 > var749;
        if (var747 > var749) {
            var737 = var238;
            var738 = var225;
            var739 = var260;
            var740 = var247;
        }
        if (var739 < var737) {
            var var751: Int = var737;
            var737 = var739;
            var739 = var751;
            var var752: Int = var738;
            var738 = var740;
            var740 = var752;
        }
        var var753: Int = var739 - var737;
        var var754: Int = var740 - var738;
        var var758T: Int = (var754 < 0 ? -var754 : var754);
        var var758: Int = Math.floor(var758T);
        var var762: Int = Math.floor(var753 / 2.0);
        var var763: Int = var738;
        var var764: Int = (var738 < var740 ? 1 : -1);
        var var765: Bool = true;
        if (var750) {
            var var768: Int = var739 + 1;
            for (var769 in var737...var768) {
                if (!var65(var763, var769)) {
                    var765 = false;
                    break;
                }
                var var772: Int;
                var772 = var762 - var758;
                var762 = var772;
                if (var772 < 0) {
                    var763 += var764;
                    var762 += var753;
                }
            }
        } else {
            var var778: Int = var739 + 1;
            for (var779 in var737...var778) {
                if (!var65(var779, var763)) {
                    var765 = false;
                    break;
                }
                var var782: Int;
                var782 = var762 - var758;
                var762 = var782;
                if (var782 < 0) {
                    var763 += var764;
                    var762 += var753;
                }
            }
        }
        return var765;
    }

    public override function behaviourAi(): Void {
        if (this.javelinAndTeleportPhase) {
            return;
        }
        var var9: Float;
        var var11: Float;
        if (this.nemesisTarget != null && super.get_pf() != null) {
            super.setAttackTarget(this.nemesisTarget);
            if (this.aTarget.get_pf() == super.get_pf()) {
                var var17: Bool;
                if (!this.isRunning) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var8: Float;
                    if (aTarget3 == null) {
                        var8 = 99999.0;
                    } else {
                        if (aTarget3 == null) {
                            var9 = 99999.0;
                        } else {
                            var11 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var var96: Float;
                            var96 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                            var9 = var11 * var11 + var96 * var96;
                        }
                        var8 = Math.sqrt(var9);
                    }
                    var17 = var8 >= 5.0;
                } else {
                    var17 = false;
                }
                var var18: Bool;
                if (var17) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var dir2: Int;
                    dir2 = this.dir;
                    var var19: Int;
                    if (aTarget4 == null) {
                        var19 = this.dir;
                    } else {
                        var var106: Float;
                        var106 = this.cx + this.xr;
                        var9 = (aTarget4.cx + aTarget4.xr) * 24.0;
                        var19 = (var9 < var106 * 24.0 ? -1 : 1);
                    }
                    var18 = dir2 == var19;
                } else {
                    var18 = false;
                }
                if (var18) {
                    this.isRunning = true;
                } else {
                    var var20: Bool;
                    if (this.isRunning) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        var var114: Float;
                        if (aTarget5 == null) {
                            var114 = 99999.0;
                        } else {
                            if (aTarget5 == null) {
                                var9 = 99999.0;
                            } else {
                                var11 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                                var var137: Float;
                                var137 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                                var9 = var11 * var11 + var137 * var137;
                            }
                            var114 = Math.sqrt(var9);
                        }
                        var20 = var114 < 4.0;
                    } else {
                        var20 = false;
                    }
                    if (var20) {
                        this.isRunning = false;
                    }
                }
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                if (this.aTarget.get_pf() != null) {
                    var walkY2: Int;
                    walkY2 = this.aTarget.get_pf().walkY;
                    if (walkY2 >= super.get_pf().walkY) {
                        var left2: Int;
                        left2 = super.get_pf().left;
                        var var165: Bool;
                        if (left2 < this.aTarget.cx) {
                            var aTargetCx: Int;
                            aTargetCx = this.aTarget.cx;
                            var pf: Platform;
                            pf = super.get_pf();
                            var165 = aTargetCx < pf.left + pf.wid - 1;
                        } else {
                            var165 = false;
                        }
                        if (var165) {
                            this.isRunning = false;
                            super.clearNemesisTarget();
                            return;
                        }
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var var168: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        var var177: Float;
                        if (super.get_pf() == null) {
                            var177 = 0.0;
                        } else {
                            var9 = this.cx + this.xr;
                            var var182: Int;
                            if (var168 == -1) {
                                var182 = super.get_pf().left;
                            } else {
                                var pf2: Platform;
                                pf2 = super.get_pf();
                                var182 = pf2.left + pf2.wid - 1 + 1;
                            }
                            var11 = var182;
                            var var190: Float;
                            var190 = var9 - var11;
                            var11 = (var9 - var11 < 0.0 ? -var190 : var190);
                            var177 = var11;
                        }
                        if (var177 >= 2.0) {
                            this.isRunning = true;
                            var move2: tool.AutoMove;
                            move2 = this.move;
                            var pf3: Platform;
                            pf3 = super.get_pf();
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var var196: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            var var205: Int = (var196 == -1 ? pf3.left : pf3.left + pf3.wid - 1);
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            move2.goto(var205, pf4.walkY);
                        } else {
                            this.isRunning = false;
                            var var247: Bool;
                            if (this.aTarget != null) {
                                var aTarget7: Entity;
                                aTarget7 = this.aTarget;
                                var var234: Bool;
                                if (!Std.is(aTarget7, en.inter.Door) && !Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                                    var234 = false;
                                } else {
                                    var var28: LevelMap = (this._level == null ? null : this._level.map);
                                    var cx2: Int;
                                    cx2 = aTarget7.cx;
                                    var cy2: Int;
                                    cy2 = aTarget7.cy;
                                    var234 = var28.hasColl(cx2, cy2);
                                }
                                if (var234) {
                                    var247 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, false, null) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, false, null);
                                } else {
                                    var var252: Int;
                                    var252 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                    var var260: Int;
                                    var260 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                    var var265: Int;
                                    var265 = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                                    var var278: Int;
                                    var278 = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                                    if (null != null) {
                                        var var279: Int;
                                        var279 = var252;
                                        var var38: Int;
                                        var38 = var260;
                                        var var39: Int;
                                        var39 = var265;
                                        var var40: Int;
                                        var40 = var278;
                                        var var281: LevelMap = (this._level == null ? null : this._level.map);
                                        var var31: LevelMap;
                                        var var46: Bool;
                                        if (var252 >= 0 && var252 < var281.wid && var260 >= 0 && var260 < var281.hei) {
                                            if (var281.hasColl(var252, var260) && var281.collisions[var252 + var260 * var281.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var31 = null;
                                                    } else {
                                                        var31 = this._level.map;
                                                    }
                                                    if (var252 >= 0 && var252 < var31.wid && var260 >= 0 && var260 < var31.hei) {
                                                        if (var31.collisions[var252 + var260 * var31.wid] & 8 != 0) {
                                                            if (var31.hasColl(var252, var260 + 1)) {
                                                                var46 = var252 >= 0 && var252 < var31.wid && var260 - 1 >= 0 && var260 - 1 < var31.hei && var31.collisions[var252 + (var260 - 1) * var31.wid] & 512 != 0;
                                                            } else {
                                                                var46 = true;
                                                            }
                                                        } else {
                                                            var46 = false;
                                                        }
                                                    } else {
                                                        var46 = false;
                                                    }
                                                } else {
                                                    var46 = false;
                                                }
                                            } else {
                                                var46 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var31 = null;
                                                } else {
                                                    var31 = this._level.map;
                                                }
                                                if (var252 >= 0 && var252 < var31.wid && var260 >= 0 && var260 < var31.hei) {
                                                    if (var31.collisions[var252 + var260 * var31.wid] & 8 != 0) {
                                                        if (var31.hasColl(var252, var260 + 1)) {
                                                            var46 = var252 >= 0 && var252 < var31.wid && var260 - 1 >= 0 && var260 - 1 < var31.hei && var31.collisions[var252 + (var260 - 1) * var31.wid] & 512 != 0;
                                                        } else {
                                                            var46 = true;
                                                        }
                                                    } else {
                                                        var46 = false;
                                                    }
                                                } else {
                                                    var46 = false;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        }
                                        var var49: Bool;
                                        if (!var46) {
                                            var var367: LevelMap = (this._level == null ? null : this._level.map);
                                            var var369: Int;
                                            var369 = cast(null, Int);
                                            var var372: Int;
                                            var372 = var252 + var260 * var367.wid;
                                            if (var372 >= var367.fastSpots.length) {
                                                var49 = false;
                                            } else {
                                                var var50: SpotFlags;
                                                var50 = var367.fastSpots[var372];
                                                if (var50 != null && (var369 > 31 ? var50.high : var50.low) & 1 << var369 != 0) { var49 = true; } else { var49 = false; }
                                            }
                                        } else {
                                            var49 = true;
                                        }
                                        var var493: Bool;
                                        if (var49) {
                                            var var383: LevelMap = (this._level == null ? null : this._level.map);
                                            var var44: LevelMap;
                                            var var52: Bool;
                                            if (var265 >= 0 && var265 < var383.wid && var278 >= 0 && var278 < var383.hei) {
                                                if (var383.hasColl(var265, var278) && var383.collisions[var265 + var278 * var383.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var44 = null;
                                                        } else {
                                                            var44 = this._level.map;
                                                        }
                                                        if (var265 >= 0 && var265 < var44.wid && var278 >= 0 && var278 < var44.hei) {
                                                            if (var44.collisions[var265 + var278 * var44.wid] & 8 != 0) {
                                                                if (var44.hasColl(var265, var278 + 1)) {
                                                                    var52 = var265 >= 0 && var265 < var44.wid && var278 - 1 >= 0 && var278 - 1 < var44.hei && var44.collisions[var265 + (var278 - 1) * var44.wid] & 512 != 0;
                                                                } else {
                                                                    var52 = true;
                                                                }
                                                            } else {
                                                                var52 = false;
                                                            }
                                                        } else {
                                                            var52 = false;
                                                        }
                                                    } else {
                                                        var52 = false;
                                                    }
                                                } else {
                                                    var52 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var44 = null;
                                                    } else {
                                                        var44 = this._level.map;
                                                    }
                                                    if (var265 >= 0 && var265 < var44.wid && var278 >= 0 && var278 < var44.hei) {
                                                        if (var44.collisions[var265 + var278 * var44.wid] & 8 != 0) {
                                                            if (var44.hasColl(var265, var278 + 1)) {
                                                                var52 = var265 >= 0 && var265 < var44.wid && var278 - 1 >= 0 && var278 - 1 < var44.hei && var44.collisions[var265 + (var278 - 1) * var44.wid] & 512 != 0;
                                                            } else {
                                                                var52 = true;
                                                            }
                                                        } else {
                                                            var52 = false;
                                                        }
                                                    } else {
                                                        var52 = false;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            }
                                            var var53: Bool;
                                            if (!var52) {
                                                var var474: LevelMap = (this._level == null ? null : this._level.map);
                                                var var476: Int;
                                                var476 = cast(null, Int);
                                                var var479: Int;
                                                var479 = var265 + var278 * var474.wid;
                                                if (var479 >= var474.fastSpots.length) {
                                                    var53 = false;
                                                } else {
                                                    var var484: SpotFlags;
                                                    var484 = var474.fastSpots[var479];
                                                    if (var484 != null && (var476 > 31 ? var484.high : var484.low) & 1 << var476 != 0) { var53 = true; } else { var53 = false; }
                                                }
                                            } else {
                                                var53 = true;
                                            }
                                            var493 = !var53;
                                        } else {
                                            var493 = true;
                                        }
                                        if (var493) {
                                            var247 = false;
                                        } else {
                                            var var496: Int;
                                            var496 = var278 - var260;
                                            var var497: Int;
                                            var497 = var265 - var252;
                                            var var499: Int;
                                            var499 = (var496 < 0 ? -var496 : var496);
                                            var var501: Int;
                                            var501 = (var497 < 0 ? -var497 : var497);
                                            var var502: Bool;
                                            var502 = var499 > var501;
                                            if (var499 > var501) {
                                                var279 = var260;
                                                var38 = var252;
                                                var39 = var278;
                                                var40 = var265;
                                            }
                                            if (var39 < var279) {
                                                var var503: Int;
                                                var503 = var279;
                                                var279 = var39;
                                                var39 = var503;
                                                var var504: Int;
                                                var504 = var38;
                                                var38 = var40;
                                                var40 = var504;
                                            }
                                            var var505: Int;
                                            var505 = var39 - var279;
                                            var var506: Int;
                                            var506 = var40 - var38;
                                            var var508: Int;
                                            var var508T: Int = (var506 < 0 ? -var506 : var506);
                                            var508 = Math.floor(var508T);
                                            var var512: Int;
                                            var512 = Math.floor(var505 / 2.0);
                                            var var57: Int;
                                            var57 = var38;
                                            var var58: Int;
                                            var58 = (var38 < var40 ? 1 : -1);
                                            var var513: Bool;
                                            var513 = true;
                                            if (var502) {
                                                var var60: Int;
                                                var60 = var39 + 1;
                                                for (var514 in var279...var60) {
                                                    var var516: LevelMap = (this._level == null ? null : this._level.map);
                                                    var var549: LevelMap;
                                                    var var555: Array<Int>;
                                                    var var556: Int;
                                                    var var558: Int;
                                                    var var560: Int;
                                                    var var66: Bool;
                                                    if (var57 >= 0 && var57 < var516.wid && var514 >= 0 && var514 < var516.hei) {
                                                        var var535: Bool;
                                                        if (var57 >= 0 && var57 < var516.wid && var514 >= 0 && var514 < var516.hei) {
                                                            var wid2: Int;
                                                            wid2 = var516.wid;
                                                            var535 = var516.collisions[var57 + var514 * var516.wid] & 1 != 0;
                                                        } else {
                                                            var535 = true;
                                                        }
                                                        if (var535) {
                                                            var wid3: Int;
                                                            wid3 = var516.wid;
                                                            if (var516.collisions[var57 + var514 * var516.wid] & 4 == 0) {
                                                                if (false) {
                                                                    if (this._level == null) {
                                                                        var549 = null;
                                                                    } else {
                                                                        var549 = this._level.map;
                                                                    }
                                                                    if (var57 >= 0 && var57 < var549.wid && var514 >= 0 && var514 < var549.hei) {
                                                                        var555 = var549.collisions;
                                                                        var556 = var549.wid;
                                                                        var558 = var57 + var514 * var556;
                                                                        var560 = var555[var558];
                                                                        if (var560 & 8 != 0) {
                                                                            if (var549.hasColl(var57, var514 + 1)) {
                                                                                var66 = var57 >= 0 && var57 < var549.wid && var514 - 1 >= 0 && var514 - 1 < var549.hei && var549.collisions[var57 + (var514 - 1) * var549.wid] & 512 != 0;
                                                                            } else {
                                                                                var66 = true;
                                                                            }
                                                                        } else {
                                                                            var66 = false;
                                                                        }
                                                                    } else {
                                                                        var66 = false;
                                                                    }
                                                                } else {
                                                                    var66 = false;
                                                                }
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = true;
                                                        }
                                                    } else {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var549 = null;
                                                            } else {
                                                                var549 = this._level.map;
                                                            }
                                                            if (var57 >= 0 && var57 < var549.wid && var514 >= 0 && var514 < var549.hei) {
                                                                var555 = var549.collisions;
                                                                var556 = var549.wid;
                                                                var558 = var57 + var514 * var556;
                                                                var560 = var555[var558];
                                                                if (var560 & 8 != 0) {
                                                                    if (var549.hasColl(var57, var514 + 1)) {
                                                                        var66 = var57 >= 0 && var57 < var549.wid && var514 - 1 >= 0 && var514 - 1 < var549.hei && var549.collisions[var57 + (var514 - 1) * var549.wid] & 512 != 0;
                                                                    } else {
                                                                        var66 = true;
                                                                    }
                                                                } else {
                                                                    var66 = false;
                                                                }
                                                            } else {
                                                                var66 = false;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    }
                                                    var var68: Bool;
                                                    if (!var66) {
                                                        var var603: LevelMap = (this._level == null ? null : this._level.map);
                                                        var var605: Int;
                                                        var605 = cast(null, Int);
                                                        var wid4: Int;
                                                        wid4 = var603.wid;
                                                        var var608: Int;
                                                        var608 = var57 + var514 * var603.wid;
                                                        if (var608 >= var603.fastSpots.length) {
                                                            var68 = false;
                                                        } else {
                                                            var fastSpots2: Array<SpotFlags>;
                                                            fastSpots2 = cast var603.fastSpots;
                                                            var var613: SpotFlags;
                                                            var613 = var603.fastSpots[var608];
                                                            if (var613 != null && (var605 > 31 ? var613.high : var613.low) & 1 << var605 != 0) { var68 = true; } else { var68 = false; }
                                                        }
                                                    } else {
                                                        var68 = true;
                                                    }
                                                    if (!var68) {
                                                        var513 = false;
                                                        break;
                                                    }
                                                    var var623: Int;
                                                    var623 = var512 - var508;
                                                    var512 = var623;
                                                    if (var623 < 0) {
                                                        var57 += var58;
                                                        var512 += var505;
                                                    }
                                                }
                                            } else {
                                                var var629: Int;
                                                var629 = var39 + 1;
                                                for (var630 in var279...var629) {
                                                    var var632: LevelMap = (this._level == null ? null : this._level.map);
                                                    var var668: LevelMap;
                                                    var var674: Array<Int>;
                                                    var var675: Int;
                                                    var var677: Int;
                                                    var var679: Int;
                                                    var var723: Bool;
                                                    if (var630 >= 0 && var630 < var632.wid && var57 >= 0 && var57 < var632.hei) {
                                                        var var654: Bool;
                                                        if (var630 >= 0 && var630 < var632.wid && var57 >= 0 && var57 < var632.hei) {
                                                            var wid5: Int;
                                                            wid5 = var632.wid;
                                                            var654 = var632.collisions[var630 + var57 * var632.wid] & 1 != 0;
                                                        } else {
                                                            var654 = true;
                                                        }
                                                        if (var654) {
                                                            var wid6: Int;
                                                            wid6 = var632.wid;
                                                            if (var632.collisions[var630 + var57 * var632.wid] & 4 == 0) {
                                                                if (false) {
                                                                    if (this._level == null) {
                                                                        var668 = null;
                                                                    } else {
                                                                        var668 = this._level.map;
                                                                    }
                                                                    if (var630 >= 0 && var630 < var668.wid && var57 >= 0 && var57 < var668.hei) {
                                                                        var674 = var668.collisions;
                                                                        var675 = var668.wid;
                                                                        var677 = var630 + var57 * var675;
                                                                        var679 = var674[var677];
                                                                        if (var679 & 8 != 0) {
                                                                            if (var668.hasColl(var630, var57 + 1)) {
                                                                                var723 = var630 >= 0 && var630 < var668.wid && var57 - 1 >= 0 && var57 - 1 < var668.hei && var668.collisions[var630 + (var57 - 1) * var668.wid] & 512 != 0;
                                                                            } else {
                                                                                var723 = true;
                                                                            }
                                                                        } else {
                                                                            var723 = false;
                                                                        }
                                                                    } else {
                                                                        var723 = false;
                                                                    }
                                                                } else {
                                                                    var723 = false;
                                                                }
                                                            } else {
                                                                var723 = true;
                                                            }
                                                        } else {
                                                            var723 = true;
                                                        }
                                                    } else {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var668 = null;
                                                            } else {
                                                                var668 = this._level.map;
                                                            }
                                                            if (var630 >= 0 && var630 < var668.wid && var57 >= 0 && var57 < var668.hei) {
                                                                var674 = var668.collisions;
                                                                var675 = var668.wid;
                                                                var677 = var630 + var57 * var675;
                                                                var679 = var674[var677];
                                                                if (var679 & 8 != 0) {
                                                                    if (var668.hasColl(var630, var57 + 1)) {
                                                                        var723 = var630 >= 0 && var630 < var668.wid && var57 - 1 >= 0 && var57 - 1 < var668.hei && var668.collisions[var630 + (var57 - 1) * var668.wid] & 512 != 0;
                                                                    } else {
                                                                        var723 = true;
                                                                    }
                                                                } else {
                                                                    var723 = false;
                                                                }
                                                            } else {
                                                                var723 = false;
                                                            }
                                                        } else {
                                                            var723 = false;
                                                        }
                                                    }
                                                    var var733: Bool;
                                                    if (!var723) {
                                                        var var725: LevelMap = (this._level == null ? null : this._level.map);
                                                        var var727: Int;
                                                        var727 = cast(null, Int);
                                                        var wid7: Int;
                                                        wid7 = var725.wid;
                                                        var var730: Int;
                                                        var730 = var630 + var57 * var725.wid;
                                                        if (var730 >= var725.fastSpots.length) {
                                                            var733 = false;
                                                        } else {
                                                            var fastSpots3: Array<SpotFlags>;
                                                            fastSpots3 = cast var725.fastSpots;
                                                            var var736: SpotFlags;
                                                            var736 = var725.fastSpots[var730];
                                                            if (var736 != null && (var727 > 31 ? var736.high : var736.low) & 1 << var727 != 0) { var733 = true; } else { var733 = false; }
                                                        }
                                                    } else {
                                                        var733 = true;
                                                    }
                                                    if (!var733) {
                                                        var513 = false;
                                                        break;
                                                    }
                                                    var var746: Int;
                                                    var746 = var512 - var508;
                                                    var512 = var746;
                                                    if (var746 < 0) {
                                                        var57 += var58;
                                                        var512 += var505;
                                                    }
                                                }
                                            }
                                            var247 = var513;
                                        }
                                    } else {
                                        var var750: Int;
                                        var750 = var252;
                                        var var751: Int;
                                        var751 = var260;
                                        var var752: Int;
                                        var752 = var265;
                                        var var753: Int;
                                        var753 = var278;
                                        var var69: ((Int, Int) -> Bool) = (false ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (var69(var252, var260) && var69(var265, var278)) {
                                            var var757: Int;
                                            var757 = var278 - var260;
                                            var var758: Int;
                                            var758 = var265 - var252;
                                            var var760: Int;
                                            var760 = (var757 < 0 ? -var757 : var757);
                                            var var762: Int;
                                            var762 = (var758 < 0 ? -var758 : var758);
                                            var var763: Bool;
                                            var763 = var760 > var762;
                                            if (var760 > var762) {
                                                var750 = var260;
                                                var751 = var252;
                                                var752 = var278;
                                                var753 = var265;
                                            }
                                            if (var752 < var750) {
                                                var var764: Int;
                                                var764 = var750;
                                                var750 = var752;
                                                var752 = var764;
                                                var var765: Int;
                                                var765 = var751;
                                                var751 = var753;
                                                var753 = var765;
                                            }
                                            var var766: Int;
                                            var766 = var752 - var750;
                                            var var767: Int;
                                            var767 = var753 - var751;
                                            var var771: Int;
                                            var var771T: Int = (var767 < 0 ? -var767 : var767);
                                            var771 = Math.floor(var771T);
                                            var var775: Int;
                                            var775 = Math.floor(var766 / 2.0);
                                            var var776: Int;
                                            var776 = var751;
                                            var var777: Int;
                                            var777 = (var751 < var753 ? 1 : -1);
                                            var var778: Bool;
                                            var778 = true;
                                            if (var763) {
                                                var var781: Int;
                                                var781 = var752 + 1;
                                                for (var782 in var750...var781) {
                                                    var var783: Bool;
                                                    var783 = var69(var776, var782);
                                                    if (!var783) {
                                                        var778 = false;
                                                        break;
                                                    }
                                                    var var785: Int;
                                                    var785 = var775 - var771;
                                                    var775 = var785;
                                                    if (var785 < 0) {
                                                        var776 += var777;
                                                        var775 += var766;
                                                    }
                                                }
                                            } else {
                                                var var791: Int;
                                                var791 = var752 + 1;
                                                for (var792 in var750...var791) {
                                                    var var793: Bool;
                                                    var793 = var69(var792, var776);
                                                    if (!var793) {
                                                        var778 = false;
                                                        break;
                                                    }
                                                    var var795: Int;
                                                    var795 = var775 - var771;
                                                    var775 = var795;
                                                    if (var795 < 0) {
                                                        var776 += var777;
                                                        var775 += var766;
                                                    }
                                                }
                                            }
                                            var247 = var778;
                                        } else {
                                            var247 = false;
                                        }
                                    }
                                }
                            } else {
                                var247 = false;
                            }
                            if (var247) {
                                var aTarget8: Entity;
                                aTarget8 = this.aTarget;
                                var var801: Int = (aTarget8 == null ? this.dir : ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                                if (var801 != this.dir) {
                                    var var813: Int;
                                    var813 = (-this.dir >= 0 ? 1 : -1);
                                    if (this.onDirChange != null && this.dir != var813) {
                                        this.onDirChange(var813);
                                    }
                                    this.dir = var813;
                                }
                                return;
                            }
                            super.clearNemesisTarget();
                        }
                    } else {
                        var walkY3: Int;
                        walkY3 = this.aTarget.get_pf().walkY;
                        if (walkY3 < super.get_pf().walkY) {
                            var aTarget9: Entity;
                            aTarget9 = this.aTarget;
                            var var822: Int = (aTarget9 == null ? this.dir : ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            var var831: Float;
                            if (super.get_pf() == null) {
                                var831 = 0.0;
                            } else {
                                var9 = this.cx + this.xr;
                                var var837: Int;
                                if (-var822 == -1) {
                                    var837 = super.get_pf().left;
                                } else {
                                    var pf5: Platform;
                                    pf5 = super.get_pf();
                                    var837 = pf5.left + pf5.wid - 1 + 1;
                                }
                                var11 = var837;
                                var var845: Float;
                                var845 = var9 - var11;
                                var11 = (var9 - var11 < 0.0 ? -var845 : var845);
                                var831 = var11;
                            }
                            if (var831 >= 2.0) {
                                var var894: Bool;
                                if (this.aTarget != null) {
                                    var aTarget10: Entity;
                                    aTarget10 = this.aTarget;
                                    var var878: Bool;
                                    if (!Std.is(aTarget10, en.inter.Door) && !Std.is(aTarget10, en.active.EtheralDoorSocle)) {
                                        var878 = false;
                                    } else {
                                        var var858: LevelMap = (this._level == null ? null : this._level.map);
                                        var cx3: Int;
                                        cx3 = aTarget10.cx;
                                        var cy3: Int;
                                        cy3 = aTarget10.cy;
                                        var878 = var858.hasColl(cx3, cy3);
                                    }
                                    if (var878) {
                                        var894 = super.sightCheckCase(aTarget10.cx - 1, aTarget10.cy, false, null) || super.sightCheckCase(aTarget10.cx + 1, aTarget10.cy, false, null);
                                    } else {
                                        var var899: Int;
                                        var899 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                        var var907: Int;
                                        var907 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                        var var912: Int;
                                        var912 = Std.int((aTarget10.cx + aTarget10.xr) * 24.0 / 24.0);
                                        var var925: Int;
                                        var925 = Std.int(((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5) / 24.0);
                                        if (null != null) {
                                            var var926: Int;
                                            var926 = var899;
                                            var var927: Int;
                                            var927 = var907;
                                            var var928: Int;
                                            var928 = var912;
                                            var var929: Int;
                                            var929 = var925;
                                            var var931: LevelMap = (this._level == null ? null : this._level.map);
                                            var var967: LevelMap;
                                            var var1022: Bool;
                                            if (var899 >= 0 && var899 < var931.wid && var907 >= 0 && var907 < var931.hei) {
                                                if (var931.hasColl(var899, var907) && var931.collisions[var899 + var907 * var931.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var967 = null;
                                                        } else {
                                                            var967 = this._level.map;
                                                        }
                                                        if (var899 >= 0 && var899 < var967.wid && var907 >= 0 && var907 < var967.hei) {
                                                            if (var967.collisions[var899 + var907 * var967.wid] & 8 != 0) {
                                                                if (var967.hasColl(var899, var907 + 1)) {
                                                                    var1022 = var899 >= 0 && var899 < var967.wid && var907 - 1 >= 0 && var907 - 1 < var967.hei && var967.collisions[var899 + (var907 - 1) * var967.wid] & 512 != 0;
                                                                } else {
                                                                    var1022 = true;
                                                                }
                                                            } else {
                                                                var1022 = false;
                                                            }
                                                        } else {
                                                            var1022 = false;
                                                        }
                                                    } else {
                                                        var1022 = false;
                                                    }
                                                } else {
                                                    var1022 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var967 = null;
                                                    } else {
                                                        var967 = this._level.map;
                                                    }
                                                    if (var899 >= 0 && var899 < var967.wid && var907 >= 0 && var907 < var967.hei) {
                                                        if (var967.collisions[var899 + var907 * var967.wid] & 8 != 0) {
                                                            if (var967.hasColl(var899, var907 + 1)) {
                                                                var1022 = var899 >= 0 && var899 < var967.wid && var907 - 1 >= 0 && var907 - 1 < var967.hei && var967.collisions[var899 + (var907 - 1) * var967.wid] & 512 != 0;
                                                            } else {
                                                                var1022 = true;
                                                            }
                                                        } else {
                                                            var1022 = false;
                                                        }
                                                    } else {
                                                        var1022 = false;
                                                    }
                                                } else {
                                                    var1022 = false;
                                                }
                                            }
                                            var var1032: Bool;
                                            if (!var1022) {
                                                var var1024: LevelMap = (this._level == null ? null : this._level.map);
                                                var var1026: Int;
                                                var1026 = cast(null, Int);
                                                var var1029: Int;
                                                var1029 = var899 + var907 * var1024.wid;
                                                if (var1029 >= var1024.fastSpots.length) {
                                                    var1032 = false;
                                                } else {
                                                    var var1035: SpotFlags;
                                                    var1035 = var1024.fastSpots[var1029];
                                                    if (var1035 != null && (var1026 > 31 ? var1035.high : var1035.low) & 1 << var1026 != 0) { var1032 = true; } else { var1032 = false; }
                                                }
                                            } else {
                                                var1032 = true;
                                            }
                                            var var1159: Bool;
                                            if (var1032) {
                                                var var1045: LevelMap = (this._level == null ? null : this._level.map);
                                                var var1081: LevelMap;
                                                var var1136: Bool;
                                                if (var912 >= 0 && var912 < var1045.wid && var925 >= 0 && var925 < var1045.hei) {
                                                    if (var1045.hasColl(var912, var925) && var1045.collisions[var912 + var925 * var1045.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1081 = null;
                                                            } else {
                                                                var1081 = this._level.map;
                                                            }
                                                            if (var912 >= 0 && var912 < var1081.wid && var925 >= 0 && var925 < var1081.hei) {
                                                                if (var1081.collisions[var912 + var925 * var1081.wid] & 8 != 0) {
                                                                    if (var1081.hasColl(var912, var925 + 1)) {
                                                                        var1136 = var912 >= 0 && var912 < var1081.wid && var925 - 1 >= 0 && var925 - 1 < var1081.hei && var1081.collisions[var912 + (var925 - 1) * var1081.wid] & 512 != 0;
                                                                    } else {
                                                                        var1136 = true;
                                                                    }
                                                                } else {
                                                                    var1136 = false;
                                                                }
                                                            } else {
                                                                var1136 = false;
                                                            }
                                                        } else {
                                                            var1136 = false;
                                                        }
                                                    } else {
                                                        var1136 = true;
                                                    }
                                                } else {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1081 = null;
                                                        } else {
                                                            var1081 = this._level.map;
                                                        }
                                                        if (var912 >= 0 && var912 < var1081.wid && var925 >= 0 && var925 < var1081.hei) {
                                                            if (var1081.collisions[var912 + var925 * var1081.wid] & 8 != 0) {
                                                                if (var1081.hasColl(var912, var925 + 1)) {
                                                                    var1136 = var912 >= 0 && var912 < var1081.wid && var925 - 1 >= 0 && var925 - 1 < var1081.hei && var1081.collisions[var912 + (var925 - 1) * var1081.wid] & 512 != 0;
                                                                } else {
                                                                    var1136 = true;
                                                                }
                                                            } else {
                                                                var1136 = false;
                                                            }
                                                        } else {
                                                            var1136 = false;
                                                        }
                                                    } else {
                                                        var1136 = false;
                                                    }
                                                }
                                                var var1146: Bool;
                                                if (!var1136) {
                                                    var var1138: LevelMap = (this._level == null ? null : this._level.map);
                                                    var var1140: Int;
                                                    var1140 = cast(null, Int);
                                                    var var1143: Int;
                                                    var1143 = var912 + var925 * var1138.wid;
                                                    if (var1143 >= var1138.fastSpots.length) {
                                                        var1146 = false;
                                                    } else {
                                                        var var1149: SpotFlags;
                                                        var1149 = var1138.fastSpots[var1143];
                                                        if (var1149 != null && (var1140 > 31 ? var1149.high : var1149.low) & 1 << var1140 != 0) { var1146 = true; } else { var1146 = false; }
                                                    }
                                                } else {
                                                    var1146 = true;
                                                }
                                                var1159 = !var1146;
                                            } else {
                                                var1159 = true;
                                            }
                                            if (var1159) {
                                                var894 = false;
                                            } else {
                                                var var1162: Int;
                                                var1162 = var925 - var907;
                                                var var1163: Int;
                                                var1163 = var912 - var899;
                                                var var1165: Int;
                                                var1165 = (var1162 < 0 ? -var1162 : var1162);
                                                var var1167: Int;
                                                var1167 = (var1163 < 0 ? -var1163 : var1163);
                                                var var1168: Bool;
                                                var1168 = var1165 > var1167;
                                                if (var1165 > var1167) {
                                                    var926 = var907;
                                                    var927 = var899;
                                                    var928 = var925;
                                                    var929 = var912;
                                                }
                                                if (var928 < var926) {
                                                    var var1169: Int;
                                                    var1169 = var926;
                                                    var926 = var928;
                                                    var928 = var1169;
                                                    var var1170: Int;
                                                    var1170 = var927;
                                                    var927 = var929;
                                                    var929 = var1170;
                                                }
                                                var var1171: Int;
                                                var1171 = var928 - var926;
                                                var var1172: Int;
                                                var1172 = var929 - var927;
                                                var var1176: Int;
                                                var var1176T: Int = (var1172 < 0 ? -var1172 : var1172);
                                                var1176 = Math.floor(var1176T);
                                                var var1180: Int;
                                                var1180 = Math.floor(var1171 / 2.0);
                                                var var1181: Int;
                                                var1181 = var927;
                                                var var1182: Int;
                                                var1182 = (var927 < var929 ? 1 : -1);
                                                var var1183: Bool;
                                                var1183 = true;
                                                if (var1168) {
                                                    var var1186: Int;
                                                    var1186 = var928 + 1;
                                                    for (var1187 in var926...var1186) {
                                                        var var1189: LevelMap = (this._level == null ? null : this._level.map);
                                                        var var1225: LevelMap;
                                                        var var1231: Array<Int>;
                                                        var var1232: Int;
                                                        var var1234: Int;
                                                        var var1236: Int;
                                                        var var1280: Bool;
                                                        if (var1181 >= 0 && var1181 < var1189.wid && var1187 >= 0 && var1187 < var1189.hei) {
                                                            var var1211: Bool;
                                                            if (var1181 >= 0 && var1181 < var1189.wid && var1187 >= 0 && var1187 < var1189.hei) {
                                                                var wid8: Int;
                                                                wid8 = var1189.wid;
                                                                var1211 = var1189.collisions[var1181 + var1187 * var1189.wid] & 1 != 0;
                                                            } else {
                                                                var1211 = true;
                                                            }
                                                            if (var1211) {
                                                                var wid9: Int;
                                                                wid9 = var1189.wid;
                                                                if (var1189.collisions[var1181 + var1187 * var1189.wid] & 4 == 0) {
                                                                    if (false) {
                                                                        if (this._level == null) {
                                                                            var1225 = null;
                                                                        } else {
                                                                            var1225 = this._level.map;
                                                                        }
                                                                        if (var1181 >= 0 && var1181 < var1225.wid && var1187 >= 0 && var1187 < var1225.hei) {
                                                                            var1231 = var1225.collisions;
                                                                            var1232 = var1225.wid;
                                                                            var1234 = var1181 + var1187 * var1232;
                                                                            var1236 = var1231[var1234];
                                                                            if (var1236 & 8 != 0) {
                                                                                if (var1225.hasColl(var1181, var1187 + 1)) {
                                                                                    var1280 = var1181 >= 0 && var1181 < var1225.wid && var1187 - 1 >= 0 && var1187 - 1 < var1225.hei && var1225.collisions[var1181 + (var1187 - 1) * var1225.wid] & 512 != 0;
                                                                                } else {
                                                                                    var1280 = true;
                                                                                }
                                                                            } else {
                                                                                var1280 = false;
                                                                            }
                                                                        } else {
                                                                            var1280 = false;
                                                                        }
                                                                    } else {
                                                                        var1280 = false;
                                                                    }
                                                                } else {
                                                                    var1280 = true;
                                                                }
                                                            } else {
                                                                var1280 = true;
                                                            }
                                                        } else {
                                                            if (false) {
                                                                if (this._level == null) {
                                                                    var1225 = null;
                                                                } else {
                                                                    var1225 = this._level.map;
                                                                }
                                                                if (var1181 >= 0 && var1181 < var1225.wid && var1187 >= 0 && var1187 < var1225.hei) {
                                                                    var1231 = var1225.collisions;
                                                                    var1232 = var1225.wid;
                                                                    var1234 = var1181 + var1187 * var1232;
                                                                    var1236 = var1231[var1234];
                                                                    if (var1236 & 8 != 0) {
                                                                        if (var1225.hasColl(var1181, var1187 + 1)) {
                                                                            var1280 = var1181 >= 0 && var1181 < var1225.wid && var1187 - 1 >= 0 && var1187 - 1 < var1225.hei && var1225.collisions[var1181 + (var1187 - 1) * var1225.wid] & 512 != 0;
                                                                        } else {
                                                                            var1280 = true;
                                                                        }
                                                                    } else {
                                                                        var1280 = false;
                                                                    }
                                                                } else {
                                                                    var1280 = false;
                                                                }
                                                            } else {
                                                                var1280 = false;
                                                            }
                                                        }
                                                        var var1290: Bool;
                                                        if (!var1280) {
                                                            var var1282: LevelMap = (this._level == null ? null : this._level.map);
                                                            var var1284: Int;
                                                            var1284 = cast(null, Int);
                                                            var wid10: Int;
                                                            wid10 = var1282.wid;
                                                            var var1287: Int;
                                                            var1287 = var1181 + var1187 * var1282.wid;
                                                            if (var1287 >= var1282.fastSpots.length) {
                                                                var1290 = false;
                                                            } else {
                                                                var fastSpots4: Array<SpotFlags>;
                                                                fastSpots4 = cast var1282.fastSpots;
                                                                var var1293: SpotFlags;
                                                                var1293 = var1282.fastSpots[var1287];
                                                                if (var1293 != null && (var1284 > 31 ? var1293.high : var1293.low) & 1 << var1284 != 0) { var1290 = true; } else { var1290 = false; }
                                                            }
                                                        } else {
                                                            var1290 = true;
                                                        }
                                                        if (!var1290) {
                                                            var1183 = false;
                                                            break;
                                                        }
                                                        var var1303: Int;
                                                        var1303 = var1180 - var1176;
                                                        var1180 = var1303;
                                                        if (var1303 < 0) {
                                                            var1181 += var1182;
                                                            var1180 += var1171;
                                                        }
                                                    }
                                                } else {
                                                    var var1309: Int;
                                                    var1309 = var928 + 1;
                                                    for (var1310 in var926...var1309) {
                                                        var var1312: LevelMap = (this._level == null ? null : this._level.map);
                                                        var var1348: LevelMap;
                                                        var var1354: Array<Int>;
                                                        var var1355: Int;
                                                        var var1357: Int;
                                                        var var1359: Int;
                                                        var var1403: Bool;
                                                        if (var1310 >= 0 && var1310 < var1312.wid && var1181 >= 0 && var1181 < var1312.hei) {
                                                            var var1334: Bool;
                                                            if (var1310 >= 0 && var1310 < var1312.wid && var1181 >= 0 && var1181 < var1312.hei) {
                                                                var wid11: Int;
                                                                wid11 = var1312.wid;
                                                                var1334 = var1312.collisions[var1310 + var1181 * var1312.wid] & 1 != 0;
                                                            } else {
                                                                var1334 = true;
                                                            }
                                                            if (var1334) {
                                                                var wid12: Int;
                                                                wid12 = var1312.wid;
                                                                if (var1312.collisions[var1310 + var1181 * var1312.wid] & 4 == 0) {
                                                                    if (false) {
                                                                        if (this._level == null) {
                                                                            var1348 = null;
                                                                        } else {
                                                                            var1348 = this._level.map;
                                                                        }
                                                                        if (var1310 >= 0 && var1310 < var1348.wid && var1181 >= 0 && var1181 < var1348.hei) {
                                                                            var1354 = var1348.collisions;
                                                                            var1355 = var1348.wid;
                                                                            var1357 = var1310 + var1181 * var1355;
                                                                            var1359 = var1354[var1357];
                                                                            if (var1359 & 8 != 0) {
                                                                                if (var1348.hasColl(var1310, var1181 + 1)) {
                                                                                    var1403 = var1310 >= 0 && var1310 < var1348.wid && var1181 - 1 >= 0 && var1181 - 1 < var1348.hei && var1348.collisions[var1310 + (var1181 - 1) * var1348.wid] & 512 != 0;
                                                                                } else {
                                                                                    var1403 = true;
                                                                                }
                                                                            } else {
                                                                                var1403 = false;
                                                                            }
                                                                        } else {
                                                                            var1403 = false;
                                                                        }
                                                                    } else {
                                                                        var1403 = false;
                                                                    }
                                                                } else {
                                                                    var1403 = true;
                                                                }
                                                            } else {
                                                                var1403 = true;
                                                            }
                                                        } else {
                                                            if (false) {
                                                                if (this._level == null) {
                                                                    var1348 = null;
                                                                } else {
                                                                    var1348 = this._level.map;
                                                                }
                                                                if (var1310 >= 0 && var1310 < var1348.wid && var1181 >= 0 && var1181 < var1348.hei) {
                                                                    var1354 = var1348.collisions;
                                                                    var1355 = var1348.wid;
                                                                    var1357 = var1310 + var1181 * var1355;
                                                                    var1359 = var1354[var1357];
                                                                    if (var1359 & 8 != 0) {
                                                                        if (var1348.hasColl(var1310, var1181 + 1)) {
                                                                            var1403 = var1310 >= 0 && var1310 < var1348.wid && var1181 - 1 >= 0 && var1181 - 1 < var1348.hei && var1348.collisions[var1310 + (var1181 - 1) * var1348.wid] & 512 != 0;
                                                                        } else {
                                                                            var1403 = true;
                                                                        }
                                                                    } else {
                                                                        var1403 = false;
                                                                    }
                                                                } else {
                                                                    var1403 = false;
                                                                }
                                                            } else {
                                                                var1403 = false;
                                                            }
                                                        }
                                                        var var1413: Bool;
                                                        if (!var1403) {
                                                            var var1405: LevelMap = (this._level == null ? null : this._level.map);
                                                            var var1407: Int;
                                                            var1407 = cast(null, Int);
                                                            var wid13: Int;
                                                            wid13 = var1405.wid;
                                                            var var1410: Int;
                                                            var1410 = var1310 + var1181 * var1405.wid;
                                                            if (var1410 >= var1405.fastSpots.length) {
                                                                var1413 = false;
                                                            } else {
                                                                var fastSpots5: Array<SpotFlags>;
                                                                fastSpots5 = cast var1405.fastSpots;
                                                                var var1416: SpotFlags;
                                                                var1416 = var1405.fastSpots[var1410];
                                                                if (var1416 != null && (var1407 > 31 ? var1416.high : var1416.low) & 1 << var1407 != 0) { var1413 = true; } else { var1413 = false; }
                                                            }
                                                        } else {
                                                            var1413 = true;
                                                        }
                                                        if (!var1413) {
                                                            var1183 = false;
                                                            break;
                                                        }
                                                        var var1426: Int;
                                                        var1426 = var1180 - var1176;
                                                        var1180 = var1426;
                                                        if (var1426 < 0) {
                                                            var1181 += var1182;
                                                            var1180 += var1171;
                                                        }
                                                    }
                                                }
                                                var894 = var1183;
                                            }
                                        } else {
                                            var var1430: Int;
                                            var1430 = var899;
                                            var var1431: Int;
                                            var1431 = var907;
                                            var var1432: Int;
                                            var1432 = var912;
                                            var var1433: Int;
                                            var1433 = var925;
                                            var var1434: ((Int, Int) -> Bool) = (false ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                            if (var1434(var899, var907) && var1434(var912, var925)) {
                                                var var1438: Int;
                                                var1438 = var925 - var907;
                                                var var1439: Int;
                                                var1439 = var912 - var899;
                                                var var1441: Int;
                                                var1441 = (var1438 < 0 ? -var1438 : var1438);
                                                var var1443: Int;
                                                var1443 = (var1439 < 0 ? -var1439 : var1439);
                                                var var1444: Bool;
                                                var1444 = var1441 > var1443;
                                                if (var1441 > var1443) {
                                                    var1430 = var907;
                                                    var1431 = var899;
                                                    var1432 = var925;
                                                    var1433 = var912;
                                                }
                                                if (var1432 < var1430) {
                                                    var var1445: Int;
                                                    var1445 = var1430;
                                                    var1430 = var1432;
                                                    var1432 = var1445;
                                                    var var1446: Int;
                                                    var1446 = var1431;
                                                    var1431 = var1433;
                                                    var1433 = var1446;
                                                }
                                                var var1447: Int;
                                                var1447 = var1432 - var1430;
                                                var var1448: Int;
                                                var1448 = var1433 - var1431;
                                                var var1452: Int;
                                                var var1452T: Int = (var1448 < 0 ? -var1448 : var1448);
                                                var1452 = Math.floor(var1452T);
                                                var var1456: Int;
                                                var1456 = Math.floor(var1447 / 2.0);
                                                var var1457: Int;
                                                var1457 = var1431;
                                                var var1458: Int;
                                                var1458 = (var1431 < var1433 ? 1 : -1);
                                                var var1459: Bool;
                                                var1459 = true;
                                                if (var1444) {
                                                    var var1462: Int;
                                                    var1462 = var1432 + 1;
                                                    for (var1463 in var1430...var1462) {
                                                        var var1464: Bool;
                                                        var1464 = var1434(var1457, var1463);
                                                        if (!var1464) {
                                                            var1459 = false;
                                                            break;
                                                        }
                                                        var var1466: Int;
                                                        var1466 = var1456 - var1452;
                                                        var1456 = var1466;
                                                        if (var1466 < 0) {
                                                            var1457 += var1458;
                                                            var1456 += var1447;
                                                        }
                                                    }
                                                } else {
                                                    var var1472: Int;
                                                    var1472 = var1432 + 1;
                                                    for (var1473 in var1430...var1472) {
                                                        var var1474: Bool;
                                                        var1474 = var1434(var1473, var1457);
                                                        if (!var1474) {
                                                            var1459 = false;
                                                            break;
                                                        }
                                                        var var1476: Int;
                                                        var1476 = var1456 - var1452;
                                                        var1456 = var1476;
                                                        if (var1476 < 0) {
                                                            var1457 += var1458;
                                                            var1456 += var1447;
                                                        }
                                                    }
                                                }
                                                var894 = var1459;
                                            } else {
                                                var894 = false;
                                            }
                                        }
                                    }
                                } else {
                                    var894 = false;
                                }
                                if (var894) {
                                    this.isRunning = false;
                                    var aTarget11: Entity;
                                    aTarget11 = this.aTarget;
                                    var var1483: Int = (aTarget11 == null ? this.dir : ((aTarget11.cx + aTarget11.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                                    if (var1483 != this.dir) {
                                        var var1495: Int;
                                        var1495 = (-this.dir >= 0 ? 1 : -1);
                                        if (this.onDirChange != null && this.dir != var1495) {
                                            this.onDirChange(var1495);
                                        }
                                        this.dir = var1495;
                                    }
                                    return;
                                }
                                this.isRunning = true;
                                var move3: tool.AutoMove;
                                move3 = this.move;
                                var pf6: Platform;
                                pf6 = super.get_pf();
                                var aTarget12: Entity;
                                aTarget12 = this.aTarget;
                                var var1503: Int = (aTarget12 == null ? this.dir : ((aTarget12.cx + aTarget12.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                                var var1513: Int = (-var1503 == -1 ? pf6.left : pf6.left + pf6.wid - 1);
                                var pf7: Platform;
                                pf7 = super.get_pf();
                                move3.goto(var1513, pf7.walkY);
                            } else {
                                this.isRunning = false;
                                super.clearNemesisTarget();
                            }
                        }
                    }
                }
            }
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var var1585: Bool;
            if (this._level != null) {
                var var1527: LevelMap = (this._level == null ? null : this._level.map);
                if (var1527 != null) {
                    var var1530: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int;
                    cx4 = this.cx;
                    var var1535: Int;
                    var1535 = this.cy + 1;
                    var var1565: LevelMap;
                    var var1567: Int;
                    var var1568: Int;
                    if (var1530.hasColl(cx4, var1535)) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var1555: LevelMap = (this._level == null ? null : this._level.map);
                        var9 = var1555.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var9 && this.dy == 0.0) {
                            var1585 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1565 = null;
                                } else {
                                    var1565 = this._level.map;
                                }
                                var1567 = this.cx;
                                var1568 = this.cy;
                                var1585 = var1567 >= 0 && var1567 < var1565.wid && var1568 >= 0 && var1568 < var1565.hei && var1565.collisions[var1567 + var1568 * var1565.wid] & 512 != 0;
                            } else {
                                var1585 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var1565 = null;
                            } else {
                                var1565 = this._level.map;
                            }
                            var1567 = this.cx;
                            var1568 = this.cy;
                            var1585 = var1567 >= 0 && var1567 < var1565.wid && var1568 >= 0 && var1568 < var1565.hei && var1565.collisions[var1567 + var1568 * var1565.wid] & 512 != 0;
                        } else {
                            var1585 = false;
                        }
                    }
                } else {
                    var1585 = false;
                }
            } else {
                var1585 = false;
            }
            var var1653: Bool;
            if (!var1585 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                var1653 = false;
            } else {
                var aTarget13: Entity;
                aTarget13 = this.aTarget;
                if (aTarget13._level != null) {
                    var var1591: LevelMap = (aTarget13._level == null ? null : aTarget13._level.map);
                    if (var1591 != null) {
                        var var1594: LevelMap = (aTarget13._level == null ? null : aTarget13._level.map);
                        var cx5: Int;
                        cx5 = aTarget13.cx;
                        var var1599: Int;
                        var1599 = aTarget13.cy + 1;
                        var var1633: LevelMap;
                        var var1635: Int;
                        var var1636: Int;
                        if (var1594.hasColl(cx5, var1599)) {
                            var yr3: Float;
                            yr3 = aTarget13.yr;
                            var var1619: LevelMap = (aTarget13._level == null ? null : aTarget13._level.map);
                            var11 = var1619.getGroundYr(aTarget13.cx, aTarget13.cy, aTarget13.xr, aTarget13.yr);
                            if (yr3 >= var11 && aTarget13.dy == 0.0) {
                                var1653 = true;
                            } else {
                                if (!aTarget13.ignoreSlopes && Math.abs(aTarget13.dy) < 0.1) {
                                    if (aTarget13._level == null) {
                                        var1633 = null;
                                    } else {
                                        var1633 = aTarget13._level.map;
                                    }
                                    var1635 = aTarget13.cx;
                                    var1636 = aTarget13.cy;
                                    var1653 = var1635 >= 0 && var1635 < var1633.wid && var1636 >= 0 && var1636 < var1633.hei && var1633.collisions[var1635 + var1636 * var1633.wid] & 512 != 0;
                                } else {
                                    var1653 = false;
                                }
                            }
                        } else {
                            if (!aTarget13.ignoreSlopes && Math.abs(aTarget13.dy) < 0.1) {
                                if (aTarget13._level == null) {
                                    var1633 = null;
                                } else {
                                    var1633 = aTarget13._level.map;
                                }
                                var1635 = aTarget13.cx;
                                var1636 = aTarget13.cy;
                                var1653 = var1635 >= 0 && var1635 < var1633.wid && var1636 >= 0 && var1636 < var1633.hei && var1633.collisions[var1635 + var1636 * var1633.wid] & 512 != 0;
                            } else {
                                var1653 = false;
                            }
                        }
                    } else {
                        var1653 = false;
                    }
                } else {
                    var1653 = false;
                }
            }
            if (var1653 && (!this.move.hasTarget() || super.canUpdateMove()) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = () -> this.stuckInGroundJavelin != null;
        atk.dynOnChargeStart = () -> {
        this.setAffectS(5, inf.charge + inf.lockAiAfter);
        this.spr.get_anim().play(inf.chargeAnim, null, null);
        atk.playChargeSfx(null, null);
        this._level.fx.attackAnnounce(this.stuckInGroundJavelin);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var arg0StuckInGroundJavelin: en.bu.JavelinAmmo = this.stuckInGroundJavelin;
        var arg0StuckInGroundJavelin2: en.bu.JavelinAmmo = this.stuckInGroundJavelin;
        this._level.fx.chargeExplosion((arg0StuckInGroundJavelin.cx + arg0StuckInGroundJavelin.xr) * 24.0, (arg0StuckInGroundJavelin2.cy + arg0StuckInGroundJavelin2.yr) * 24.0 - arg0StuckInGroundJavelin2.hei * 0.5, r, 9317337);
        this._level.fx.chargeJavelinSnakeTP(this.stuckInGroundJavelin, r, 9317337);
    };
        atk.dynOnChargeComplete = () -> {
        var var73: Int;
        var stuckInGroundJavelinCx: Int = this.stuckInGroundJavelin.cx;
        var stuckInGroundJavelinCy: Int = this.stuckInGroundJavelin.cy;
        this.stuckInGroundJavelin.destroy();
        this.stuckInGroundJavelin = null;
        var fx2: Fx = this._level.fx;
        var var45: Float = this.cx + this.xr;
        var var58: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var60: Float = stuckInGroundJavelinCx * 24;
        var var67: Float = this.hei * 0.5;
        fx2.entityTeleport(var45 * 24.0, var58, var60, (stuckInGroundJavelinCy + 1) * 24 - var67, 9317337, false, true, true);
        this.setPosCase(stuckInGroundJavelinCx, stuckInGroundJavelinCy, null, null);
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var73 = this.dir;
        } else {
            var var79: Float = this.cx + this.xr;
            var73 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var79 * 24.0 ? -1 : 1);
        }
        var var89: Int = (var73 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var89) {
            this.onDirChange(var89);
        }
        this.dir = var89;
        this.javelinAndTeleportPhase = false;
        this.spr.get_anim().play(inf.execAnim, null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var var91: Float;
        var this_Cd: tool.Cooldown;
        var var99: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var x: Float = (this.cx + this.xr) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0;
        var attackWid: Int = 96;
        var attackHeight: Int = 72;
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugShockWaveHit(x, y, attackWid, attackHeight, 16711680);
        }
        var var51: Float = (this_.cx + this_.xr) * 24.0 - x;
        var atkSucceed: Bool = (attackWid : Float) >= (var51 < 0.0 ? -var51 : var51) && y >= (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5 - 24.0 && attackHeight >= y - ((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5 - 24.0) && !this_.cd.fastCheck.exists(1920991232);
        if (atkSucceed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (atk.isSuccess() && this_.life > 0 && !this_.destroyed) {
                var91 = this.dir * cast(inf.props.bump, Float);
                this_.bump(var91, 0.0, null);
                this_Cd = this_.cd;
                var99 = Math.ffloor(this_.cd.baseFps * 1000.0) / 1000.0;
                get2 = this_Cd.fastCheck.get(1920991232);
                if (get2 == null || !(var99 < get2.frames) || !false) {
                    if (var99 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            this_Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            this_Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var99;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1920991232, var99);
                            this_Cd.fastCheck.set(1920991232, cdInst);
                            this_Cd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("javelinThrow");
        var javelinThrow: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        javelinThrow.addFrontRect(inf1.radius, cast(inf1.props.height, Float), inf1.props.triggerDistance, null, null);
        javelinThrow.canUse = function(): Bool {
        var var2: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (var28.hasColl(arg0Cx, var30)) {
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
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
        return var18 && this.aTarget != null && this.stuckInGroundJavelin == null && this.get_pf() != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() != this.get_pf();
    };
        javelinThrow.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        javelinThrow.playChargeSfx(null, null);
        return;
    };
        javelinThrow.dynOnCharging = (inf) -> {
        var propsDelay: Float = cast(inf1.props.delay, Float);
        if (propsDelay < inf && !this.hasJavelinTarget) {
            this.javelinTargetCX = this.aTarget.cx;
            this.javelinTargetCY = this.aTarget.cy;
            this.hasJavelinTarget = true;
        }
        return;
    };
        javelinThrow.dynOnAnnounce = function() {
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
    };
        javelinThrow.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        javelinThrow.playReleaseSfx(null, null);
        return;
    };
        var var45: (Void -> Bool) = () -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        if (this.currentJavelinBullet != null) {
            this.currentJavelinBullet.destroy();
            this.currentJavelinBullet = null;
        }
        var propsSpeed: Float = cast(inf1.props.speed, Float);
        var javelinTargetCX2: Int = this.javelinTargetCX;
        var javelinTargetCY2: Int = this.javelinTargetCY;
        if (this._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        var javelin: en.bu.Javelin = new en.bu.Javelin(this, a, propsSpeed, javelinTargetCX2, javelinTargetCY2, glowInnerColor2, cast(this._infos.glowOuterColor, Int), inf1.sfxHit);
        javelin.init();
        this.currentJavelinBullet = javelin;
        this.javelinAndTeleportPhase = true;
        var currentJavelinBullet2: en.bu.Javelin = this.currentJavelinBullet;
        var var68: Null<Float> = 2.0;
        if (var68 == null) {
            var68 = 1.0;
        }
        currentJavelinBullet2.removeAllLights(true);
        currentJavelinBullet2.createLight(16758801, 1.2 * cast(var68, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.currentJavelinBullet.maxDist = cast(inf1.props.distance, Float) * 24.0;
        if (this._infos == null) {
            var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get4;
        }
        this.currentJavelinBullet.trailColor1 = cast(this._infos.flesh1, Int);
        if (this._infos == null) {
            var get5: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get5;
        }
        this.currentJavelinBullet.trailColor2 = cast(this._infos.flesh2, Int);
        this.currentJavelinBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
        this.javelinTargetCX = 0;
        this.javelinTargetCY = 0;
        this.hasJavelinTarget = false;
        return false;
    };
        var var46: (Void -> Void);
        var46 = var45;
        javelinThrow.dynOnChargeComplete = var46;
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("claw1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk1.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
        atk1.canUse = () -> !this.lastAttackUsed;
        atk1.dynOnChargeStart = () -> {
        this.lastAttackUsed = true;
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkA/FxSerpentAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), false);
        };
        atk1.dynOnExecute = (inf) -> {
        var var40: Float;
        var var46: Float;
        var var49: Int;
        var pf: Platform;
        var var57: Float;
        var var23: Float = this.dir * cast(inf2.props.bump, Float) * 2.0;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var27: Int = (var23 > 0.0 ? 1 : -1);
            var var37: Float = 0.5 + (this.dx + this.bdx + (var23 < 0.0 ? -var23 : var23)) * 5.0;
            if (this.get_pf() == null) {
                var40 = 0.0;
            } else {
                var46 = this.cx + this.xr;
                if (var27 == -1) {
                    var49 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var49 = pf.left + pf.wid - 1 + 1;
                }
                var57 = var46 - var49;
                var40 = (var57 < 0.0 ? -var57 : var57);
            }
            if (var37 < var40) {
                this.bump(var23, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var14: hl.Ref<Float>;
        var var15: Float;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (atk.isSuccess() && inf.life > 0 && !inf.destroyed) {
            var propsDuration: Float = cast(inf2.props.duration, Float);
            var propsDps: Null<Int> = inf2.props.dps;
            if (propsDps == null) {
                var14 = null;
            } else {
                var15 = cast(propsDps, Int);
                var14 = new hl.Ref(var15);
            }
            inf.setAffectS(90, propsDuration, propsDps, null);
            var var36: Float = this.dir * cast(inf2.props.bump, Float);
            inf.bump(var36, 0.0, null);
        }
        var oldSkill: OldSkill = this.getOldSkill("claw2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "claw2";
        }
        var var22: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var22, false, null);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("claw2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk2.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.distance, null, null);
        atk2.dynOnChargeStart = () -> {
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        var play2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var var40: Float;
        var var46: Float;
        var var49: Int;
        var pf: Platform;
        var var57: Float;
        var var23: Float = this.dir * cast(inf3.props.bump, Float) * 2.0;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var27: Int = (var23 > 0.0 ? 1 : -1);
            var var37: Float = 0.5 + (this.dx + this.bdx + (var23 < 0.0 ? -var23 : var23)) * 5.0;
            if (this.get_pf() == null) {
                var40 = 0.0;
            } else {
                var46 = this.cx + this.xr;
                if (var27 == -1) {
                    var49 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var49 = pf.left + pf.wid - 1 + 1;
                }
                var57 = var46 - var49;
                var40 = (var57 < 0.0 ? -var57 : var57);
            }
            if (var37 < var40) {
                this.bump(var23, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkB/FxSerpentAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), false);
        };
        atk2.dynOnTouchEntity = (inf) -> {
        var var14: hl.Ref<Float>;
        var var15: Float;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        if (atk.isSuccess() && inf.life > 0 && !inf.destroyed) {
            var propsDuration: Float = cast(inf3.props.duration, Float);
            var propsDps: Null<Int> = inf3.props.dps;
            if (propsDps == null) {
                var14 = null;
            } else {
                var15 = cast(propsDps, Int);
                var14 = new hl.Ref(var15);
            }
            inf.setAffectS(90, propsDuration, propsDps, null);
            var var36: Float = this.dir * cast(inf3.props.bump, Float);
            inf.bump(var36, 0.0, null);
            var oldSkill: OldSkill = this.getOldSkill("tail");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "tail";
            }
            var var22: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var22, true, null);
            this.tailHasBeenQueued = true;
        }
        return;
    };
        atk2.canUse = () -> !this.cd.fastCheck.exists(65011712);
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("tail");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk3.addFrontRect(inf4.radius, cast(inf4.props.height, Float), cast 0, inf4.props.distance, null);
        atk3.canUse = () -> this.lastAttackUsed;
        atk3.dynOnChargeStart = () -> {
        if (this.tailHasBeenQueued) {
            this.tailHasBeenQueued = false;
        } else {
            this.lastAttackUsed = false;
        }
        var play2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        return;
    };
        atk3.dynOnExecute = function(_arg): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkC/FxSerpentAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), false);
        };
        atk3.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf4.props.bump, Float), -0.1, null);
            inf.setAffectS(8, cast(inf4.props.duration, Float));
        }
        return;
    };
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.clearNemesisTarget();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isRunning && this.baseMoveSpeedMul != this.runningMoveSpeedMul) {
            this.baseMoveSpeedMul = this.runningMoveSpeedMul;
            this.spr.get_anim().stopWithStateAnims();
        } else {
            if (!this.isRunning && this.baseMoveSpeedMul != this.baseMoveSpeedMulCache) {
                this.baseMoveSpeedMul = this.baseMoveSpeedMulCache;
            }
        }
        if (this.javelinAndTeleportPhase && (this.currentJavelinBullet == null || this.currentJavelinBullet.destroyed) && this.stuckInGroundJavelin == null) {
            this.javelinAndTeleportPhase = false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.JavelinSnake.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.JavelinSnake.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.angMax = 3.14;
        this.javelinThrowDistMax = 705600.0;
        this.javelinThrowDistMin = 14400.0;
        this.lastAttackUsed = true;
        this.tailHasBeenQueued = false;
        this.javelinAndTeleportPhase = false;
        this.hasJavelinTarget = false;
        this.javelinTargetCX = 0;
        this.javelinTargetCY = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
