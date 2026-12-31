// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class Bat extends en.Mob {
    public static var __eclids: Array<Int> = [7586, 32068, 38538];

    @:s public var awake: Bool = false;
    @:s public var attach: tool.CPoint;
    public var detectionRange: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        super.setPosCase(x, y, null, null);
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        this.frict = 0.92;
        this.attach = new tool.CPoint(this.cx, this.cy);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var attachCx: Int = this.attach.cx;
        var n: Int = this.attach.cy - 1;
        var flag: Bool;
        if (attachCx >= 0 && attachCx < levelMap.wid && n >= 0 && n < levelMap.hei) {
            if (attachCx >= 0 && attachCx < levelMap.wid && n >= 0 && n < levelMap.hei) {
                if (levelMap.collisions[attachCx + n * levelMap.wid] & 8 != 0) {
                    if (levelMap.hasColl(attachCx, n + 1)) {
                        flag = attachCx >= 0 && attachCx < levelMap.wid && n - 1 >= 0 && n - 1 < levelMap.hei && levelMap.collisions[attachCx + (n - 1) * levelMap.wid] & 512 != 0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        this.yr = (flag ? 0.4 : 0.75);
    }

    public override function init(): Void {
        super.init();
        this.detectionRange = cast 15;
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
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
        if (value < this.detectionRange) {
            var flag: Bool;
            var n: Null<Int>;
            var this2: Entity;
            var flag2: Bool;
            if (!this.awake) {
                flag = false;
                n = null;
                this2 = this;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    var levelMap: LevelMap;
                    levelMap = (this._level == null ? null : this._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    flag2 = eCx < 0 || eCx >= levelMap.wid || eCy < 0 || eCy >= levelMap.hei || levelMap.collisions[eCx + eCy * levelMap.wid] & 1 != 0;
                }
            } else {
                return true;
            }
            var flag3: Bool;
            if (flag2) {
                flag3 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap;
                    levelMap2 = (this._level == null ? null : this._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if ((n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) && (!(n2 < 0 || n2 >= levelMap2.wid || n3 < 0 || n3 >= levelMap2.hei || levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0 && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0))) {
                        flag4 = true;
                    } else {
                        if (flag) {
                            levelMap3 = (this._level == null ? null : this._level.map);
                            flag4 = n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0 && (!(levelMap3.hasColl(n2, n3 + 1)) || ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; })));
                        } else {
                            flag4 = false;
                        }
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap;
                        levelMap4 = (this._level == null ? null : this._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap;
                        levelMap5 = (this._level == null ? null : this._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if ((n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) && (!(n4 < 0 || n4 >= levelMap5.wid || n5 < 0 || n5 >= levelMap5.hei || levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0 && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0))) {
                            flag7 = true;
                        } else {
                            if (flag) {
                                levelMap6 = (this._level == null ? null : this._level.map);
                                flag7 = n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0 && (!(levelMap6.hasColl(n4, n5 + 1)) || ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; })));
                            } else {
                                flag7 = false;
                            }
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap;
                            levelMap7 = (this._level == null ? null : this._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag9: Bool;
                        flag9 = n16 > n17;
                        if (flag9) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            var n27: Int;
                            n27 = n8 + 1;
                            for (i in n6...n27) {
                                var levelMap8: LevelMap;
                                levelMap8 = (this2._level == null ? null : this2._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                    var flag12: Bool;
                                    if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var wid2: Int;
                                        wid2 = levelMap8.wid;
                                        flag12 = levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0;
                                    } else {
                                        flag12 = true;
                                    }
                                    if (flag12) {
                                        var wid3: Int;
                                        wid3 = levelMap8.wid;
                                        if (levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                            if (flag) {
                                                levelMap9 = (this2._level == null ? null : this2._level.map);
                                                flag11 = n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei && (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(n25, i + 1)) || ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; })));
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = true;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    if (flag) {
                                        levelMap9 = (this2._level == null ? null : this2._level.map);
                                        flag11 = n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei && (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(n25, i + 1)) || ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; })));
                                    } else {
                                        flag11 = false;
                                    }
                                }
                                var flag13: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap;
                                    levelMap10 = (this2._level == null ? null : this2._level.map);
                                    var n28: Int;
                                    n28 = cast(n, Int);
                                    var wid4: Int;
                                    wid4 = levelMap10.wid;
                                    var n29: Int;
                                    n29 = n25 + i * levelMap10.wid;
                                    if (n29 >= levelMap10.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n29];
                                        if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag10 = false;
                                    break;
                                }
                                var n30: Int;
                                n30 = n24 - n22;
                                n24 = n30;
                                if (n30 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            var n31: Int;
                            n31 = n8 + 1;
                            for (i2 in n6...n31) {
                                var levelMap11: LevelMap;
                                levelMap11 = (this2._level == null ? null : this2._level.map);
                                var levelMap12: LevelMap;
                                var flag14: Bool;
                                if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                    var flag15: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                        var wid5: Int;
                                        wid5 = levelMap11.wid;
                                        flag15 = levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0;
                                    } else {
                                        flag15 = true;
                                    }
                                    if (flag15) {
                                        var wid6: Int;
                                        wid6 = levelMap11.wid;
                                        if (levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                            if (flag) {
                                                levelMap12 = (this2._level == null ? null : this2._level.map);
                                                flag14 = i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei && (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(i2, n25 + 1)) || ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; })));
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = true;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                } else {
                                    if (flag) {
                                        levelMap12 = (this2._level == null ? null : this2._level.map);
                                        flag14 = i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei && (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(i2, n25 + 1)) || ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; })));
                                    } else {
                                        flag14 = false;
                                    }
                                }
                                var flag16: Bool;
                                if (!flag14) {
                                    var levelMap13: LevelMap;
                                    levelMap13 = (this2._level == null ? null : this2._level.map);
                                    var n32: Int;
                                    n32 = cast(n, Int);
                                    var wid7: Int;
                                    wid7 = levelMap13.wid;
                                    var n33: Int;
                                    n33 = i2 + n25 * levelMap13.wid;
                                    if (n33 >= levelMap13.fastSpots.length) {
                                        flag16 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n33];
                                        if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag16 = true; } else { flag16 = false; }
                                    }
                                } else {
                                    flag16 = true;
                                }
                                if (!flag16) {
                                    flag10 = false;
                                    break;
                                }
                                var n34: Int;
                                n34 = n24 - n22;
                                n24 = n34;
                                if (n34 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n35: Int;
                    n35 = n2;
                    var n36: Int;
                    n36 = n3;
                    var n37: Int;
                    n37 = n4;
                    var n38: Int;
                    n38 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = (flag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                        var n39: Int;
                        n39 = n5 - n3;
                        var n40: Int;
                        n40 = n4 - n2;
                        var n41: Int;
                        n41 = (n39 < 0 ? -n39 : n39);
                        var n42: Int;
                        n42 = (n40 < 0 ? -n40 : n40);
                        var flag17: Bool;
                        flag17 = n41 > n42;
                        if (flag17) {
                            n35 = n3;
                            n36 = n2;
                            n37 = n5;
                            n38 = n4;
                        }
                        if (n37 < n35) {
                            var n43: Int;
                            n43 = n35;
                            n35 = n37;
                            n37 = n43;
                            var n44: Int;
                            n44 = n36;
                            n36 = n38;
                            n38 = n44;
                        }
                        var n45: Int;
                        n45 = n37 - n35;
                        var n46: Int;
                        n46 = n38 - n36;
                        var n47: Int;
                        var n48: Int = (n46 < 0 ? -n46 : n46);
                        n47 = Math.floor(n48);
                        var n49: Int;
                        n49 = Math.floor(n45 / 2.0);
                        var n50: Int;
                        n50 = n36;
                        var n51: Int;
                        n51 = (n36 < n38 ? 1 : -1);
                        var flag18: Bool;
                        flag18 = true;
                        if (flag17) {
                            var n52: Int;
                            n52 = n37 + 1;
                            for (i3 in n35...n52) {
                                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                                    flag18 = false;
                                    break;
                                }
                                var n53: Int;
                                n53 = n49 - n47;
                                n49 = n53;
                                if (n53 < 0) {
                                    n50 += n51;
                                    n49 += n45;
                                }
                            }
                        } else {
                            var n54: Int;
                            n54 = n37 + 1;
                            for (i4 in n35...n54) {
                                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                                    flag18 = false;
                                    break;
                                }
                                var n55: Int;
                                n55 = n49 - n47;
                                n49 = n55;
                                if (n55 < 0) {
                                    n50 += n51;
                                    n49 += n45;
                                }
                            }
                        }
                        flag3 = flag18;
                    } else {
                        flag3 = false;
                    }
                }
            }
            var levelMap14: LevelMap;
            if (flag3) {
                levelMap14 = (this._level == null ? null : this._level.map);
            } else {
                return false;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            return !(eCx2 < 0 || eCx2 >= levelMap14.wid || eCy2 < 0 || eCy2 >= levelMap14.hei || levelMap14.collisions[eCx2 + eCy2 * levelMap14.wid] & 1 != 0);
        }
        return false;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
        if (!this.awake) {
            if (this.canWakeUp()) {
                this.wakeUp();
            } else {
                dx = dy = 0.0;
            }
        }
        super.bump(dx, dy, ignoreResist);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (!this.awake) {
            this.wakeUp();
        }
    }

    public function canWakeUp(): Bool {
        return !this.destroyed;
    }

    public function wakeUp(): Void {
        if (this.destroyed) {
            return;
        }
        if (!this.awake) {
            this.playTriggerSound();
        }
        this.awake = true;
        this._level.fx.batWakeUp(this);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1711276032, 1.5 * this.cd.baseFps, false);
    }

    public function playTriggerSound(): Void {
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.cd.fastCheck.exists(134217728)) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1 == null) {
                flag = false;
            } else {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            var flag2: Bool;
            if (flag) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1721761792 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var flag3: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag3 = true;
                } else {
                    cd2._setF(n, cdBaseFps, false);
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2 && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1).hitResult == HitResult.Block) {
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(134217728);
                var cd4: tool.Cooldown = this.cd;
                cd4._unsetK(1730150400);
                this.dx *= -0.5;
                this.dy *= -0.5;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            spr2.x = (this.cx + this.xr) * 24.0;
            spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        }
        if (!this.awake) {
            var spr3: HSprite = this.spr;
            spr3.y -= 12.0;
        }
    }

    public function commonBatAi(): Void {
        var attachHasColl: Bool = ((this._level == null ? null : this._level.map)).hasColl(this.attach.cx, (this.attach.cy - 1));
        if (!this.awake && this.canWakeUp() && (this.aTarget != null || !attachHasColl)) {
            this.wakeUp();
        }
        if (this.aTarget == null && this.awake) {
            var max: Int = 12;
            var value: Float = this.cx + this.xr;
            var value2: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float = this.attach.cx + 0.5;
            var value4: Float = this.attach.cy + 0.5;
            if (Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) >= max || !attachHasColl) {
                var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, max) : Array<h2d.col.IPoint>));
                dh.keepOnly(function(element1) {
                    var flag: Bool;
                    if (((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y - 1))) {
                        flag = !(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y));
                    } else {
                        flag = false;
                    }
                    var result: Bool;
                    if (flag) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var n: Int = element1.x + element1.y * levelMap.wid;
                        var flag2: Bool;
                        if (n >= levelMap.fastSpots.length) {
                            flag2 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap.fastSpots[n];
                            var spotK: Int = 17;
                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                        }
                        result = !flag2;
                    } else {
                        result = false;
                    }
                    return result;
                });
                dh.score(function(element2) {
                    var value5: Float = this.cx + this.xr;
                    var value6: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value7: Float = element2.x + 0.5;
                    var value8: Float = element2.y + 0.5;
                    return Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8)) / max;
                });
                dh.score(function(element3) return this.sightCheckCase(element3.x, element3.y, (null : Null<Int>)) ? 1.0 : 0.0);
                var pt: h2d.col.IPoint = dh.getBest();
                if (pt != null) {
                    var attach: tool.CPoint = this.attach;
                    attach.cx = pt.x;
                    attach.cy = pt.y;
                }
            }
            var value9: Float = this.cx + this.xr;
            var value10: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value11: Float = this.attach.cx + 0.5;
            var value12: Float = this.attach.cy + 0.5;
            if (Math.sqrt((value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12)) <= 0.6) {
                this.awake = false;
                super.cancelVelocities();
                super.setPosCase(this.attach.cx, this.attach.cy, 0.5, 0.5);
                this.move.stop();
            } else {
                this.move.gotoPixel((this.attach.cx + 0.5) * 24.0, (this.attach.cy + 0.1) * 24.0);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.commonBatAi();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bat.__eclids;
    }
}
