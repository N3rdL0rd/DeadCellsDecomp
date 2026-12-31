// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class AreaShield extends tool.weap.BaseShield {
    public var hasTriggeredBonusAreaThisFrame: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hasTriggeredBonusAreaThisFrame = false;
        super(o, i);
        this.holdAnimId = "blockPunishementShield";
        this.parryAnimId = "blockEndPunishementShield";
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hasTriggeredBonusAreaThisFrame) {
            this.hasTriggeredBonusAreaThisFrame = false;
        }
    }

    public function areaEffect(excluded: Entity, crit: Bool): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.radiusExplosion((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float), 33023);
        var areaEffectHasKilled: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!Std.is(e1, en.Mob)) {
                continue;
            }
            var flag: Bool;
            if (e1 != excluded && e1.canBeHitBy(this.owner)) {
                var owner5: en.Hero = this.owner;
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e1 == null) {
                        value2 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = owner5.cx;
                        var cx3: Float;
                        cx3 = owner5.cx;
                        var xr2: Float;
                        xr2 = owner5.xr;
                        var value3: Float;
                        value3 = cx3 + owner5.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var value4: Float;
                        value4 = value3 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = owner5.cy;
                        var cy3: Float;
                        cy3 = owner5.cy;
                        var yr2: Float;
                        yr2 = owner5.yr;
                        var value5: Float;
                        value5 = cy3 + owner5.yr;
                        var hei2: Float;
                        hei2 = owner5.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * owner5.hei;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var value7: Float;
                        value7 = e1Cy3 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * e1.hei;
                        value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    value = Math.sqrt(value2);
                }
                var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
                var props2: Rows.StrikeRowProps = curSkillInf.props;
                flag = value <= cast(curSkillInf.props.range, Float);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var owner6: en.Hero = this.owner;
                var flag3: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (owner6._level == null ? null : owner6._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy >= 0 && e1Cy < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                if (flag3) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var n: Int;
                    n = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    flag2 = owner6.sightCheckCase(n, e1.cy, (null : Null<Int>)) || owner6.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = owner6.cx;
                    var cx5: Float;
                    cx5 = owner6.cx;
                    var xr3: Float;
                    xr3 = owner6.xr;
                    var n2: Int;
                    n2 = Std.int((cx5 + owner6.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner6.cy;
                    var cy5: Float;
                    cy5 = owner6.cy;
                    var yr3: Float;
                    yr3 = owner6.yr;
                    var value9: Float;
                    value9 = (cy5 + owner6.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner6.hei;
                    var n3: Int;
                    n3 = Std.int((value9 - owner6.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var n4: Int;
                    n4 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var value10: Float;
                    value10 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var n5: Int;
                    n5 = Std.int((value10 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var levelMap2: LevelMap = (owner6._level == null ? null : owner6._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                            var flag5: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag5 = levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            if (flag5) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (owner6._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner6._level.map;
                                        }
                                        if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                                flag4 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag4 = true;
                                            }
                                        } else {
                                            flag4 = false;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (owner6._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner6._level.map;
                                }
                                if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        flag4 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        }
                        var flag6: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var n10: Int;
                            n10 = n2 + n3 * levelMap4.wid;
                            if (n10 >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap4.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n10];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                var flag9: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag9 = levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = owner6._level.map;
                                            }
                                            if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                                    flag8 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag8 = true;
                                                }
                                            } else {
                                                flag8 = false;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner6._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner6._level.map;
                                    }
                                    if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            flag8 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            }
                            var flag10: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var n11: Int;
                                n11 = n4 + n5 * levelMap7.wid;
                                if (n11 >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n11];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag7 = !flag10;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag2 = false;
                        } else {
                            var n12: Int;
                            n12 = n5 - n3;
                            var n13: Int;
                            n13 = n4 - n2;
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var flag11: Bool;
                            flag11 = n14 > n15;
                            if (flag11) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            var n21: Int = (n19 < 0 ? -n19 : n19);
                            n20 = Math.floor(n21);
                            var n22: Int;
                            n22 = Math.floor(n18 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag12: Bool;
                            flag12 = true;
                            if (flag11) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag14: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag14 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner6._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = owner6._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag13 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag13 = true;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = owner6._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag13 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    }
                                    var flag15: Bool;
                                    if (!flag13) {
                                        var levelMap10: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var n26: Int;
                                        n26 = n23 + i * levelMap10.wid;
                                        if (n26 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n26];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n22 - n20;
                                    n22 = n27;
                                    if (n27 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var levelMap12: LevelMap;
                                    var flag16: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag17: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag17 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag17 = true;
                                        }
                                        if (flag17) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner6._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = owner6._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag16 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag16 = true;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = true;
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = owner6._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag16 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    }
                                    var flag18: Bool;
                                    if (!flag16) {
                                        var levelMap13: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var n29: Int;
                                        n29 = i2 + n23 * levelMap13.wid;
                                        if (n29 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n29];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n30: Int;
                                    n30 = n22 - n20;
                                    n22 = n30;
                                    if (n30 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            }
                            flag2 = flag12;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner6.isPositionEmptyWithoutOneWay : owner6.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = n4 - n2;
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var flag19: Bool;
                            flag19 = n37 > n38;
                            if (flag19) {
                                n31 = n3;
                                n32 = n2;
                                n33 = n5;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            var n44: Int = (n42 < 0 ? -n42 : n42);
                            n43 = Math.floor(n44);
                            var n45: Int;
                            n45 = Math.floor(n41 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag20: Bool;
                            flag20 = true;
                            if (flag19) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n49: Int;
                                    n49 = n45 - n43;
                                    n45 = n49;
                                    if (n49 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n51: Int;
                                    n51 = n45 - n43;
                                    n45 = n51;
                                    if (n51 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            }
                            flag2 = flag20;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.dmgType = DamageType.Electricity;
                a.addTag(14);
                a.setTag(2, crit);
                a.addTag(7);
                a.addTag(12);
                tool.atk.AttackUtils.hit(a, e1);
                var d: Float = e1.distToCeilCase(null);
                if (d <= 16.0) {
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var value11: Float;
                    value11 = e1Cx8 + e1.xr;
                    var e1Cy7: Int;
                    e1Cy7 = e1.cy;
                    var e1Cy8: Float;
                    e1Cy8 = e1.cy;
                    var e1Yr3: Float;
                    e1Yr3 = e1.yr;
                    var value12: Float;
                    value12 = e1Cy8 + e1.yr;
                    var e1Cx9: Int;
                    e1Cx9 = e1.cx;
                    var e1Cx10: Float;
                    e1Cx10 = e1.cx;
                    var e1Xr4: Float;
                    e1Xr4 = e1.xr;
                    var value13: Float;
                    value13 = e1Cx10 + e1.xr;
                    var e1Cy9: Int;
                    e1Cy9 = e1.cy;
                    var e1Cy10: Float;
                    e1Cy10 = e1.cy;
                    var e1Yr4: Float;
                    e1Yr4 = e1.yr;
                    fx2.ceilLightningBolt(value11 * 24.0, value12 * 24.0 - d * 24.0, value13 * 24.0, (e1Cy10 + e1.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
                }
                if (a.isSuccess()) {
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var cx: Int = e1.cx;
                    var dir: Int;
                    if (e1 == null) {
                        dir = owner8.dir;
                    } else {
                        var cx6: Int;
                        cx6 = owner8.cx;
                        var cx7: Float;
                        cx7 = owner8.cx;
                        var xr4: Float;
                        xr4 = owner8.xr;
                        var value14: Float;
                        value14 = cx7 + owner8.xr;
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e1.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e1.xr;
                        if ((e1Cx12 + e1.xr) * 24.0 < value14 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var curSkillInf2: Rows.StrikeRow;
                    curSkillInf2 = super.get_curSkillInf();
                    var props3: Rows.StrikeRowProps;
                    props3 = curSkillInf2.props;
                    var value15: Float;
                    value15 = dir * cast(curSkillInf2.props.bump, Float) * (0.8 + Math.random() * 0.3999999999999999);
                    var random: Float;
                    random = Math.random();
                    e1.bump(value15, -(0.2 + random * 0.09999999999999998), null);
                    var f: Float;
                    f = e1.getDiminishingFactor(44, 5, 15, null);
                    if (f > 0.0) {
                        var curSkillInf3: Rows.StrikeRow;
                        curSkillInf3 = super.get_curSkillInf();
                        var props4: Rows.StrikeRowProps;
                        props4 = curSkillInf3.props;
                        e1.setAffectS(8, f * cast(curSkillInf3.props.duration2, Float));
                    }
                    if (e1.life <= 0) {
                        areaEffectHasKilled = true;
                    }
                }
            }
        }
        if (areaEffectHasKilled) {
            this.tryTriggerBonusAreaEffect(crit);
        }
    }

    public override function counterGrenade(source: en.Grenade): Void {
        super.counterGrenade(source);
        this.areaEffect(null, true);
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var e: Entity = sourceAtk.source;
            var d: Float = e.distToCeilCase(null);
            if (d <= 16.0) {
                this.owner._level.fx.ceilLightningBolt((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - d * 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
            }
        }
        var source: Entity = (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29)) ? sourceAtk.source : null);
        this.areaEffect(source, fullParry);
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        if (sourceAtk.source.life <= 0) {
            this.tryTriggerBonusAreaEffect(fullParry);
        }
    }

    public function tryTriggerBonusAreaEffect(crit: Bool): Void {
        if (this.item.hasAffix("PunishCombo") && !this.hasTriggeredBonusAreaThisFrame) {
            this.owner.delayer.addS(null, () -> this.areaEffect(null, crit), 0.1);
            this.hasTriggeredBonusAreaThisFrame = true;
        }
    }
}
