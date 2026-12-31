// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BatKamikazeTemplate extends en.mob.Bat {
    public static function explode(source: Entity, inf: Rows.MobSkillRow): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var e: tool.Team.TeamIterator;
        if (source._team == null) {
            e = null;
        } else {
            var team: tool.Team = source._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var sourceCx2: Int;
                    sourceCx2 = source.cx;
                    var sourceCx: Float;
                    sourceCx = source.cx;
                    var sourceXr: Float;
                    sourceXr = source.xr;
                    var value3: Float;
                    value3 = sourceCx + source.xr;
                    var e1Cx: Int;
                    e1Cx = e.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e.cx;
                    var e1Xr: Float;
                    e1Xr = e.xr;
                    var value4: Float;
                    value4 = value3 - (e1Cx2 + e.xr);
                    var sourceCy: Int;
                    sourceCy = source.cy;
                    var sourceCy2: Float;
                    sourceCy2 = source.cy;
                    var sourceYr: Float;
                    sourceYr = source.yr;
                    var value5: Float;
                    value5 = sourceCy2 + source.yr;
                    var sourceHei: Float;
                    sourceHei = source.hei;
                    var value6: Float;
                    value6 = value5 - 0.020833333333333332 * source.hei;
                    var e1Cy2: Int;
                    e1Cy2 = e.cy;
                    var e1Cy3: Float;
                    e1Cy3 = e.cy;
                    var e1Yr: Float;
                    e1Yr = e.yr;
                    var value7: Float;
                    value7 = e1Cy3 + e.yr;
                    var e1Hei: Float;
                    e1Hei = e.hei;
                    var value8: Float;
                    value8 = value6 - (value7 - 0.020833333333333332 * e.hei);
                    distSq = value4 * value4 + value8 * value8;
                }
                dist = Math.sqrt(distSq);
            }
            var infProps: Rows.MobSkillRowProps = inf.props;
            var flag: Bool;
            if (cast(inf.props.distance, Float) >= dist) {
                var flag2: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    var levelMap: LevelMap = (source._level == null ? null : source._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e.cx;
                    var e1Cy: Int;
                    e1Cy = e.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy >= 0 && e1Cy < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag2 = levelMap.collisions[e1Cx3 + e1Cy * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    var e1Cx4: Int;
                    e1Cx4 = e.cx;
                    var leftECx: Int;
                    leftECx = e.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e.cy;
                    flag = source.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || source.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var sourceCx3: Int;
                    sourceCx3 = source.cx;
                    var sourceCx4: Float;
                    sourceCx4 = source.cx;
                    var sourceXr2: Float;
                    sourceXr2 = source.xr;
                    var n2: Int;
                    n2 = Std.int((sourceCx4 + source.xr) * 24.0 / 24.0);
                    var sourceCy3: Int;
                    sourceCy3 = source.cy;
                    var sourceCy4: Float;
                    sourceCy4 = source.cy;
                    var sourceYr2: Float;
                    sourceYr2 = source.yr;
                    var value9: Float;
                    value9 = (sourceCy4 + source.yr) * 24.0;
                    var sourceHei2: Float;
                    sourceHei2 = source.hei;
                    var y: Int;
                    y = Std.int((value9 - source.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e.xr;
                    var n4: Int;
                    n4 = Std.int((e1Cx6 + e.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e.yr;
                    var value10: Float;
                    value10 = (e1Cy6 + e.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e.hei;
                    var y2: Int;
                    y2 = Std.int((value10 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = y;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = y2;
                        var levelMap2: LevelMap = (source._level == null ? null : source._level.map);
                        var levelMap3: LevelMap;
                        var flag3: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                            var flag4: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag4 = levelMap2.collisions[n2 + y * levelMap2.wid] & 1 != 0;
                            } else {
                                flag4 = true;
                            }
                            if (flag4) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + y * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (source._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = source._level.map;
                                        }
                                        if ((n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n2 + y * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n2, y + 1)) {
                                                flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag3 = true;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (source._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = source._level.map;
                                }
                                if ((n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n2 + y * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n2, y + 1)) {
                                        flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        }
                        var flag5: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap = (source._level == null ? null : source._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var cellIdx: Int;
                            cellIdx = n2 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = (source._level == null ? null : source._level.map);
                            var levelMap6: LevelMap;
                            var flag7: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                var flag8: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag8 = levelMap5.collisions[n4 + y2 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag8 = true;
                                }
                                if (flag8) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + y2 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (source._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = source._level.map;
                                            }
                                            if ((n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n4 + y2 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n4, y2 + 1)) {
                                                    flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag7 = true;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (source._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = source._level.map;
                                    }
                                    if ((n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n4 + y2 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n4, y2 + 1)) {
                                            flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            }
                            var flag9: Bool;
                            if (!flag7) {
                                var levelMap7: LevelMap = (source._level == null ? null : source._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var cellIdx: Int;
                                cellIdx = n4 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag6 = !flag9;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag10: Bool;
                            flag10 = absDy > absDiff;
                            if (flag10) {
                                n6 = y;
                                n7 = n2;
                                n8 = y2;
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
                            var diff2: Int;
                            diff2 = n8 - n6;
                            var diff3: Int;
                            diff3 = n9 - n7;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n22: Int;
                            n22 = Math.floor(diff2 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag11: Bool;
                            flag11 = true;
                            if (flag10) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (source._level == null ? null : source._level.map);
                                    var levelMap9: LevelMap;
                                    var flag12: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag13: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag13 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag13 = true;
                                        }
                                        if (flag13) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (source._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = source._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag12 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag12 = true;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (source._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = source._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag12 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    }
                                    var flag14: Bool;
                                    if (!flag12) {
                                        var levelMap10: LevelMap = (source._level == null ? null : source._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n23 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (source._level == null ? null : source._level.map);
                                    var levelMap12: LevelMap;
                                    var flag15: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag16: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag16 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag16 = true;
                                        }
                                        if (flag16) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (source._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = source._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag15 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag15 = true;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (source._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = source._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag15 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    }
                                    var flag17: Bool;
                                    if (!flag15) {
                                        var levelMap13: LevelMap = (source._level == null ? null : source._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n23 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            }
                            flag = flag11;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = y;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? source.isPositionEmptyWithoutOneWay : source.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, y) && isPositionEmptyWithoutOneWay(n4, y2)) {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag18: Bool;
                            flag18 = absDy > absDiff;
                            if (flag18) {
                                n31 = y;
                                n32 = n2;
                                n33 = y2;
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
                            var diff2: Int;
                            diff2 = n33 - n31;
                            var diff3: Int;
                            diff3 = n34 - n32;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n45: Int;
                            n45 = Math.floor(diff2 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag19: Bool;
                            flag19 = true;
                            if (flag18) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            }
                            flag = flag19;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                var infPower: Dynamic = inf.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(source, inf.power, null);
                a.addTag(9);
                tool.atk.AttackUtils.hit(a, e);
                var cx: Int = e.cx;
                var dir: Int;
                if (e == null) {
                    dir = source.dir;
                } else {
                    var sourceCx5: Int;
                    sourceCx5 = source.cx;
                    var sourceCx6: Float;
                    sourceCx6 = source.cx;
                    var sourceXr3: Float;
                    sourceXr3 = source.xr;
                    var value11: Float;
                    value11 = sourceCx6 + source.xr;
                    var e1Cx7: Int;
                    e1Cx7 = e.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e.xr;
                    if ((e1Cx8 + e.xr) * 24.0 < value11 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                var rand: Float = dir * (0.5 + Math.random() * 0.19999999999999996);
                var sourceCy5: Int = source.cy;
                var sourceCy6: Float = source.cy;
                var sourceYr3: Float = source.yr;
                var value13: Float = (sourceCy6 + source.yr) * 24.0;
                var sourceHei3: Float = source.hei;
                var value14: Float = value13 - source.hei * 0.5;
                var e1Cy7: Int = e.cy;
                var e1Cy8: Float = e.cy;
                var e1Yr3: Float = e.yr;
                var value15: Float = e1Cy8 + e.yr;
                var e1Hei3: Float = e.hei;
                var n52: Int = (value14 < value15 * 24.0 - e.hei * 0.5 ? 1 : -1);
                var value16: Float = n52;
                var random: Float = Math.random();
                e.bump(rand, value16 * (0.2 + random * 0.09999999999999998), null);
                if (a.isSuccess()) {
                    e.setAffectS(8, 1.0);
                }
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

    @:s public var offAng: Float;
    @:s public var offAngDir: Int;
    @:s public var offDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.offAng = 0.0;
        this.offAngDir = 0;
        this.offDist = 0.0;
        super.disableRepellingForS(99999.0, true);
    }

    @:generated public static var __eclids: Array<Int> = [12619, 7586, 32068, 38538];

    public function get_tx(): Float {
        var aTargetX: Float;
        var dir: Int;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var aTarget2: Entity = this.aTarget;
            aTargetX = (aTarget3.cx + aTarget3.xr) * 24.0;
            if (aTarget2 == null) {
                dir = this.dir;
            } else {
                dir = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return (this.cx + this.xr) * 24.0;
        }
        return aTargetX - dir * 45;
    }

    public function get_ty(): Float {
        if (this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            return (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - 15.0;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function canWakeUp(): Bool {
        if (super.canWakeUp()) {
            return !this.cd.has("wakeLock");
        }
        return false;
    }

    public override function wakeUp(): Void {
    super.wakeUp();
    for (e in (cast this._level.entitiesByClass.get(12619) : Array<en.mob.BatKamikazeTemplate>)) {
        var inRange: Bool;
        if (e != this && !e.awake) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 4.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            var eCd: tool.Cooldown = e.cd;
            var frames: Float = Math.ffloor((0.7 + Math.random() * 0.20000000000000007) * eCd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = eCd.fastCheck.get(eCd.key("wakeLock"));
            if (toolCdInst != null && frames < toolCdInst.frames && false) {
                continue;
            }
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    eCd.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    eCd.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(2126512128, frames);
                    eCd.fastCheck.set(eCd.key("wakeLock"), cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
    }
}

    public override function behaviourAi(): Void {
        this.offAng += 0.25 * this.offAngDir;
        if (!this.cd.has("offDir")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setS("offDir", (1.0 + Math.random() * 0.5), false);
            this.offAngDir = Std.random(2) * 2 - 1;
        }
        if (this.aTarget != null && this.awake) {
            this.move.gotoPixel(this.get_tx(), this.get_ty());
            this.dx += Math.cos(this.offAng) * 0.008;
            this.dy += Math.sin(this.offAng) * 0.008;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.awake) {
            this.dx *= 0.5;
            this.dy *= 0.5;
        }
        if (!this.awake && !this.cd.hasSetF("deinterlaceBat", 0.1 * this.cd.baseFps, false)) {
            for (e in (cast this._level.entitiesByClass.get(12619) : Array<en.mob.BatKamikazeTemplate>)) {
                var flag: Bool;
                if (e != this && e.life > 0 && !e.destroyed && !e.awake) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var xPx: Float;
                        xPx = (this.cx + this.xr) * 24.0;
                        var centerY: Float;
                        centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        dist = Math.sqrt((xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY));
                    }
                    flag = dist <= 6.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var a: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var leftCx: Int;
                    leftCx = this.cx - 1;
                    var cy2: Int;
                    cy2 = this.cy;
                    if (!(levelMap.hasColl(leftCx, cy2))) {
                        this.dx -= Math.cos(a) * 0.1;
                    }
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var rightECx: Int;
                    rightECx = e.cx + 1;
                    var eCy: Int;
                    eCy = e.cy;
                    if (!(levelMap2.hasColl(rightECx, eCy))) {
                        e.dx += Math.cos(a) * 0.1;
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatKamikazeTemplate.__eclids;
    }
}
