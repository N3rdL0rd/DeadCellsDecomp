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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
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
                var123 = var77 == var92 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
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
            var distanceMax: Float = cast 15;
            var26 = var18 <= distanceMax * ((this.affects[33].length > 0 ? 1 : 2) : Int);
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
        var var35: Bool;
        if (var180) {
            var var181: Bool = false;
            var var31: Null<Int> = null;
            var var7: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var184: LevelMap = (this._level == null ? null : this._level.map);
                var eCx3: Int;
                eCx3 = e.cx;
                var eCy3: Int;
                eCy3 = e.cy;
                var35 = var184.hasColl(eCx3, eCy3);
            } else {
                var35 = false;
            }
        if (var35) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
            var var265: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var var11: LevelMap;
            var var44: Bool;
            if (!(var225 >= 0 && var225 < var265.wid && var238 >= 0 && var238 < var265.hei) || var265.hasColl(var225, var238) && var265.collisions[var225 + var238 * var265.wid] & 4 == 0) {
                if (var181) {
                    var11 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var rtIndex = var238 - 1;
                    var44 = var225 >= 0 && var225 < var11.wid && var238 >= 0 && var238 < var11.hei && (var11.collisions[var225 + var238 * var11.wid] & 8 != 0 && (!(var11.hasColl(var225, var238 + 1)) || var225 >= 0 && var225 < var11.wid && rtIndex >= 0 && rtIndex < var11.hei && var11.collisions[var225 + (rtIndex) * var11.wid] & 512 != 0));
                } else {
                    var44 = false;
                }
            } else {
                var44 = true;
            }
            var var46: Bool;
            if (!var44) {
                var var351: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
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
                var var370: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var var42: LevelMap;
                var var48: Bool;
                if (!(var247 >= 0 && var247 < var370.wid && var260 >= 0 && var260 < var370.hei) || var370.hasColl(var247, var260) && var370.collisions[var247 + var260 * var370.wid] & 4 == 0) {
                    if (var181) {
                        var42 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtIndex = var260 - 1;
                        var48 = var247 >= 0 && var247 < var42.wid && var260 >= 0 && var260 < var42.hei && (var42.collisions[var247 + var260 * var42.wid] & 8 != 0 && (!(var42.hasColl(var247, var260 + 1)) || var247 >= 0 && var247 < var42.wid && rtIndex >= 0 && rtIndex < var42.hei && var42.collisions[var247 + (rtIndex) * var42.wid] & 512 != 0));
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = true;
                }
                var var49: Bool;
                if (!var48) {
                    var var461: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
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
            if (var489) {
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
                for (var501 in var261...var263 + 1) {
                    var var503: LevelMap = (var7._level == null ? null : var7._level.map);
                    var var536: LevelMap;
                    var var62: Bool;
                    if (!(var53 >= 0 && var53 < var503.wid && var501 >= 0 && var501 < var503.hei) || (var53 >= 0 && var53 < var503.wid && var501 >= 0 && var501 < var503.hei ? var503.collisions[var53 + var501 * var503.wid] & 1 != 0 : true) && var503.collisions[var53 + var501 * var503.wid] & 4 == 0) {
                        if (var181) {
                            var536 = (var7._level == null ? null : var7._level.map);
                            var rtIndex = var501 - 1;
                            var62 = var53 >= 0 && var53 < var536.wid && var501 >= 0 && var501 < var536.hei && (var536.collisions[var53 + var501 * var536.wid] & 8 != 0 && (!(var536.hasColl(var53, var501 + 1)) || var53 >= 0 && var53 < var536.wid && rtIndex >= 0 && rtIndex < var536.hei && var536.collisions[var53 + (rtIndex) * var536.wid] & 512 != 0));
                        } else {
                            var62 = false;
                        }
                    } else {
                        var62 = true;
                    }
                    var var64: Bool;
                    if (!var62) {
                        var var590: LevelMap = (var7._level == null ? null : var7._level.map);
                        var var592: Int;
                        var592 = cast(var31, Int);
                        var wid4: Int;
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
                for (var617 in var261...var263 + 1) {
                    var var619: LevelMap = (var7._level == null ? null : var7._level.map);
                    var var655: LevelMap;
                    var var710: Bool;
                    if (!(var617 >= 0 && var617 < var619.wid && var53 >= 0 && var53 < var619.hei) || (var617 >= 0 && var617 < var619.wid && var53 >= 0 && var53 < var619.hei ? var619.collisions[var617 + var53 * var619.wid] & 1 != 0 : true) && var619.collisions[var617 + var53 * var619.wid] & 4 == 0) {
                        if (var181) {
                            var655 = (var7._level == null ? null : var7._level.map);
                            var rtIndex = var53 - 1;
                            var710 = var617 >= 0 && var617 < var655.wid && var53 >= 0 && var53 < var655.hei && (var655.collisions[var617 + var53 * var655.wid] & 8 != 0 && (!(var655.hasColl(var617, var53 + 1)) || var617 >= 0 && var617 < var655.wid && rtIndex >= 0 && rtIndex < var655.hei && var655.collisions[var617 + (rtIndex) * var655.wid] & 512 != 0));
                        } else {
                            var710 = false;
                        }
                    } else {
                        var710 = true;
                    }
                    var var720: Bool;
                    if (!var710) {
                        var var712: LevelMap = (var7._level == null ? null : var7._level.map);
                        var var714: Int;
                        var714 = cast(var31, Int);
                        var wid7: Int;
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
        if (!(var65(var225, var238) && var65(var247, var260))) {
            return false;
        } else {
            var var744: Int = var260 - var238;
            var745 = var247 - var225;
            var747 = (var744 < 0 ? -var744 : var744);
        }
        var var749: Int = (var745 < 0 ? -var745 : var745);
        var var750: Bool = var747 > var749;
        if (var750) {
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
            for (var769 in var737...var739 + 1) {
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
            for (var779 in var737...var739 + 1) {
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
        return false;
}

    public override function behaviourAi(): Void {
        if (this.javelinAndTeleportPhase) {
            return;
        }
        if (this.nemesisTarget != null && super.get_pf() != null) {
            super.setAttackTarget(this.nemesisTarget);
            if (this.aTarget.get_pf() == super.get_pf()) {
                var var17: Bool;
                if (!this.isRunning) {
                    var aTarget3: Entity = this.aTarget;
                    var var8: Float;
                    if (aTarget3 == null) {
                        var8 = 99999.0;
                    } else {
                        var var9: Float;
                        if (aTarget3 == null) {
                            var9 = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var var11 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var var96: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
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
                    var aTarget4: Entity = this.aTarget;
                    var dir2: Int = this.dir;
                    var var19: Int = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    var18 = dir2 == var19;
                } else {
                    var18 = false;
                }
                if (var18) {
                    this.isRunning = true;
                } else {
                    var var20: Bool;
                    if (this.isRunning) {
                        var aTarget5: Entity = this.aTarget;
                        var var114: Float;
                        if (aTarget5 == null) {
                            var114 = 99999.0;
                        } else {
                            var var9: Float;
                            if (aTarget5 == null) {
                                var9 = 99999.0;
                            } else {
                                var ctlHalf = 0.020833333333333332;
                                var var11 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                                var var137: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget5.cy + aTarget5.yr - ctlHalf * aTarget5.hei);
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
                    var walkY2: Int = this.aTarget.get_pf().walkY;
                    if (walkY2 >= super.get_pf().walkY) {
                        var left2: Int = super.get_pf().left;
                        var var165: Bool;
                        if (left2 < this.aTarget.cx) {
                            var aTargetCx: Int = this.aTarget.cx;
                            var pf: Platform = super.get_pf();
                            var165 = aTargetCx < pf.left + pf.wid - 1;
                        } else {
                            var165 = false;
                        }
                        if (var165) {
                            this.isRunning = false;
                            super.clearNemesisTarget();
                            return;
                        }
                        var aTarget6: Entity = this.aTarget;
                        var var168: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var var177: Float;
                        if (super.get_pf() == null) {
                            var177 = 0.0;
                        } else {
                            var var9 = this.cx + this.xr;
                            var var182: Int;
                            if (var168 == -1) {
                                var182 = super.get_pf().left;
                            } else {
                                var pf2: Platform = super.get_pf();
                                var182 = pf2.left + pf2.wid - 1 + 1;
                            }
                            var var190: Float = var9 - var182;
                            var177 = var190 < 0.0 ? -var190 : var190;
                        }
                        if (var177 >= 2.0) {
                            this.isRunning = true;
                            var move2: tool.AutoMove = this.move;
                            var pf3: Platform = super.get_pf();
                            var aTarget2: Entity = this.aTarget;
                            move2.goto(((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) == -1 ? pf3.left : pf3.left + pf3.wid - 1), super.get_pf().walkY);
                        } else {
                            this.isRunning = false;
                            var var247: Bool;
                            if (this.aTarget != null) {
                                var aTarget7: Entity = this.aTarget;
                                var var234: Bool;
                                var tr0_rtFlag0:Bool = false;
                                var tr0_rtLimit0:Null<Int> = null;
                                var tr0_rtOwner0:Entity = this;
                                var tr0_var13: Bool;
                                if (Std.is(aTarget7, en.inter.Door) || Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                                    var tr0_var9: level.LevelMap;
                                    if (this._level == null) {
                                        tr0_var9 = null;
                                    } else {
                                        tr0_var9 = this._level.map;
                                    }
                                    var tr0_eCx: Int = aTarget7.cx;
                                    var tr0_eCy: Int = aTarget7.cy;
                                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                                } else {
                                    tr0_var13 = false;
                                }
                                if (tr0_var13) {
                                    var247 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, (null : Null<Int>));
                                } else {
                                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                    var tr0_var115: Int = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                                    var tr0_var126: Int = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                                    if (tr0_rtLimit0 != null) {
                                        var tr0_var127: Int = tr0_var95;
                                        var tr0_var29: Int = tr0_var106;
                                        var tr0_var30: Int = tr0_var115;
                                        var tr0_var31: Int = tr0_var126;
                                        var tr0_var129: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            tr0_var129 = null;
                                        } else {
                                            tr0_var129 = (this : Entity)._level.map;
                                        }
                                        var tr0_var37: Bool;
                                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var16: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    tr0_var16 = null;
                                                } else {
                                                    tr0_var16 = (this : Entity)._level.map;
                                                }
                                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                            var tr0_rtIndex = tr0_var106 - 1;
                                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var37 = true;
                                                        }
                                                    } else {
                                                        tr0_var37 = false;
                                                    }
                                                } else {
                                                    tr0_var37 = false;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = true;
                                        }
                                        var tr0_var40: Bool;
                                        if (!tr0_var37) {
                                            var tr0_var215: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                tr0_var215 = null;
                                            } else {
                                                tr0_var215 = (this : Entity)._level.map;
                                            }
                                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                                tr0_var40 = false;
                                            } else {
                                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                            }
                                        } else {
                                            tr0_var40 = true;
                                        }
                                        var tr0_var341: Bool;
                                        if (tr0_var40) {
                                            var tr0_var231: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                tr0_var231 = null;
                                            } else {
                                                tr0_var231 = (this : Entity)._level.map;
                                            }
                                            var tr0_var44: Bool;
                                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var tr0_var35: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        tr0_var35 = null;
                                                    } else {
                                                        tr0_var35 = (this : Entity)._level.map;
                                                    }
                                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                                var tr0_rtIndex = tr0_var126 - 1;
                                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var44 = true;
                                                            }
                                                        } else {
                                                            tr0_var44 = false;
                                                        }
                                                    } else {
                                                        tr0_var44 = false;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = true;
                                            }
                                            var tr0_var45: Bool;
                                            if (!tr0_var44) {
                                                var tr0_var322: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    tr0_var322 = null;
                                                } else {
                                                    tr0_var322 = (this : Entity)._level.map;
                                                }
                                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                                    tr0_var45 = false;
                                                } else {
                                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                                }
                                            } else {
                                                tr0_var45 = true;
                                            }
                                            tr0_var341 = !tr0_var45;
                                        } else {
                                            tr0_var341 = true;
                                        }
                                        if (tr0_var341) {
                                            var247 = false;
                                        } else {
                                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                            if (tr0_var350) {
                                                tr0_var127 = tr0_var106;
                                                tr0_var29 = tr0_var95;
                                                tr0_var30 = tr0_var126;
                                                tr0_var31 = tr0_var115;
                                            }
                                            if (tr0_var30 < tr0_var127) {
                                                var tr0_var351: Int = tr0_var127;
                                                tr0_var127 = tr0_var30;
                                                tr0_var30 = tr0_var351;
                                                var tr0_var352: Int = tr0_var29;
                                                tr0_var29 = tr0_var31;
                                                tr0_var31 = tr0_var352;
                                            }
                                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                                            var tr0_var354: Int;
                                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                            var tr0_var356: Int = Math.floor(tr0_var356T);
                                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                            var tr0_var49: Int = tr0_var29;
                                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                            var tr0_var361: Bool = true;
                                            if (tr0_var350) {
                                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                                    var tr0_var364: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var364 = null;
                                                    } else {
                                                        tr0_var364 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var58: Bool;
                                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            var tr0_var397: level.LevelMap;
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var397 = null;
                                                            } else {
                                                                tr0_var397 = tr0_rtOwner0._level.map;
                                                            }
                                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                                    } else {
                                                                        tr0_var58 = true;
                                                                    }
                                                                } else {
                                                                    tr0_var58 = false;
                                                                }
                                                            } else {
                                                                tr0_var58 = false;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                    var tr0_var60: Bool;
                                                    if (!tr0_var58) {
                                                        var tr0_var451: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var451 = null;
                                                        } else {
                                                            tr0_var451 = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                            tr0_var60 = false;
                                                        } else {
                                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                        }
                                                    } else {
                                                        tr0_var60 = true;
                                                    }
                                                    if (!tr0_var60) {
                                                        tr0_var361 = false;
                                                        break;
                                                    }
                                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                                    tr0_var360 = tr0_var471;
                                                    if (tr0_var471 < 0) {
                                                        tr0_var49 += tr0_var50;
                                                        tr0_var360 += tr0_var353;
                                                    }
                                                }
                                            } else {
                                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                                    var tr0_var480: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var480 = null;
                                                    } else {
                                                        tr0_var480 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var571: Bool;
                                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            var tr0_var516: level.LevelMap;
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var516 = null;
                                                            } else {
                                                                tr0_var516 = tr0_rtOwner0._level.map;
                                                            }
                                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                                    } else {
                                                                        tr0_var571 = true;
                                                                    }
                                                                } else {
                                                                    tr0_var571 = false;
                                                                }
                                                            } else {
                                                                tr0_var571 = false;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                    var tr0_var581: Bool;
                                                    if (!tr0_var571) {
                                                        var tr0_var573: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var573 = null;
                                                        } else {
                                                            tr0_var573 = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                            tr0_var581 = false;
                                                        } else {
                                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                        }
                                                    } else {
                                                        tr0_var581 = true;
                                                    }
                                                    if (!tr0_var581) {
                                                        tr0_var361 = false;
                                                        break;
                                                    }
                                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                                    tr0_var360 = tr0_var594;
                                                    if (tr0_var594 < 0) {
                                                        tr0_var49 += tr0_var50;
                                                        tr0_var360 += tr0_var353;
                                                    }
                                                }
                                            }
                                            var247 = tr0_var361;
                                        }
                                    } else {
                                        var tr0_var598: Int = tr0_var95;
                                        var tr0_var599: Int = tr0_var106;
                                        var tr0_var600: Int = tr0_var115;
                                        var tr0_var601: Int = tr0_var126;
                                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                            var247 = false;
                                        } else {
                                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                            if (tr0_var611) {
                                                tr0_var598 = tr0_var106;
                                                tr0_var599 = tr0_var95;
                                                tr0_var600 = tr0_var126;
                                                tr0_var601 = tr0_var115;
                                            }
                                            if (tr0_var600 < tr0_var598) {
                                                var tr0_var612: Int = tr0_var598;
                                                tr0_var598 = tr0_var600;
                                                tr0_var600 = tr0_var612;
                                                var tr0_var613: Int = tr0_var599;
                                                tr0_var599 = tr0_var601;
                                                tr0_var601 = tr0_var613;
                                            }
                                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                                            var tr0_var615: Int;
                                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                            var tr0_var619: Int = Math.floor(tr0_var619T);
                                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                            var tr0_var624: Int = tr0_var599;
                                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                            var tr0_var626: Bool = true;
                                            if (tr0_var611) {
                                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                        tr0_var626 = false;
                                                        break;
                                                    }
                                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                                    tr0_var623 = tr0_var633;
                                                    if (tr0_var633 < 0) {
                                                        tr0_var624 += tr0_var625;
                                                        tr0_var623 += tr0_var614;
                                                    }
                                                }
                                            } else {
                                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                        tr0_var626 = false;
                                                        break;
                                                    }
                                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                                    tr0_var623 = tr0_var643;
                                                    if (tr0_var643 < 0) {
                                                        tr0_var624 += tr0_var625;
                                                        tr0_var623 += tr0_var614;
                                                    }
                                                }
                                            }
                                            var247 = tr0_var626;
                                        }
                                    }
                                }
                            } else {
                                var247 = false;
                            }
                            if (var247) {
                                var aTarget8: Entity = this.aTarget;
                                var var801: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                                if (var801 != this.dir) {
                                    var var813: Int = (-this.dir >= 0 ? 1 : -1);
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
                        var walkY3: Int = this.aTarget.get_pf().walkY;
                        if (walkY3 < super.get_pf().walkY) {
                            var aTarget9: Entity = this.aTarget;
                            var var822: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                            var var831: Float;
                            if (super.get_pf() == null) {
                                var831 = 0.0;
                            } else {
                                var var9 = this.cx + this.xr;
                                var var837: Int;
                                if (-var822 == -1) {
                                    var837 = super.get_pf().left;
                                } else {
                                    var pf5: Platform = super.get_pf();
                                    var837 = pf5.left + pf5.wid - 1 + 1;
                                }
                                var var845: Float = var9 - var837;
                                var831 = var845 < 0.0 ? -var845 : var845;
                            }
                            if (var831 >= 2.0) {
                                var var894: Bool;
                                if (this.aTarget != null) {
                                    var aTarget10: Entity = this.aTarget;
                                    var var878: Bool;
                                    var tr1_rtFlag0:Bool = false;
                                    var tr1_rtLimit0:Null<Int> = null;
                                    var tr1_rtOwner0:Entity = this;
                                    var tr1_var13: Bool;
                                    if (Std.is(aTarget10, en.inter.Door) || Std.is(aTarget10, en.active.EtheralDoorSocle)) {
                                        var tr1_var9: level.LevelMap;
                                        if (this._level == null) {
                                            tr1_var9 = null;
                                        } else {
                                            tr1_var9 = this._level.map;
                                        }
                                        var tr1_eCx: Int = aTarget10.cx;
                                        var tr1_eCy: Int = aTarget10.cy;
                                        tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                                    } else {
                                        tr1_var13 = false;
                                    }
                                    if (tr1_var13) {
                                        var894 = super.sightCheckCase(aTarget10.cx - 1, aTarget10.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget10.cx + 1, aTarget10.cy, (null : Null<Int>));
                                    } else {
                                        var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                        var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                        var tr1_var115: Int = Std.int((aTarget10.cx + aTarget10.xr) * 24.0 / 24.0);
                                        var tr1_var126: Int = Std.int(((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5) / 24.0);
                                        if (tr1_rtLimit0 != null) {
                                            var tr1_var127: Int = tr1_var95;
                                            var tr1_var29: Int = tr1_var106;
                                            var tr1_var30: Int = tr1_var115;
                                            var tr1_var31: Int = tr1_var126;
                                            var tr1_var129: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                tr1_var129 = null;
                                            } else {
                                                tr1_var129 = (this : Entity)._level.map;
                                            }
                                            var tr1_var37: Bool;
                                            if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                                if (tr1_rtFlag0) {
                                                    var tr1_var16: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        tr1_var16 = null;
                                                    } else {
                                                        tr1_var16 = (this : Entity)._level.map;
                                                    }
                                                    if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                                        if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                                            if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                                var tr1_rtIndex = tr1_var106 - 1;
                                                                tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                                            } else {
                                                                tr1_var37 = true;
                                                            }
                                                        } else {
                                                            tr1_var37 = false;
                                                        }
                                                    } else {
                                                        tr1_var37 = false;
                                                    }
                                                } else {
                                                    tr1_var37 = false;
                                                }
                                            } else {
                                                tr1_var37 = true;
                                            }
                                            var tr1_var40: Bool;
                                            if (!tr1_var37) {
                                                var tr1_var215: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    tr1_var215 = null;
                                                } else {
                                                    tr1_var215 = (this : Entity)._level.map;
                                                }
                                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                                var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                                if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                                    tr1_var40 = false;
                                                } else {
                                                    var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                                    if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                                }
                                            } else {
                                                tr1_var40 = true;
                                            }
                                            var tr1_var341: Bool;
                                            if (tr1_var40) {
                                                var tr1_var231: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    tr1_var231 = null;
                                                } else {
                                                    tr1_var231 = (this : Entity)._level.map;
                                                }
                                                var tr1_var44: Bool;
                                                if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                                    if (tr1_rtFlag0) {
                                                        var tr1_var35: level.LevelMap;
                                                        if ((this : Entity)._level == null) {
                                                            tr1_var35 = null;
                                                        } else {
                                                            tr1_var35 = (this : Entity)._level.map;
                                                        }
                                                        if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                                            if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                                if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                                    var tr1_rtIndex = tr1_var126 - 1;
                                                                    tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                                } else {
                                                                    tr1_var44 = true;
                                                                }
                                                            } else {
                                                                tr1_var44 = false;
                                                            }
                                                        } else {
                                                            tr1_var44 = false;
                                                        }
                                                    } else {
                                                        tr1_var44 = false;
                                                    }
                                                } else {
                                                    tr1_var44 = true;
                                                }
                                                var tr1_var45: Bool;
                                                if (!tr1_var44) {
                                                    var tr1_var322: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        tr1_var322 = null;
                                                    } else {
                                                        tr1_var322 = (this : Entity)._level.map;
                                                    }
                                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                                    var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                                    if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                                        tr1_var45 = false;
                                                    } else {
                                                        var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                                        if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                                    }
                                                } else {
                                                    tr1_var45 = true;
                                                }
                                                tr1_var341 = !tr1_var45;
                                            } else {
                                                tr1_var341 = true;
                                            }
                                            if (tr1_var341) {
                                                var894 = false;
                                            } else {
                                                var tr1_var344: Int = tr1_var126 - tr1_var106;
                                                var tr1_var345: Int = tr1_var115 - tr1_var95;
                                                var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                                var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                                var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                                if (tr1_var350) {
                                                    tr1_var127 = tr1_var106;
                                                    tr1_var29 = tr1_var95;
                                                    tr1_var30 = tr1_var126;
                                                    tr1_var31 = tr1_var115;
                                                }
                                                if (tr1_var30 < tr1_var127) {
                                                    var tr1_var351: Int = tr1_var127;
                                                    tr1_var127 = tr1_var30;
                                                    tr1_var30 = tr1_var351;
                                                    var tr1_var352: Int = tr1_var29;
                                                    tr1_var29 = tr1_var31;
                                                    tr1_var31 = tr1_var352;
                                                }
                                                var tr1_var353: Int = tr1_var30 - tr1_var127;
                                                var tr1_var354: Int;
                                                var tr1_var354: Int = tr1_var31 - tr1_var29;
                                                var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                                var tr1_var356: Int = Math.floor(tr1_var356T);
                                                var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                                var tr1_var49: Int = tr1_var29;
                                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                                var tr1_var361: Bool = true;
                                                if (tr1_var350) {
                                                    for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                                        var tr1_var364: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var364 = null;
                                                        } else {
                                                            tr1_var364 = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var58: Bool;
                                                        if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                                            if (tr1_rtFlag0) {
                                                                var tr1_var397: level.LevelMap;
                                                                if (tr1_rtOwner0._level == null) {
                                                                    tr1_var397 = null;
                                                                } else {
                                                                    tr1_var397 = tr1_rtOwner0._level.map;
                                                                }
                                                                if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                                    if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                                        if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                                            var tr1_rtIndex = tr1_var362 - 1;
                                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                                        } else {
                                                                            tr1_var58 = true;
                                                                        }
                                                                    } else {
                                                                        tr1_var58 = false;
                                                                    }
                                                                } else {
                                                                    tr1_var58 = false;
                                                                }
                                                            } else {
                                                                tr1_var58 = false;
                                                            }
                                                        } else {
                                                            tr1_var58 = true;
                                                        }
                                                        var tr1_var60: Bool;
                                                        if (!tr1_var58) {
                                                            var tr1_var451: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                tr1_var451 = null;
                                                            } else {
                                                                tr1_var451 = tr1_rtOwner0._level.map;
                                                            }
                                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                                            var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                                            if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                                tr1_var60 = false;
                                                            } else {
                                                                var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                                                if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                                            }
                                                        } else {
                                                            tr1_var60 = true;
                                                        }
                                                        if (!tr1_var60) {
                                                            tr1_var361 = false;
                                                            break;
                                                        }
                                                        var tr1_var471: Int = tr1_var360 - tr1_var356;
                                                        tr1_var360 = tr1_var471;
                                                        if (tr1_var471 < 0) {
                                                            tr1_var49 += tr1_var50;
                                                            tr1_var360 += tr1_var353;
                                                        }
                                                    }
                                                } else {
                                                    for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                                        var tr1_var480: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var480 = null;
                                                        } else {
                                                            tr1_var480 = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var571: Bool;
                                                        if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                                            if (tr1_rtFlag0) {
                                                                var tr1_var516: level.LevelMap;
                                                                if (tr1_rtOwner0._level == null) {
                                                                    tr1_var516 = null;
                                                                } else {
                                                                    tr1_var516 = tr1_rtOwner0._level.map;
                                                                }
                                                                if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                                    if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                                        if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                                            tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                                        } else {
                                                                            tr1_var571 = true;
                                                                        }
                                                                    } else {
                                                                        tr1_var571 = false;
                                                                    }
                                                                } else {
                                                                    tr1_var571 = false;
                                                                }
                                                            } else {
                                                                tr1_var571 = false;
                                                            }
                                                        } else {
                                                            tr1_var571 = true;
                                                        }
                                                        var tr1_var581: Bool;
                                                        if (!tr1_var571) {
                                                            var tr1_var573: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                tr1_var573 = null;
                                                            } else {
                                                                tr1_var573 = tr1_rtOwner0._level.map;
                                                            }
                                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                                            var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                                            if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                                tr1_var581 = false;
                                                            } else {
                                                                var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                                                if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                                            }
                                                        } else {
                                                            tr1_var581 = true;
                                                        }
                                                        if (!tr1_var581) {
                                                            tr1_var361 = false;
                                                            break;
                                                        }
                                                        var tr1_var594: Int = tr1_var360 - tr1_var356;
                                                        tr1_var360 = tr1_var594;
                                                        if (tr1_var594 < 0) {
                                                            tr1_var49 += tr1_var50;
                                                            tr1_var360 += tr1_var353;
                                                        }
                                                    }
                                                }
                                                var894 = tr1_var361;
                                            }
                                        } else {
                                            var tr1_var598: Int = tr1_var95;
                                            var tr1_var599: Int = tr1_var106;
                                            var tr1_var600: Int = tr1_var115;
                                            var tr1_var601: Int = tr1_var126;
                                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                                var894 = false;
                                            } else {
                                                var tr1_var605: Int = tr1_var126 - tr1_var106;
                                                var tr1_var606: Int = tr1_var115 - tr1_var95;
                                                var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                                var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                                var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                                if (tr1_var611) {
                                                    tr1_var598 = tr1_var106;
                                                    tr1_var599 = tr1_var95;
                                                    tr1_var600 = tr1_var126;
                                                    tr1_var601 = tr1_var115;
                                                }
                                                if (tr1_var600 < tr1_var598) {
                                                    var tr1_var612: Int = tr1_var598;
                                                    tr1_var598 = tr1_var600;
                                                    tr1_var600 = tr1_var612;
                                                    var tr1_var613: Int = tr1_var599;
                                                    tr1_var599 = tr1_var601;
                                                    tr1_var601 = tr1_var613;
                                                }
                                                var tr1_var614: Int = tr1_var600 - tr1_var598;
                                                var tr1_var615: Int;
                                                var tr1_var615: Int = tr1_var601 - tr1_var599;
                                                var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                                var tr1_var619: Int = Math.floor(tr1_var619T);
                                                var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                                var tr1_var624: Int = tr1_var599;
                                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                                var tr1_var626: Bool = true;
                                                if (tr1_var611) {
                                                    for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                                        if (!tr1_var61(tr1_var624, tr1_var630)) {
                                                            tr1_var626 = false;
                                                            break;
                                                        }
                                                        var tr1_var633: Int = tr1_var623 - tr1_var619;
                                                        tr1_var623 = tr1_var633;
                                                        if (tr1_var633 < 0) {
                                                            tr1_var624 += tr1_var625;
                                                            tr1_var623 += tr1_var614;
                                                        }
                                                    }
                                                } else {
                                                    for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                                        if (!tr1_var61(tr1_var640, tr1_var624)) {
                                                            tr1_var626 = false;
                                                            break;
                                                        }
                                                        var tr1_var643: Int = tr1_var623 - tr1_var619;
                                                        tr1_var623 = tr1_var643;
                                                        if (tr1_var643 < 0) {
                                                            tr1_var624 += tr1_var625;
                                                            tr1_var623 += tr1_var614;
                                                        }
                                                    }
                                                }
                                                var894 = tr1_var626;
                                            }
                                        }
                                    }
                                } else {
                                    var894 = false;
                                }
                                if (var894) {
                                    this.isRunning = false;
                                    var aTarget11: Entity = this.aTarget;
                                    var var1483: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                                    if (var1483 != this.dir) {
                                        var var1495: Int = (-this.dir >= 0 ? 1 : -1);
                                        if (this.onDirChange != null && this.dir != var1495) {
                                            this.onDirChange(var1495);
                                        }
                                        this.dir = var1495;
                                    }
                                    return;
                                }
                                this.isRunning = true;
                                var move3: tool.AutoMove = this.move;
                                var pf6: Platform = super.get_pf();
                                var aTarget12: Entity = this.aTarget;
                                move3.goto((-(aTarget12 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget12.cx + aTarget12.xr) * 24.0 ? -1 : 1)) == -1 ? pf6.left : pf6.left + pf6.wid - 1), super.get_pf().walkY);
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
            var var1585: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var var1653: Bool;
            if (var1585 || this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) {
                var aTarget13: Entity = this.aTarget;
                var1653 = aTarget13._level != null && (aTarget13._level == null ? null : aTarget13._level.map) != null && ((aTarget13._level == null ? null : aTarget13._level.map).hasColl(aTarget13.cx, aTarget13.cy + 1) && aTarget13.yr >= (aTarget13._level == null ? null : aTarget13._level.map).getGroundYr(aTarget13.cx, aTarget13.cy, aTarget13.xr, aTarget13.yr) && aTarget13.dy == 0.0 || !aTarget13.ignoreSlopes && Math.abs(aTarget13.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget13._level == null ? null : aTarget13._level.map); var slopeX: Int = aTarget13.cx; var slopeY: Int = aTarget13.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var1653 = false;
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
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, stuckInGroundJavelinCx * 24, (stuckInGroundJavelinCy + 1) * 24 - this.hei * 0.5, 9317337, false, true, true);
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
                var var91: Float = this.dir * inf.props.bump;
                this_.bump(var91, 0.0, null);
                var this_Cd: tool.Cooldown = this_.cd;
                var var99: Float = Math.ffloor(this_.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = this_Cd.fastCheck.get(1920991232);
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
                            var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1920991232, var99);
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
        var var8: LevelMap;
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
                var arg0Cx: Int = this.cx;
                var var30: Int = this.cy + 1;
                var18 = var28.hasColl(arg0Cx, var30) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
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
        var var46: (Void -> Void) = var45;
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
        var var49: Int;
        var var23: Float = this.dir * cast(inf2.props.bump, Float) * 2.0;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var27: Int = (var23 > 0.0 ? 1 : -1);
            var var37: Float = 0.5 + (this.dx + this.bdx + (var23 < 0.0 ? -var23 : var23)) * 5.0;
            if (this.get_pf() == null) {
                var40 = 0.0;
            } else {
                var var46: Float = this.cx + this.xr;
                if (var27 == -1) {
                    var49 = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    var49 = pf.left + pf.wid - 1 + 1;
                }
                var var57: Float = var46 - var49;
                var40 = (var57 < 0.0 ? -var57 : var57);
            }
            if (var37 < var40) {
                this.bump(var23, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (atk.isSuccess() && inf.life > 0 && !inf.destroyed) {
            inf.setAffectS(90, cast(inf2.props.duration, Float), inf2.props.dps, null);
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
        var var49: Int;
        var var23: Float = this.dir * cast(inf3.props.bump, Float) * 2.0;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var27: Int = (var23 > 0.0 ? 1 : -1);
            var var37: Float = 0.5 + (this.dx + this.bdx + (var23 < 0.0 ? -var23 : var23)) * 5.0;
            if (this.get_pf() == null) {
                var40 = 0.0;
            } else {
                var var46: Float = this.cx + this.xr;
                if (var27 == -1) {
                    var49 = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    var49 = pf.left + pf.wid - 1 + 1;
                }
                var var57: Float = var46 - var49;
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
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        if (atk.isSuccess() && inf.life > 0 && !inf.destroyed) {
            inf.setAffectS(90, cast(inf3.props.duration, Float), inf3.props.dps, null);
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
