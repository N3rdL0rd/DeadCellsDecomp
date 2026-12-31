// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class JavelinSnake extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.JavelinSnake {
        var e: en.mob.JavelinSnake = new en.mob.JavelinSnake(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [6131, 32068, 38538];

    public var stuckInGroundJavelin: en.bu.JavelinAmmo;
    public var currentJavelinBullet: en.bu.Javelin;
    public var angMax: Float = 3.14;
    public var javelinThrowDistMax: Float = 705600.0;
    public var javelinThrowDistMin: Float = 14400.0;
    public var runningMoveSpeedMul: Float;
    public var baseMoveSpeedMulCache: Float;
    public var isRunning: Bool;
    public var lastAttackUsed: Bool = true;
    public var tailHasBeenQueued: Bool = false;
    public var javelinAndTeleportPhase: Bool = false;
    public var hasJavelinTarget: Bool = false;
    public var javelinTargetCX: Int = 0;
    public var javelinTargetCY: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "JavelinSnake", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 19.200000000000003;
        this.pfEndMinDist = 2;
        this.stuckInGroundJavelin = null;
        this.isRunning = false;
    }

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
        var lib: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Serpent0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (e._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var distanceMax: Float = cast 15;
            flag2 = dist <= distanceMax * ((this.affects[33].length > 0 ? 1 : 2) : Int);
        } else {
            flag2 = false;
        }
        var noColl: Bool;
        if (flag2) {
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            noColl = !(levelMap5.hasColl(eCx2, eCy2));
        } else {
            noColl = false;
        }
        var hasColl: Bool;
        if (noColl) {
            var flag4: Bool = false;
            var n3: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                var eCx3: Int;
                eCx3 = e.cx;
                var eCy3: Int;
                eCy3 = e.cy;
                hasColl = levelMap6.hasColl(eCx3, eCy3);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n3 != null) {
            var n8: Int = cx;
            var n9: Int = centerCy;
            var n10: Int = eCx;
            var n11: Int = eCenterCy;
            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap8: LevelMap;
            var flag5: Bool;
            if (!(cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) || levelMap7.hasColl(cx, centerCy) && levelMap7.collisions[cx + centerCy * levelMap7.wid] & 4 == 0) {
                if (flag4) {
                    levelMap8 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var rtIndex = centerCy - 1;
                    flag5 = cx >= 0 && cx < levelMap8.wid && centerCy >= 0 && centerCy < levelMap8.hei && (levelMap8.collisions[cx + centerCy * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(cx, centerCy + 1)) || cx >= 0 && cx < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[cx + (rtIndex) * levelMap8.wid] & 512 != 0));
                } else {
                    flag5 = false;
                }
            } else {
                flag5 = true;
            }
            var flag6: Bool;
            if (!flag5) {
                var levelMap9: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var n12: Int;
                n12 = cast(n3, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap9.wid;
                if (cellIdx >= levelMap9.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap9.fastSpots[cellIdx];
                    if (fastSpot != null && (n12 > 31 ? fastSpot.high : fastSpot.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                }
            } else {
                flag6 = true;
            }
            var flag7: Bool;
            if (flag6) {
                var levelMap10: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var levelMap11: LevelMap;
                var flag8: Bool;
                if (!(eCx >= 0 && eCx < levelMap10.wid && eCenterCy >= 0 && eCenterCy < levelMap10.hei) || levelMap10.hasColl(eCx, eCenterCy) && levelMap10.collisions[eCx + eCenterCy * levelMap10.wid] & 4 == 0) {
                    if (flag4) {
                        levelMap11 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtIndex = eCenterCy - 1;
                        flag8 = eCx >= 0 && eCx < levelMap11.wid && eCenterCy >= 0 && eCenterCy < levelMap11.hei && (levelMap11.collisions[eCx + eCenterCy * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(eCx, eCenterCy + 1)) || eCx >= 0 && eCx < levelMap11.wid && rtIndex >= 0 && rtIndex < levelMap11.hei && levelMap11.collisions[eCx + (rtIndex) * levelMap11.wid] & 512 != 0));
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = true;
                }
                var flag9: Bool;
                if (!flag8) {
                    var levelMap12: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var n14: Int;
                    n14 = cast(n3, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap12.wid;
                    if (cellIdx >= levelMap12.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap12.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n14 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n14 != 0) { flag9 = true; } else { flag9 = false; }
                    }
                } else {
                    flag9 = true;
                }
                flag7 = !flag9;
            } else {
                flag7 = true;
            }
            if (flag7) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag10: Bool = absDiff > absDiff2;
            if (flag10) {
                n8 = centerCy;
                n9 = cx;
                n10 = eCenterCy;
                n11 = eCx;
            }
            if (n10 < n8) {
                var n20: Int;
                n20 = n8;
                n8 = n10;
                n10 = n20;
                var n21: Int;
                n21 = n9;
                n9 = n11;
                n11 = n21;
            }
            var diff3: Int = n10 - n8;
            var diff4: Int = n11 - n9;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n26: Int = Math.floor(diff3 / 2.0);
            var n27: Int = n9;
            var n28: Int = (n9 < n11 ? 1 : -1);
            var result: Bool = true;
            if (flag10) {
                for (i in n8...n10 + 1) {
                    var levelMap13: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap14: LevelMap;
                    var flag11: Bool;
                    if (!(n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei) || (n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei ? levelMap13.collisions[n27 + i * levelMap13.wid] & 1 != 0 : true) && levelMap13.collisions[n27 + i * levelMap13.wid] & 4 == 0) {
                        if (flag4) {
                            levelMap14 = (entity._level == null ? null : entity._level.map);
                            var rtIndex = i - 1;
                            flag11 = n27 >= 0 && n27 < levelMap14.wid && i >= 0 && i < levelMap14.hei && (levelMap14.collisions[n27 + i * levelMap14.wid] & 8 != 0 && (!(levelMap14.hasColl(n27, i + 1)) || n27 >= 0 && n27 < levelMap14.wid && rtIndex >= 0 && rtIndex < levelMap14.hei && levelMap14.collisions[n27 + (rtIndex) * levelMap14.wid] & 512 != 0));
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap15: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n29: Int;
                        n29 = cast(n3, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n27 + i * levelMap15.wid;
                        if (cellIdx >= levelMap15.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap15.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n26 - absDiff4;
                    n26 = diff;
                    if (diff < 0) {
                        n27 += n28;
                        n26 += diff3;
                    }
                }
            } else {
                for (i2 in n8...n10 + 1) {
                    var levelMap16: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap17: LevelMap;
                    var flag13: Bool;
                    if (!(i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei) || (i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei ? levelMap16.collisions[i2 + n27 * levelMap16.wid] & 1 != 0 : true) && levelMap16.collisions[i2 + n27 * levelMap16.wid] & 4 == 0) {
                        if (flag4) {
                            levelMap17 = (entity._level == null ? null : entity._level.map);
                            var rtIndex = n27 - 1;
                            flag13 = i2 >= 0 && i2 < levelMap17.wid && n27 >= 0 && n27 < levelMap17.hei && (levelMap17.collisions[i2 + n27 * levelMap17.wid] & 8 != 0 && (!(levelMap17.hasColl(i2, n27 + 1)) || i2 >= 0 && i2 < levelMap17.wid && rtIndex >= 0 && rtIndex < levelMap17.hei && levelMap17.collisions[i2 + (rtIndex) * levelMap17.wid] & 512 != 0));
                        } else {
                            flag13 = false;
                        }
                    } else {
                        flag13 = true;
                    }
                    var flag14: Bool;
                    if (!flag13) {
                        var levelMap18: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n32: Int;
                        n32 = cast(n3, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n27 * levelMap18.wid;
                        if (cellIdx >= levelMap18.fastSpots.length) {
                            flag14 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap18.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag14 = true; } else { flag14 = false; }
                        }
                    } else {
                        flag14 = true;
                    }
                    if (!flag14) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n26 - absDiff4;
                    n26 = diff;
                    if (diff < 0) {
                        n27 += n28;
                        n26 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag4 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag15: Bool = absDiff4 > absDiff;
        if (flag15) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag15) {
            for (i3 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        }
        return result2;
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
                var flag: Bool;
                if (!this.isRunning) {
                    var aTarget3: Entity = this.aTarget;
                    var dist: Float;
                    if (aTarget3 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget3 == null) {
                            distSq = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist >= 5.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var aTarget4: Entity = this.aTarget;
                    var dir: Int = this.dir;
                    var dir3: Int = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    flag2 = dir == dir3;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.isRunning = true;
                } else {
                    var flag3: Bool;
                    if (this.isRunning) {
                        var aTarget5: Entity = this.aTarget;
                        var dist: Float;
                        if (aTarget5 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (aTarget5 == null) {
                                distSq = 99999.0;
                            } else {
                                var ctlHalf = 0.020833333333333332;
                                var dx = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                                var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget5.cy + aTarget5.yr - ctlHalf * aTarget5.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        flag3 = dist < 4.0;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        this.isRunning = false;
                    }
                }
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                if (this.aTarget.get_pf() != null) {
                    var walkY2: Int = this.aTarget.get_pf().walkY;
                    if (walkY2 >= super.get_pf().walkY) {
                        var left: Int = super.get_pf().left;
                        var flag4: Bool;
                        if (left < this.aTarget.cx) {
                            var aTargetCx: Int = this.aTarget.cx;
                            var pf: Platform = super.get_pf();
                            flag4 = aTargetCx < pf.left + pf.wid - 1;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            this.isRunning = false;
                            super.clearNemesisTarget();
                            return;
                        }
                        var aTarget6: Entity = this.aTarget;
                        var dir4: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX = this.cx + this.xr;
                            var left3: Int;
                            if (dir4 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf2: Platform = super.get_pf();
                                left3 = pf2.left + pf2.wid - 1 + 1;
                            }
                            var diff: Float = cellX - left3;
                            absDiff = diff < 0.0 ? -diff : diff;
                        }
                        if (absDiff >= 2.0) {
                            this.isRunning = true;
                            var move2: tool.AutoMove = this.move;
                            var pf3: Platform = super.get_pf();
                            var aTarget2: Entity = this.aTarget;
                            move2.goto(((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) == -1 ? pf3.left : pf3.left + pf3.wid - 1), super.get_pf().walkY);
                        } else {
                            this.isRunning = false;
                            var tr0_var361_2: Bool;
                            if (this.aTarget != null) {
                                var aTarget7: Entity = this.aTarget;
                                var flag5: Bool;
                                var tr0_rtFlag0:Bool = false;
                                var tr0_rtLimit0:Null<Int> = null;
                                var tr0_rtOwner0:Entity = this;
                                var hasColl: Bool;
                                if (Std.is(aTarget7, en.inter.Door) || Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                                    var levelMap: level.LevelMap;
                                    if (this._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = this._level.map;
                                    }
                                    var tr0_eCx: Int = aTarget7.cx;
                                    var tr0_eCy: Int = aTarget7.cy;
                                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                                } else {
                                    hasColl = false;
                                }
                                if (hasColl) {
                                    tr0_var361_2 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, (null : Null<Int>));
                                } else {
                                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                    var aTargetCx: Int = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                                    var aTargetCenterCy: Int = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                                    if (tr0_rtLimit0 != null) {
                                        var tr0_var127: Int = cx;
                                        var tr0_var29: Int = centerCy;
                                        var tr0_var30: Int = aTargetCx;
                                        var tr0_var31: Int = aTargetCenterCy;
                                        var levelMap: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = (this : Entity)._level.map;
                                        }
                                        var tr0_var37: Bool;
                                        if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = (this : Entity)._level.map;
                                                }
                                                if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                                    if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(cx, centerCy + 1)) {
                                                            var tr0_rtIndex = centerCy - 1;
                                                            tr0_var37 = cx >= 0 && cx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = (this : Entity)._level.map;
                                            }
                                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = cx + centerCy * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr0_var40 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                            }
                                        } else {
                                            tr0_var40 = true;
                                        }
                                        var tr0_var341: Bool;
                                        if (tr0_var40) {
                                            var levelMap: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = (this : Entity)._level.map;
                                            }
                                            var tr0_var44: Bool;
                                            if (!(aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) || levelMap.hasColl(aTargetCx, aTargetCenterCy) && levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var levelMap: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = (this : Entity)._level.map;
                                                    }
                                                    if (aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) {
                                                        if (levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 8 != 0) {
                                                            if (levelMap.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                                var tr0_rtIndex = aTargetCenterCy - 1;
                                                                tr0_var44 = aTargetCx >= 0 && aTargetCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[aTargetCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                var levelMap: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = (this : Entity)._level.map;
                                                }
                                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap.wid;
                                                if (cellIdx >= levelMap.fastSpots.length) {
                                                    tr0_var45 = false;
                                                } else {
                                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                    if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                                }
                                            } else {
                                                tr0_var45 = true;
                                            }
                                            tr0_var341 = !tr0_var45;
                                        } else {
                                            tr0_var341 = true;
                                        }
                                        if (tr0_var341) {
                                            tr0_var361_2 = false;
                                        } else {
                                            var diff: Int = aTargetCenterCy - centerCy;
                                            var diff2: Int = aTargetCx - cx;
                                            var absDiff: Int = (diff < 0 ? -diff : diff);
                                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                            var tr0_var350: Bool = absDiff > absDiff2;
                                            if (tr0_var350) {
                                                tr0_var127 = centerCy;
                                                tr0_var29 = cx;
                                                tr0_var30 = aTargetCenterCy;
                                                tr0_var31 = aTargetCx;
                                            }
                                            if (tr0_var30 < tr0_var127) {
                                                var tr0_var351: Int = tr0_var127;
                                                tr0_var127 = tr0_var30;
                                                tr0_var30 = tr0_var351;
                                                var tr0_var352: Int = tr0_var29;
                                                tr0_var29 = tr0_var31;
                                                tr0_var31 = tr0_var352;
                                            }
                                            var diff3: Int = tr0_var30 - tr0_var127;
                                            var tr0_var354: Int;
                                            var diff4: Int = tr0_var31 - tr0_var29;
                                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                            var absDiff4: Int = Math.floor(absDiff3);
                                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                            var tr0_var49: Int = tr0_var29;
                                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                            var tr0_var361: Bool = true;
                                            if (tr0_var350) {
                                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                                    var levelMap: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var58: Bool;
                                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            var levelMap: level.LevelMap;
                                                            if (tr0_rtOwner0._level == null) {
                                                                levelMap = null;
                                                            } else {
                                                                levelMap = tr0_rtOwner0._level.map;
                                                            }
                                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                                if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                                    if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                                        var tr0_rtIndex = i - 1;
                                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                        var levelMap: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            levelMap = null;
                                                        } else {
                                                            levelMap = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                        var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                                        if (cellIdx >= levelMap.fastSpots.length) {
                                                            tr0_var60 = false;
                                                        } else {
                                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                            if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                        }
                                                    } else {
                                                        tr0_var60 = true;
                                                    }
                                                    if (!tr0_var60) {
                                                        tr0_var361 = false;
                                                        break;
                                                    }
                                                    var diff: Int = tr0_var360 - absDiff4;
                                                    tr0_var360 = diff;
                                                    if (diff < 0) {
                                                        tr0_var49 += tr0_var50;
                                                        tr0_var360 += diff3;
                                                    }
                                                }
                                            } else {
                                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                                    var levelMap: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var571: Bool;
                                                    if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            var levelMap: level.LevelMap;
                                                            if (tr0_rtOwner0._level == null) {
                                                                levelMap = null;
                                                            } else {
                                                                levelMap = tr0_rtOwner0._level.map;
                                                            }
                                                            if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                                if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                                    if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                                        tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                        var levelMap: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            levelMap = null;
                                                        } else {
                                                            levelMap = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                        var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                                        if (cellIdx >= levelMap.fastSpots.length) {
                                                            tr0_var581 = false;
                                                        } else {
                                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                            if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                        }
                                                    } else {
                                                        tr0_var581 = true;
                                                    }
                                                    if (!tr0_var581) {
                                                        tr0_var361 = false;
                                                        break;
                                                    }
                                                    var diff: Int = tr0_var360 - absDiff4;
                                                    tr0_var360 = diff;
                                                    if (diff < 0) {
                                                        tr0_var49 += tr0_var50;
                                                        tr0_var360 += diff3;
                                                    }
                                                }
                                            }
                                            tr0_var361_2 = tr0_var361;
                                        }
                                    } else {
                                        var tr0_var598: Int = cx;
                                        var tr0_var599: Int = centerCy;
                                        var tr0_var600: Int = aTargetCx;
                                        var tr0_var601: Int = aTargetCenterCy;
                                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (!(tr0_var61(cx, centerCy) && tr0_var61(aTargetCx, aTargetCenterCy))) {
                                            tr0_var361_2 = false;
                                        } else {
                                            var diff: Int = aTargetCenterCy - centerCy;
                                            var diff2: Int = aTargetCx - cx;
                                            var absDiff: Int = (diff < 0 ? -diff : diff);
                                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                            var tr0_var611: Bool = absDiff > absDiff2;
                                            if (tr0_var611) {
                                                tr0_var598 = centerCy;
                                                tr0_var599 = cx;
                                                tr0_var600 = aTargetCenterCy;
                                                tr0_var601 = aTargetCx;
                                            }
                                            if (tr0_var600 < tr0_var598) {
                                                var tr0_var612: Int = tr0_var598;
                                                tr0_var598 = tr0_var600;
                                                tr0_var600 = tr0_var612;
                                                var tr0_var613: Int = tr0_var599;
                                                tr0_var599 = tr0_var601;
                                                tr0_var601 = tr0_var613;
                                            }
                                            var diff3: Int = tr0_var600 - tr0_var598;
                                            var tr0_var615: Int;
                                            var diff4: Int = tr0_var601 - tr0_var599;
                                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                            var absDiff4: Int = Math.floor(absDiff3);
                                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                                            var tr0_var624: Int = tr0_var599;
                                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                            var tr0_var626: Bool = true;
                                            if (tr0_var611) {
                                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                                    if (!tr0_var61(tr0_var624, i)) {
                                                        tr0_var626 = false;
                                                        break;
                                                    }
                                                    var diff: Int = tr0_var623 - absDiff4;
                                                    tr0_var623 = diff;
                                                    if (diff < 0) {
                                                        tr0_var624 += tr0_var625;
                                                        tr0_var623 += diff3;
                                                    }
                                                }
                                            } else {
                                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                                    if (!tr0_var61(i, tr0_var624)) {
                                                        tr0_var626 = false;
                                                        break;
                                                    }
                                                    var diff: Int = tr0_var623 - absDiff4;
                                                    tr0_var623 = diff;
                                                    if (diff < 0) {
                                                        tr0_var624 += tr0_var625;
                                                        tr0_var623 += diff3;
                                                    }
                                                }
                                            }
                                            tr0_var361_2 = tr0_var626;
                                        }
                                    }
                                }
                            } else {
                                tr0_var361_2 = false;
                            }
                            if (tr0_var361_2) {
                                var aTarget8: Entity = this.aTarget;
                                var dir5: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                                if (dir5 != this.dir) {
                                    var dir6: Int = (-this.dir >= 0 ? 1 : -1);
                                    if (this.onDirChange != null && this.dir != dir6) {
                                        this.onDirChange(dir6);
                                    }
                                    @:bypassAccessor this.dir = dir6;
                                }
                                return;
                            }
                            super.clearNemesisTarget();
                        }
                    } else {
                        var walkY3: Int = this.aTarget.get_pf().walkY;
                        if (walkY3 < super.get_pf().walkY) {
                            var aTarget9: Entity = this.aTarget;
                            var dir7: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                            var absDiff: Float;
                            if (super.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var cellX = this.cx + this.xr;
                                var left4: Int;
                                if (-dir7 == -1) {
                                    left4 = super.get_pf().left;
                                } else {
                                    var pf5: Platform = super.get_pf();
                                    left4 = pf5.left + pf5.wid - 1 + 1;
                                }
                                var diff: Float = cellX - left4;
                                absDiff = diff < 0.0 ? -diff : diff;
                            }
                            if (absDiff >= 2.0) {
                                var tr1_var361_2: Bool;
                                if (this.aTarget != null) {
                                    var aTarget10: Entity = this.aTarget;
                                    var flag6: Bool;
                                    var tr1_rtFlag0:Bool = false;
                                    var tr1_rtLimit0:Null<Int> = null;
                                    var tr1_rtOwner0:Entity = this;
                                    var hasColl: Bool;
                                    if (Std.is(aTarget10, en.inter.Door) || Std.is(aTarget10, en.active.EtheralDoorSocle)) {
                                        var levelMap: level.LevelMap;
                                        if (this._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = this._level.map;
                                        }
                                        var tr1_eCx: Int = aTarget10.cx;
                                        var tr1_eCy: Int = aTarget10.cy;
                                        hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                                    } else {
                                        hasColl = false;
                                    }
                                    if (hasColl) {
                                        tr1_var361_2 = super.sightCheckCase(aTarget10.cx - 1, aTarget10.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget10.cx + 1, aTarget10.cy, (null : Null<Int>));
                                    } else {
                                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                        var aTargetCx: Int = Std.int((aTarget10.cx + aTarget10.xr) * 24.0 / 24.0);
                                        var aTargetCenterCy: Int = Std.int(((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5) / 24.0);
                                        if (tr1_rtLimit0 != null) {
                                            var tr1_var127: Int = cx;
                                            var tr1_var29: Int = centerCy;
                                            var tr1_var30: Int = aTargetCx;
                                            var tr1_var31: Int = aTargetCenterCy;
                                            var levelMap: level.LevelMap;
                                            if ((this : Entity)._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = (this : Entity)._level.map;
                                            }
                                            var tr1_var37: Bool;
                                            if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                                if (tr1_rtFlag0) {
                                                    var levelMap: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = (this : Entity)._level.map;
                                                    }
                                                    if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                                        if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                                            if (levelMap.hasColl(cx, centerCy + 1)) {
                                                                var tr1_rtIndex = centerCy - 1;
                                                                tr1_var37 = cx >= 0 && cx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                var levelMap: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = (this : Entity)._level.map;
                                                }
                                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                                var cellIdx: Int = cx + centerCy * levelMap.wid;
                                                if (cellIdx >= levelMap.fastSpots.length) {
                                                    tr1_var40 = false;
                                                } else {
                                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                    if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                                }
                                            } else {
                                                tr1_var40 = true;
                                            }
                                            var tr1_var341: Bool;
                                            if (tr1_var40) {
                                                var levelMap: level.LevelMap;
                                                if ((this : Entity)._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = (this : Entity)._level.map;
                                                }
                                                var tr1_var44: Bool;
                                                if (!(aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) || levelMap.hasColl(aTargetCx, aTargetCenterCy) && levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 4 == 0) {
                                                    if (tr1_rtFlag0) {
                                                        var levelMap: level.LevelMap;
                                                        if ((this : Entity)._level == null) {
                                                            levelMap = null;
                                                        } else {
                                                            levelMap = (this : Entity)._level.map;
                                                        }
                                                        if (aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) {
                                                            if (levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 8 != 0) {
                                                                if (levelMap.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                                    var tr1_rtIndex = aTargetCenterCy - 1;
                                                                    tr1_var44 = aTargetCx >= 0 && aTargetCx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[aTargetCx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                    var levelMap: level.LevelMap;
                                                    if ((this : Entity)._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = (this : Entity)._level.map;
                                                    }
                                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                                    var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap.wid;
                                                    if (cellIdx >= levelMap.fastSpots.length) {
                                                        tr1_var45 = false;
                                                    } else {
                                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                        if (fastSpot != null && (tr1_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                                    }
                                                } else {
                                                    tr1_var45 = true;
                                                }
                                                tr1_var341 = !tr1_var45;
                                            } else {
                                                tr1_var341 = true;
                                            }
                                            if (tr1_var341) {
                                                tr1_var361_2 = false;
                                            } else {
                                                var diff: Int = aTargetCenterCy - centerCy;
                                                var diff2: Int = aTargetCx - cx;
                                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                                var tr1_var350: Bool = absDiff > absDiff2;
                                                if (tr1_var350) {
                                                    tr1_var127 = centerCy;
                                                    tr1_var29 = cx;
                                                    tr1_var30 = aTargetCenterCy;
                                                    tr1_var31 = aTargetCx;
                                                }
                                                if (tr1_var30 < tr1_var127) {
                                                    var tr1_var351: Int = tr1_var127;
                                                    tr1_var127 = tr1_var30;
                                                    tr1_var30 = tr1_var351;
                                                    var tr1_var352: Int = tr1_var29;
                                                    tr1_var29 = tr1_var31;
                                                    tr1_var31 = tr1_var352;
                                                }
                                                var diff3: Int = tr1_var30 - tr1_var127;
                                                var tr1_var354: Int;
                                                var diff4: Int = tr1_var31 - tr1_var29;
                                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                                var absDiff4: Int = Math.floor(absDiff3);
                                                var tr1_var360: Int = Math.floor(diff3 / 2.0);
                                                var tr1_var49: Int = tr1_var29;
                                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                                var tr1_var361: Bool = true;
                                                if (tr1_var350) {
                                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                                        var levelMap: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            levelMap = null;
                                                        } else {
                                                            levelMap = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var58: Bool;
                                                        if (!(tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr1_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr1_var49 + i * levelMap.wid] & 4 == 0) {
                                                            if (tr1_rtFlag0) {
                                                                var levelMap: level.LevelMap;
                                                                if (tr1_rtOwner0._level == null) {
                                                                    levelMap = null;
                                                                } else {
                                                                    levelMap = tr1_rtOwner0._level.map;
                                                                }
                                                                if (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                                    if (levelMap.collisions[tr1_var49 + i * levelMap.wid] & 8 != 0) {
                                                                        if (levelMap.hasColl(tr1_var49, i + 1)) {
                                                                            var tr1_rtIndex = i - 1;
                                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[tr1_var49 + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                            var levelMap: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                levelMap = null;
                                                            } else {
                                                                levelMap = tr1_rtOwner0._level.map;
                                                            }
                                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                                            var cellIdx: Int = tr1_var49 + i * levelMap.wid;
                                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                                tr1_var60 = false;
                                                            } else {
                                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                                if (fastSpot != null && (tr1_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                                            }
                                                        } else {
                                                            tr1_var60 = true;
                                                        }
                                                        if (!tr1_var60) {
                                                            tr1_var361 = false;
                                                            break;
                                                        }
                                                        var diff: Int = tr1_var360 - absDiff4;
                                                        tr1_var360 = diff;
                                                        if (diff < 0) {
                                                            tr1_var49 += tr1_var50;
                                                            tr1_var360 += diff3;
                                                        }
                                                    }
                                                } else {
                                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                                        var levelMap: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            levelMap = null;
                                                        } else {
                                                            levelMap = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var571: Bool;
                                                        if (!(i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei ? levelMap.collisions[i + tr1_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr1_var49 * levelMap.wid] & 4 == 0) {
                                                            if (tr1_rtFlag0) {
                                                                var levelMap: level.LevelMap;
                                                                if (tr1_rtOwner0._level == null) {
                                                                    levelMap = null;
                                                                } else {
                                                                    levelMap = tr1_rtOwner0._level.map;
                                                                }
                                                                if (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) {
                                                                    if (levelMap.collisions[i + tr1_var49 * levelMap.wid] & 8 != 0) {
                                                                        if (levelMap.hasColl(i, tr1_var49 + 1)) {
                                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                                            tr1_var571 = i >= 0 && i < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[i + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                            var levelMap: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                levelMap = null;
                                                            } else {
                                                                levelMap = tr1_rtOwner0._level.map;
                                                            }
                                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                                            var cellIdx: Int = i + tr1_var49 * levelMap.wid;
                                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                                tr1_var581 = false;
                                                            } else {
                                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                                if (fastSpot != null && (tr1_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                                            }
                                                        } else {
                                                            tr1_var581 = true;
                                                        }
                                                        if (!tr1_var581) {
                                                            tr1_var361 = false;
                                                            break;
                                                        }
                                                        var diff: Int = tr1_var360 - absDiff4;
                                                        tr1_var360 = diff;
                                                        if (diff < 0) {
                                                            tr1_var49 += tr1_var50;
                                                            tr1_var360 += diff3;
                                                        }
                                                    }
                                                }
                                                tr1_var361_2 = tr1_var361;
                                            }
                                        } else {
                                            var tr1_var598: Int = cx;
                                            var tr1_var599: Int = centerCy;
                                            var tr1_var600: Int = aTargetCx;
                                            var tr1_var601: Int = aTargetCenterCy;
                                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                            if (!(tr1_var61(cx, centerCy) && tr1_var61(aTargetCx, aTargetCenterCy))) {
                                                tr1_var361_2 = false;
                                            } else {
                                                var diff: Int = aTargetCenterCy - centerCy;
                                                var diff2: Int = aTargetCx - cx;
                                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                                var tr1_var611: Bool = absDiff > absDiff2;
                                                if (tr1_var611) {
                                                    tr1_var598 = centerCy;
                                                    tr1_var599 = cx;
                                                    tr1_var600 = aTargetCenterCy;
                                                    tr1_var601 = aTargetCx;
                                                }
                                                if (tr1_var600 < tr1_var598) {
                                                    var tr1_var612: Int = tr1_var598;
                                                    tr1_var598 = tr1_var600;
                                                    tr1_var600 = tr1_var612;
                                                    var tr1_var613: Int = tr1_var599;
                                                    tr1_var599 = tr1_var601;
                                                    tr1_var601 = tr1_var613;
                                                }
                                                var diff3: Int = tr1_var600 - tr1_var598;
                                                var tr1_var615: Int;
                                                var diff4: Int = tr1_var601 - tr1_var599;
                                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                                var absDiff4: Int = Math.floor(absDiff3);
                                                var tr1_var623: Int = Math.floor(diff3 / 2.0);
                                                var tr1_var624: Int = tr1_var599;
                                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                                var tr1_var626: Bool = true;
                                                if (tr1_var611) {
                                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                                        if (!tr1_var61(tr1_var624, i)) {
                                                            tr1_var626 = false;
                                                            break;
                                                        }
                                                        var diff: Int = tr1_var623 - absDiff4;
                                                        tr1_var623 = diff;
                                                        if (diff < 0) {
                                                            tr1_var624 += tr1_var625;
                                                            tr1_var623 += diff3;
                                                        }
                                                    }
                                                } else {
                                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                                        if (!tr1_var61(i, tr1_var624)) {
                                                            tr1_var626 = false;
                                                            break;
                                                        }
                                                        var diff: Int = tr1_var623 - absDiff4;
                                                        tr1_var623 = diff;
                                                        if (diff < 0) {
                                                            tr1_var624 += tr1_var625;
                                                            tr1_var623 += diff3;
                                                        }
                                                    }
                                                }
                                                tr1_var361_2 = tr1_var626;
                                            }
                                        }
                                    }
                                } else {
                                    tr1_var361_2 = false;
                                }
                                if (tr1_var361_2) {
                                    this.isRunning = false;
                                    var aTarget11: Entity = this.aTarget;
                                    var dir8: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                                    if (dir8 != this.dir) {
                                        var dir9: Int = (-this.dir >= 0 ? 1 : -1);
                                        if (this.onDirChange != null && this.dir != dir9) {
                                            this.onDirChange(dir9);
                                        }
                                        @:bypassAccessor this.dir = dir9;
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
            var flag7: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag8: Bool;
            if (flag7 || this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) {
                var aTarget13: Entity = this.aTarget;
                flag8 = aTarget13._level != null && (aTarget13._level == null ? null : aTarget13._level.map) != null && ((aTarget13._level == null ? null : aTarget13._level.map).hasColl(aTarget13.cx, aTarget13.cy + 1) && aTarget13.yr >= (aTarget13._level == null ? null : aTarget13._level.map).getGroundYr(aTarget13.cx, aTarget13.cy, aTarget13.xr, aTarget13.yr) && aTarget13.dy == 0.0 || !aTarget13.ignoreSlopes && Math.abs(aTarget13.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget13._level == null ? null : aTarget13._level.map); var slopeX: Int = aTarget13.cx; var slopeY: Int = aTarget13.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag8 = false;
            }
            if (flag8 && (!this.move.hasTarget() || super.canUpdateMove()) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var e: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(e);
        atk.addSurroundingCircle(e.radius);
        atk.canUse = () -> this.stuckInGroundJavelin != null;
        atk.dynOnChargeStart = () -> {
        this.setAffectS(5, e.charge + e.lockAiAfter);
        this.spr.get_anim().play(e.chargeAnim, null, null);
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
        var dir: Int;
        var stuckInGroundJavelinCx: Int = this.stuckInGroundJavelin.cx;
        var stuckInGroundJavelinCy: Int = this.stuckInGroundJavelin.cy;
        this.stuckInGroundJavelin.destroy();
        this.stuckInGroundJavelin = null;
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, stuckInGroundJavelinCx * 24, (stuckInGroundJavelinCy + 1) * 24 - this.hei * 0.5, 9317337, false, true, true);
        this.setPosCase(stuckInGroundJavelinCx, stuckInGroundJavelinCy, null, null);
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            dir = this.dir;
        } else {
            var cellX: Float = this.cx + this.xr;
            dir = ((aTarget.cx + aTarget.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.javelinAndTeleportPhase = false;
        this.spr.get_anim().play(e.execAnim, null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnTouchEntity = (e2) -> {
        var x: Float = (this.cx + this.xr) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0;
        var attackWid: Int = 96;
        var attackHeight: Int = 72;
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugShockWaveHit(x, y, attackWid, attackHeight, 16711680);
        }
        var dx: Float = (e2.cx + e2.xr) * 24.0 - x;
        var atkSucceed: Bool = (attackWid : Float) >= (dx < 0.0 ? -dx : dx) && y >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - 24.0 && attackHeight >= y - ((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - 24.0) && !e2.cd.has("snakeTeleportAttack");
        if (atkSucceed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, e.power, null, e2);
            if (atk.isSuccess() && e2.life > 0 && !e2.destroyed) {
                var bump: Float = this.dir * e.props.bump;
                e2.bump(bump, 0.0, null);
                var this_Cd: tool.Cooldown = e2.cd;
                var frames: Float = Math.ffloor(e2.cd.baseFps * 1000.0) / 1000.0;
                var toolCdInst: tool.Cooldown.ToolCdInst = this_Cd.fastCheck.get(this_Cd.key("snakeTeleportAttack"));
                if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                    if (frames <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            this_Cd.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            this_Cd.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1920991232, frames);
                            this_Cd.fastCheck.set(this_Cd.key("snakeTeleportAttack"), cdInst);
                            this_Cd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        return;
    };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("javelinThrow");
        var javelinThrow: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        javelinThrow.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.triggerDistance, null, null);
        javelinThrow.canUse = function(): Bool {
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap4: LevelMap;
        var n: Int;
        var n2: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            if (levelMap2 != null) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var arg0Cx: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                flag = levelMap3.hasColl(arg0Cx, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return flag && this.aTarget != null && this.stuckInGroundJavelin == null && this.get_pf() != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() != this.get_pf();
    };
        javelinThrow.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        javelinThrow.playChargeSfx(null, null);
        return;
    };
        javelinThrow.dynOnCharging = (e) -> {
        var propsDelay: Float = cast(inf.props.delay, Float);
        if (propsDelay < e && !this.hasJavelinTarget) {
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
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        javelinThrow.playReleaseSfx(null, null);
        return;
    };
        var fn: (Void -> Bool) = () -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        if (this.currentJavelinBullet != null) {
            this.currentJavelinBullet.destroy();
            this.currentJavelinBullet = null;
        }
        var propsSpeed: Float = cast(inf.props.speed, Float);
        var javelinTargetCX2: Int = this.javelinTargetCX;
        var javelinTargetCY2: Int = this.javelinTargetCY;
        if (this._infos == null) {
            var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var javelin: en.bu.Javelin = new en.bu.Javelin(this, a, propsSpeed, javelinTargetCX2, javelinTargetCY2, glowInnerColor, cast(this._infos.glowOuterColor, Int), inf.sfxHit);
        javelin.init();
        this.currentJavelinBullet = javelin;
        this.javelinAndTeleportPhase = true;
        var currentJavelinBullet: en.bu.Javelin = this.currentJavelinBullet;
        var value4: Null<Float> = 2.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        currentJavelinBullet.removeAllLights(true);
        currentJavelinBullet.createLight(16758801, 1.2 * cast(value4, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.currentJavelinBullet.maxDist = cast(inf.props.distance, Float) * 24.0;
        if (this._infos == null) {
            var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        this.currentJavelinBullet.trailColor1 = cast(this._infos.flesh1, Int);
        if (this._infos == null) {
            var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        this.currentJavelinBullet.trailColor2 = cast(this._infos.flesh2, Int);
        this.currentJavelinBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
        this.javelinTargetCX = 0;
        this.javelinTargetCY = 0;
        this.hasJavelinTarget = false;
        return false;
    };
        var fn2: (Void -> Void) = fn;
        javelinThrow.dynOnChargeComplete = fn2;
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("claw1");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk4.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
        atk4.canUse = () -> !this.lastAttackUsed;
        atk4.dynOnChargeStart = () -> {
        this.lastAttackUsed = true;
        var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk4.playChargeSfx(null, null);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkA/FxSerpentAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk4.getCastSpeed(), false);
        };
        atk4.dynOnExecute = (e) -> {
        var absDiff: Float;
        var left: Int;
        var dx: Float = this.dir * cast(inf2.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signDx: Int = (dx > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signDx == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value7 < absDiff) {
                this.bump(dx, 0.0, true);
            }
        }
        return;
    };
        atk4.dynOnTouchEntity = (e) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e);
        if (atk.isSuccess() && e.life > 0 && !e.destroyed) {
            e.setAffectS(90, cast(inf2.props.duration, Float), inf2.props.dps, null);
            var bump: Float = this.dir * cast(inf2.props.bump, Float);
            e.bump(bump, 0.0, null);
        }
        var oldSkill: OldSkill = this.getOldSkill("claw2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "claw2";
        }
        var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(downcast, false, null);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("claw2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk2.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.distance, null, null);
        atk2.dynOnChargeStart = () -> {
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        var play: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnExecute = (e) -> {
        var absDiff: Float;
        var left: Int;
        var dx: Float = this.dir * cast(inf3.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signDx: Int = (dx > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signDx == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value7 < absDiff) {
                this.bump(dx, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkB/FxSerpentAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), false);
        };
        atk2.dynOnTouchEntity = (e) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, e);
        if (atk.isSuccess() && e.life > 0 && !e.destroyed) {
            e.setAffectS(90, cast(inf3.props.duration, Float), inf3.props.dps, null);
            var bump: Float = this.dir * cast(inf3.props.bump, Float);
            e.bump(bump, 0.0, null);
            var oldSkill: OldSkill = this.getOldSkill("tail");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "tail";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, true, null);
            this.tailHasBeenQueued = true;
        }
        return;
    };
        atk2.canUse = () -> !this.cd.has("land");
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("tail");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk3.addFrontRect(inf4.radius, cast(inf4.props.height, Float), cast 0, inf4.props.distance, null);
        atk3.canUse = () -> this.lastAttackUsed;
        atk3.dynOnChargeStart = () -> {
        if (this.tailHasBeenQueued) {
            this.tailHasBeenQueued = false;
        } else {
            this.lastAttackUsed = false;
        }
        var play: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        return;
    };
        atk3.dynOnExecute = function(_arg): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkC/FxSerpentAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), false);
        };
        atk3.dynOnTouchEntity = (e) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            e.bump(this.dir * cast(inf4.props.bump, Float), -0.1, null);
            e.setAffectS(8, cast(inf4.props.duration, Float));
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
}
