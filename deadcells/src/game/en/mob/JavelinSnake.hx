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
        var get2: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Serpent0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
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
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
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
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var distanceMax: Float = cast 15;
            flag2 = value <= distanceMax * ((this.affects[33].length > 0 ? 1 : 2) : Int);
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            flag3 = !(levelMap5.hasColl(eCx2, eCy2));
        } else {
            flag3 = false;
        }
        var hasColl: Bool;
        if (flag3) {
            var flag4: Bool = false;
            var n3: Null<Int> = null;
            var this2: Entity = this;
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
        var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n6: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n7: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n3 != null) {
            var n8: Int = n4;
            var n9: Int = n5;
            var n10: Int = n6;
            var n11: Int = n7;
            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap8: LevelMap;
            var flag5: Bool;
            if (!(n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei) || levelMap7.hasColl(n4, n5) && levelMap7.collisions[n4 + n5 * levelMap7.wid] & 4 == 0) {
                if (flag4) {
                    levelMap8 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var rtIndex = n5 - 1;
                    flag5 = n4 >= 0 && n4 < levelMap8.wid && n5 >= 0 && n5 < levelMap8.hei && (levelMap8.collisions[n4 + n5 * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(n4, n5 + 1)) || n4 >= 0 && n4 < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[n4 + (rtIndex) * levelMap8.wid] & 512 != 0));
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
                var n13: Int;
                n13 = n4 + n5 * levelMap9.wid;
                if (n13 >= levelMap9.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap9.fastSpots[n13];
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
                if (!(n6 >= 0 && n6 < levelMap10.wid && n7 >= 0 && n7 < levelMap10.hei) || levelMap10.hasColl(n6, n7) && levelMap10.collisions[n6 + n7 * levelMap10.wid] & 4 == 0) {
                    if (flag4) {
                        levelMap11 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtIndex = n7 - 1;
                        flag8 = n6 >= 0 && n6 < levelMap11.wid && n7 >= 0 && n7 < levelMap11.hei && (levelMap11.collisions[n6 + n7 * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(n6, n7 + 1)) || n6 >= 0 && n6 < levelMap11.wid && rtIndex >= 0 && rtIndex < levelMap11.hei && levelMap11.collisions[n6 + (rtIndex) * levelMap11.wid] & 512 != 0));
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
                    var n15: Int;
                    n15 = n6 + n7 * levelMap12.wid;
                    if (n15 >= levelMap12.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap12.fastSpots[n15];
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
            var n16: Int = n7 - n5;
            var n17: Int = n6 - n4;
            var n18: Int = (n16 < 0 ? -n16 : n16);
            var n19: Int = (n17 < 0 ? -n17 : n17);
            var flag10: Bool = n18 > n19;
            if (flag10) {
                n8 = n5;
                n9 = n4;
                n10 = n7;
                n11 = n6;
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
            var n22: Int = n10 - n8;
            var n23: Int = n11 - n9;
            var n24: Int = (n23 < 0 ? -n23 : n23);
            var n25: Int = Math.floor(n24);
            var n26: Int = Math.floor(n22 / 2.0);
            var n27: Int = n9;
            var n28: Int = (n9 < n11 ? 1 : -1);
            var result: Bool = true;
            if (flag10) {
                for (i in n8...n10 + 1) {
                    var levelMap13: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap14: LevelMap;
                    var flag11: Bool;
                    if (!(n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei) || (n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei ? levelMap13.collisions[n27 + i * levelMap13.wid] & 1 != 0 : true) && levelMap13.collisions[n27 + i * levelMap13.wid] & 4 == 0) {
                        if (flag4) {
                            levelMap14 = (this2._level == null ? null : this2._level.map);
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
                        var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n29: Int;
                        n29 = cast(n3, Int);
                        var wid4: Int;
                        var n30: Int;
                        n30 = n27 + i * levelMap15.wid;
                        if (n30 >= levelMap15.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap15.fastSpots[n30];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var n31: Int;
                    n31 = n26 - n25;
                    n26 = n31;
                    if (n31 < 0) {
                        n27 += n28;
                        n26 += n22;
                    }
                }
            } else {
                for (i2 in n8...n10 + 1) {
                    var levelMap16: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap17: LevelMap;
                    var flag13: Bool;
                    if (!(i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei) || (i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei ? levelMap16.collisions[i2 + n27 * levelMap16.wid] & 1 != 0 : true) && levelMap16.collisions[i2 + n27 * levelMap16.wid] & 4 == 0) {
                        if (flag4) {
                            levelMap17 = (this2._level == null ? null : this2._level.map);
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
                        var levelMap18: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n32: Int;
                        n32 = cast(n3, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n27 * levelMap18.wid;
                        if (n33 >= levelMap18.fastSpots.length) {
                            flag14 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap18.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag14 = true; } else { flag14 = false; }
                        }
                    } else {
                        flag14 = true;
                    }
                    if (!flag14) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n26 - n25;
                    n26 = n34;
                    if (n34 < 0) {
                        n27 += n28;
                        n26 += n22;
                    }
                }
            }
            return result;
        }
        var n35: Int = n4;
        var n36: Int = n5;
        var n37: Int = n6;
        var n38: Int = n7;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag4 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n4, n5) && isPositionEmptyWithoutOneWay(n6, n7))) {
            return false;
        } else {
            var n41: Int = n7 - n5;
            n39 = n6 - n4;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag15: Bool = n40 > n42;
        if (flag15) {
            n35 = n5;
            n36 = n4;
            n37 = n7;
            n38 = n6;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag15) {
            for (i3 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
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
                    var value: Float;
                    if (aTarget3 == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (aTarget3 == null) {
                            value2 = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var value4: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value >= 5.0;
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
                        var value5: Float;
                        if (aTarget5 == null) {
                            value5 = 99999.0;
                        } else {
                            var value2: Float;
                            if (aTarget5 == null) {
                                value2 = 99999.0;
                            } else {
                                var ctlHalf = 0.020833333333333332;
                                var value3 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                                var value6: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget5.cy + aTarget5.yr - ctlHalf * aTarget5.hei);
                                value2 = value3 * value3 + value6 * value6;
                            }
                            value5 = Math.sqrt(value2);
                        }
                        flag3 = value5 < 4.0;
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
                        var value7: Float;
                        if (super.get_pf() == null) {
                            value7 = 0.0;
                        } else {
                            var value2 = this.cx + this.xr;
                            var left3: Int;
                            if (dir4 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf2: Platform = super.get_pf();
                                left3 = pf2.left + pf2.wid - 1 + 1;
                            }
                            var value8: Float = value2 - left3;
                            value7 = value8 < 0.0 ? -value8 : value8;
                        }
                        if (value7 >= 2.0) {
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
                                    tr0_var361_2 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, (null : Null<Int>));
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
                                            tr0_var361_2 = false;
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
                                            tr0_var361_2 = tr0_var361;
                                        }
                                    } else {
                                        var tr0_var598: Int = tr0_var95;
                                        var tr0_var599: Int = tr0_var106;
                                        var tr0_var600: Int = tr0_var115;
                                        var tr0_var601: Int = tr0_var126;
                                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                            tr0_var361_2 = false;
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
                            var value9: Float;
                            if (super.get_pf() == null) {
                                value9 = 0.0;
                            } else {
                                var value2 = this.cx + this.xr;
                                var left4: Int;
                                if (-dir7 == -1) {
                                    left4 = super.get_pf().left;
                                } else {
                                    var pf5: Platform = super.get_pf();
                                    left4 = pf5.left + pf5.wid - 1 + 1;
                                }
                                var value10: Float = value2 - left4;
                                value9 = value10 < 0.0 ? -value10 : value10;
                            }
                            if (value9 >= 2.0) {
                                var tr1_var361_2: Bool;
                                if (this.aTarget != null) {
                                    var aTarget10: Entity = this.aTarget;
                                    var flag6: Bool;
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
                                        tr1_var361_2 = super.sightCheckCase(aTarget10.cx - 1, aTarget10.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget10.cx + 1, aTarget10.cy, (null : Null<Int>));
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
                                                tr1_var361_2 = false;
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
                                                tr1_var361_2 = tr1_var361;
                                            }
                                        } else {
                                            var tr1_var598: Int = tr1_var95;
                                            var tr1_var599: Int = tr1_var106;
                                            var tr1_var600: Int = tr1_var115;
                                            var tr1_var601: Int = tr1_var126;
                                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                                tr1_var361_2 = false;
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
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
            var value: Float = this.cx + this.xr;
            dir = ((aTarget.cx + aTarget.xr) * 24.0 < value * 24.0 ? -1 : 1);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        var value2: Float = (this_.cx + this_.xr) * 24.0 - x;
        var atkSucceed: Bool = (attackWid : Float) >= (value2 < 0.0 ? -value2 : value2) && y >= (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5 - 24.0 && attackHeight >= y - ((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5 - 24.0) && !this_.cd.fastCheck.exists(1920991232);
        if (atkSucceed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (atk.isSuccess() && this_.life > 0 && !this_.destroyed) {
                var value3: Float = this.dir * inf.props.bump;
                this_.bump(value3, 0.0, null);
                var this_Cd: tool.Cooldown = this_.cd;
                var frames: Float = Math.ffloor(this_.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = this_Cd.fastCheck.get(1920991232);
                if (get2 == null || !(frames < get2.frames) || !false) {
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            this_Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            this_Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1920991232, frames);
                            this_Cd.fastCheck.set(1920991232, cdInst);
                            this_Cd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("javelinThrow");
        var javelinThrow: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        javelinThrow.addFrontRect(inf1.radius, cast(inf1.props.height, Float), inf1.props.triggerDistance, null, null);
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
                var n3: Int = this.cy + 1;
                flag = levelMap3.hasColl(arg0Cx, n3) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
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
        var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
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
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        javelinThrow.playReleaseSfx(null, null);
        return;
    };
        var fn: (Void -> Bool) = () -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        if (this.currentJavelinBullet != null) {
            this.currentJavelinBullet.destroy();
            this.currentJavelinBullet = null;
        }
        var propsSpeed: Float = cast(inf1.props.speed, Float);
        var javelinTargetCX2: Int = this.javelinTargetCX;
        var javelinTargetCY2: Int = this.javelinTargetCY;
        if (this._infos == null) {
            var get2: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var get3: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        var javelin: en.bu.Javelin = new en.bu.Javelin(this, a, propsSpeed, javelinTargetCX2, javelinTargetCY2, glowInnerColor, cast(this._infos.glowOuterColor, Int), inf1.sfxHit);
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
        this.currentJavelinBullet.maxDist = cast(inf1.props.distance, Float) * 24.0;
        if (this._infos == null) {
            var get4: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get4;
        }
        this.currentJavelinBullet.trailColor1 = cast(this._infos.flesh1, Int);
        if (this._infos == null) {
            var get5: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get5;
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
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk1.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
        atk1.canUse = () -> !this.lastAttackUsed;
        atk1.dynOnChargeStart = () -> {
        this.lastAttackUsed = true;
        var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkA/FxSerpentAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), false);
        };
        atk1.dynOnExecute = (inf) -> {
        var value5: Float;
        var left: Int;
        var value6: Float = this.dir * cast(inf2.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var n4: Int = (value6 > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
            if (this.get_pf() == null) {
                value5 = 0.0;
            } else {
                var fn2: Float = this.cx + this.xr;
                if (n4 == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value8: Float = fn2 - left;
                value5 = (value8 < 0.0 ? -value8 : value8);
            }
            if (value7 < value5) {
                this.bump(value6, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (atk.isSuccess() && inf.life > 0 && !inf.destroyed) {
            inf.setAffectS(90, cast(inf2.props.duration, Float), inf2.props.dps, null);
            var value9: Float = this.dir * cast(inf2.props.bump, Float);
            inf.bump(value9, 0.0, null);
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
        atk2.dynOnExecute = (inf) -> {
        var value5: Float;
        var left: Int;
        var value6: Float = this.dir * cast(inf3.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var n4: Int = (value6 > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
            if (this.get_pf() == null) {
                value5 = 0.0;
            } else {
                var fn2: Float = this.cx + this.xr;
                if (n4 == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value8: Float = fn2 - left;
                value5 = (value8 < 0.0 ? -value8 : value8);
            }
            if (value7 < value5) {
                this.bump(value6, 0.0, true);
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
            var value9: Float = this.dir * cast(inf3.props.bump, Float);
            inf.bump(value9, 0.0, null);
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
        atk2.canUse = () -> !this.cd.fastCheck.exists(65011712);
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
}
