// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class BaseballBat extends tool.Weapon {
    public var legStun: Float;
    public var legRadius: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.legStun = cast(Data.affix.byId.get("GraphicViolence").props.duration, Float);
        this.legRadius = cast(Data.affix.byId.get("GraphicViolence").props.radius, Float);
    }

    public override function onBeforeCurSkillPrepare(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onBeforeCurSkillPrepare();
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var e1CanBeHitBy: Bool = e.canBeHitBy(this.owner);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var relativeTo3: Entity = area.relativeTo;
                                var cx3: Float = relativeTo3.cx;
                                var value2: Float = (cx3 + relativeTo3.xr) * 24.0;
                                value = value2 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx2: Float = e.cx;
                            var value3: Float = (e1Cx2 + e.xr) * 24.0;
                            var diff: Float = value3 - e.radius;
                            var flag2: Bool;
                            if (value >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.x;
                                } else {
                                    var relativeTo4: Entity = area.relativeTo;
                                    var cx5: Float = relativeTo4.cx;
                                    var value6: Float = (cx5 + relativeTo4.xr) * 24.0;
                                    value5 = value6 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx4: Float = e.cx;
                                var value7: Float = (e1Cx4 + e.xr) * 24.0;
                                var value8: Float = value7 + e.radius;
                                flag2 = value5 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity = area.relativeTo;
                                        var cy3: Float = relativeTo7.cy;
                                        var value10: Float = (cy3 + relativeTo7.yr) * 24.0;
                                        value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo9: Entity = area.relativeTo;
                                        var cy5: Float = relativeTo9.cy;
                                        var value11: Float = (cy5 + relativeTo9.yr) * 24.0;
                                        value9 = value11 - relativeTo9.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy2: Float = e.cy;
                                var value13: Float = (e1Cy2 + e.yr) * 24.0;
                                var value14: Float = value13 - e.hei * 0.5;
                                var value15: Float = value14 - e.hei * 0.5;
                                flag3 = value9 >= value15 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value16: Float;
                                if (area.relativeTo == null) {
                                    value16 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity = area.relativeTo;
                                        var cy7: Float = relativeTo11.cy;
                                        var value17: Float = (cy7 + relativeTo11.yr) * 24.0;
                                        value16 = value17 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo13: Entity = area.relativeTo;
                                        var cy9: Float = relativeTo13.cy;
                                        var value18: Float = (cy9 + relativeTo13.yr) * 24.0;
                                        value16 = value18 - relativeTo13.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy4: Float = e.cy;
                                var value19: Float = (e1Cy4 + e.yr) * 24.0;
                                var value20: Float = value19 - e.hei * 0.5;
                                var value21: Float = value20 + e.hei * 0.5;
                                flag = value16 < value21 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value22: Float;
                            if (area.relativeTo == null) {
                                value22 = area.x;
                            } else {
                                var relativeTo14: Entity = area.relativeTo;
                                var cx7: Float = relativeTo14.cx;
                                var value23: Float = (cx7 + relativeTo14.xr) * 24.0;
                                value22 = value23 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx6: Float = e.cx;
                            var value24: Float = (e1Cx6 + e.xr) * 24.0;
                            var diff: Float = value24 - e.radius;
                            var flag4: Bool;
                            if (value22 >= diff - area.widPx * 0.5) {
                                var value26: Float;
                                if (area.relativeTo == null) {
                                    value26 = area.x;
                                } else {
                                    var relativeTo16: Entity = area.relativeTo;
                                    var cx9: Float = relativeTo16.cx;
                                    var value27: Float = (cx9 + relativeTo16.xr) * 24.0;
                                    value26 = value27 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx8: Float = e.cx;
                                var value28: Float = (e1Cx8 + e.xr) * 24.0;
                                var value29: Float = value28 + e.radius;
                                flag4 = value26 < value29 + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value30: Float;
                                if (area.relativeTo == null) {
                                    value30 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = area.relativeTo;
                                        var cy11: Float = relativeTo19.cy;
                                        var value31: Float = (cy11 + relativeTo19.yr) * 24.0;
                                        value30 = value31 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo21: Entity = area.relativeTo;
                                        var cy13: Float = relativeTo21.cy;
                                        var value32: Float = (cy13 + relativeTo21.yr) * 24.0;
                                        value30 = value32 - relativeTo21.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy6: Float = e.cy;
                                var value33: Float = (e1Cy6 + e.yr) * 24.0;
                                var value34: Float = value33 - e.hei * 0.5;
                                var value35: Float = value34 - e.hei * 0.5;
                                flag5 = value30 >= value35 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (area.relativeTo == null) {
                                    value36 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity = area.relativeTo;
                                        var cy15: Float = relativeTo23.cy;
                                        var value37: Float = (cy15 + relativeTo23.yr) * 24.0;
                                        value36 = value37 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo25: Entity = area.relativeTo;
                                        var cy17: Float = relativeTo25.cy;
                                        var value38: Float = (cy17 + relativeTo25.yr) * 24.0;
                                        value36 = value38 - relativeTo25.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy8: Float = e.cy;
                                var value39: Float = (e1Cy8 + e.yr) * 24.0;
                                var value40: Float = value39 - e.hei * 0.5;
                                var value41: Float = value40 + e.hei * 0.5;
                                flag = value36 < value41 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value12: Float;
                            if (area.relativeTo == null) {
                                value12 = area.x;
                            } else {
                                var relativeTo26: Entity = area.relativeTo;
                                var cx11: Float = relativeTo26.cx;
                                var value42: Float = cx11 + relativeTo26.xr;
                                value12 = value42 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value43: Float;
                            if (area.relativeTo == null) {
                                value43 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity = area.relativeTo;
                                    var cy19: Float = relativeTo29.cy;
                                    var value44: Float = cy19 + relativeTo29.yr;
                                    value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo31: Entity = area.relativeTo;
                                    var cy21: Float = relativeTo31.cy;
                                    var value45: Float = cy21 + relativeTo31.yr;
                                    value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cx10: Float = e.cx;
                            var value46: Float = (e1Cx10 + e.xr) * 24.0;
                            var e1Cy10: Float = e.cy;
                            var value47: Float = (e1Cy10 + e.yr) * 24.0;
                            var value48: Float = value47 - e.hei * 0.5;
                            var value49: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var value50: Float = value49 + e.radius;
                            var wid: Float = area.widPx / 24.0;
                            flag = (value12 - value46) * (value12 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var relativeTo32: Entity = area.relativeTo;
                                var cx13: Float = relativeTo32.cx;
                                var value53: Float = cx13 + relativeTo32.xr;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx12: Float = e.cx;
                            var value54: Float = (e1Cx12 + e.xr) * 24.0;
                            var value55: Float = value52 - area.widPx * 0.5;
                            var flag9: Bool;
                            if (value54 >= value55 - e.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var relativeTo34: Entity = area.relativeTo;
                                    var cx15: Float = relativeTo34.cx;
                                    var value57: Float = cx15 + relativeTo34.xr;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx14: Float = e.cx;
                                var value58: Float = e1Cx14 + e.xr;
                                var value59: Float = value56 + area.widPx * 0.5;
                                flag9 = value58 * 24.0 < value59 + e.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                            var flag11: Bool;
                            if (flag9) {
                                var value60: Float;
                                if (area.relativeTo == null) {
                                    value60 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity = area.relativeTo;
                                        var cy23: Float = relativeTo37.cy;
                                        var value61: Float = cy23 + relativeTo37.yr;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo39: Entity = area.relativeTo;
                                        var cy25: Float = relativeTo39.cy;
                                        var value62: Float = cy25 + relativeTo39.yr;
                                        value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy12: Float = e.cy;
                                var value63: Float = (e1Cy12 + e.yr) * 24.0;
                                var value64: Float = value63 - e.hei * 0.5;
                                var value65: Float = value60 - area.heiPx * 0.5;
                                flag11 = value64 >= value65 - e.radius * 0.75;
                            } else {
                                flag11 = false;
                            }
                            if (flag11) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity = area.relativeTo;
                                        var cy27: Float = relativeTo41.cy;
                                        var value67: Float = cy27 + relativeTo41.yr;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo43: Entity = area.relativeTo;
                                        var cy29: Float = relativeTo43.cy;
                                        var value68: Float = cy29 + relativeTo43.yr;
                                        value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy14: Float = e.cy;
                                var value69: Float = (e1Cy14 + e.yr) * 24.0;
                                var value70: Float = value69 - e.hei * 0.5;
                                var value71: Float = value66 + area.heiPx * 0.5;
                                flag = value70 < value71 + e.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag13: Bool;
            if (flag) {
                var owner4: en.Hero = this.owner;
                var is2: Bool = Std.is(e, en.inter.Door);
                var flag14: Bool;
                if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag14 = false;
                } else {
                    var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var e1Cx15: Int = e.cx;
                    var e1Cy15: Int = e.cy;
                    flag14 = !(e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei)
                        || levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                }
                if (flag14) {
                    var leftECx: Int = e.cx - 1;
                    flag13 = owner4.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || owner4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx17: Float = owner4.cx;
                    var cx: Int = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                    var cy31: Float = owner4.cy;
                    var value72: Float = (cy31 + owner4.yr) * 24.0;
                    var n6: Int = Std.int((value72 - owner4.hei * 0.5) / 24.0);
                    var e1Cx18: Float = e.cx;
                    var cx2: Int = Std.int((e1Cx18 + e.xr) * 24.0 / 24.0);
                    var e1Cy18: Float = e.cy;
                    var value73: Float = (e1Cy18 + e.yr) * 24.0;
                    var n8: Int = Std.int((value73 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n9: Int = cx;
                        var n10: Int = n6;
                        var n: Int = cx2;
                        var n2: Int = n8;
                        var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var levelMap2: LevelMap;
                        var collisions: Array<Int>;
                        var wid: Int;
                        var n11: Int;
                        var collision: Int;
                        var flag6: Bool;
                        if (cx >= 0 && cx < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) {
                            if (!(cx >= 0 && cx < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei)
                                || levelMap4.collisions[cx + n6 * levelMap4.wid] & 1 != 0) {
                                if (levelMap4.collisions[cx + n6 * levelMap4.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (owner4._level == null) {
                                            levelMap2 = null;
                                        } else {
                                            levelMap2 = owner4._level.map;
                                        }
                                        if (cx >= 0 && cx < levelMap2.wid && n6 >= 0 && n6 < levelMap2.hei) {
                                            collisions = cast levelMap2.collisions;
                                            wid = levelMap2.wid;
                                            n11 = cx + n6 * wid;
                                            collision = collisions[n11];
                                            flag6 = collision & 8 != 0
                                                && (!levelMap2.hasColl(cx, n6 + 1) || cx >= 0 && cx < levelMap2.wid && n6 - 1 >= 0 && n6 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n6 - 1) * levelMap2.wid] & 512 != 0);
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (owner4._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = owner4._level.map;
                                }
                                if (cx >= 0 && cx < levelMap2.wid && n6 >= 0 && n6 < levelMap2.hei) {
                                    collisions = cast levelMap2.collisions;
                                    wid = levelMap2.wid;
                                    n11 = cx + n6 * wid;
                                    collision = collisions[n11];
                                    flag6 = collision & 8 != 0
                                        && (!levelMap2.hasColl(cx, n6 + 1) || cx >= 0 && cx < levelMap2.wid && n6 - 1 >= 0 && n6 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n6 - 1) * levelMap2.wid] & 512 != 0);
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var pickLimit2: Int = cast(pickLimit, Int);
                            var cellIdx: Int = cx + n6 * levelMap5.wid;
                            if (cellIdx >= levelMap5.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags> = cast levelMap5.fastSpots;
                                var fastSpot: SpotFlags = levelMap5.fastSpots[cellIdx];
                                flag7 = fastSpot != null
                                    && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag16: Bool;
                        if (flag7) {
                            var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var levelMap3: LevelMap;
                            var collisions2: Array<Int>;
                            var wid2: Int;
                            var n13: Int;
                            var collision2: Int;
                            var flag8: Bool;
                            if (cx2 >= 0 && cx2 < levelMap6.wid && n8 >= 0 && n8 < levelMap6.hei) {
                                if (!(cx2 >= 0 && cx2 < levelMap6.wid && n8 >= 0 && n8 < levelMap6.hei)
                                    || levelMap6.collisions[cx2 + n8 * levelMap6.wid] & 1 != 0) {
                                    if (levelMap6.collisions[cx2 + n8 * levelMap6.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner4._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = owner4._level.map;
                                            }
                                            if (cx2 >= 0 && cx2 < levelMap3.wid && n8 >= 0 && n8 < levelMap3.hei) {
                                                collisions2 = cast levelMap3.collisions;
                                                wid2 = levelMap3.wid;
                                                n13 = cx2 + n8 * wid2;
                                                collision2 = collisions2[n13];
                                                flag8 = collision2 & 8 != 0
                                                    && (!levelMap3.hasColl(cx2, n8 + 1) || cx2 >= 0 && cx2 < levelMap3.wid && n8 - 1 >= 0 && n8 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n8 - 1) * levelMap3.wid] & 512 != 0);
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
                                    if (owner4._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = owner4._level.map;
                                    }
                                    if (cx2 >= 0 && cx2 < levelMap3.wid && n8 >= 0 && n8 < levelMap3.hei) {
                                        collisions2 = cast levelMap3.collisions;
                                        wid2 = levelMap3.wid;
                                        n13 = cx2 + n8 * wid2;
                                        collision2 = collisions2[n13];
                                        flag8 = collision2 & 8 != 0
                                            && (!levelMap3.hasColl(cx2, n8 + 1) || cx2 >= 0 && cx2 < levelMap3.wid && n8 - 1 >= 0 && n8 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n8 - 1) * levelMap3.wid] & 512 != 0);
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            }
                            var flag10: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var pickLimit3: Int = cast(pickLimit, Int);
                                var cellIdx: Int = cx2 + n8 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags> = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    flag10 = fastSpot2 != null
                                        && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
                                }
                            } else {
                                flag10 = true;
                            }
                            flag16 = !flag10;
                        } else {
                            flag16 = true;
                        }
                        if (flag16) {
                            flag13 = false;
                        } else {
                            var diff: Int = n8 - n6;
                            var dx: Int = cx2 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var flag18: Bool = absDiff > absDx;
                            if (flag18) {
                                n9 = n6;
                                n10 = cx;
                                n = n8;
                                n2 = cx2;
                            }
                            if (n < n9) {
                                var n19: Int = n9;
                                n9 = n;
                                n = n19;
                                var n20: Int = n10;
                                n10 = n2;
                                n2 = n20;
                            }
                            var diff2: Int = n - n9;
                            var diff3: Int = n2 - n10;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n25: Int = Math.floor(diff2 / 2.0);
                            var n3: Int = n10;
                            var n26: Int = (n10 < n2 ? 1 : -1);
                            var flag19: Bool = true;
                            if (flag18) {
                                for (i in n9...n + 1) {
                                    var levelMap8: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var levelMap9: LevelMap;
                                    var collisions3: Array<Int>;
                                    var wid3: Int;
                                    var n27: Int;
                                    var collision3: Int;
                                    var flag12: Bool;
                                    if (n3 >= 0 && n3 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        if (!(n3 >= 0 && n3 < levelMap8.wid && i >= 0 && i < levelMap8.hei)
                                            || levelMap8.collisions[n3 + i * levelMap8.wid] & 1 != 0) {
                                            if (levelMap8.collisions[n3 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner4._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = owner4._level.map;
                                                    }
                                                    if (n3 >= 0 && n3 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        collisions3 = cast levelMap9.collisions;
                                                        wid3 = levelMap9.wid;
                                                        n27 = n3 + i * wid3;
                                                        collision3 = collisions3[n27];
                                                        flag12 = collision3 & 8 != 0
                                                            && (!levelMap9.hasColl(n3, i + 1) || n3 >= 0 && n3 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n3 + (i - 1) * levelMap9.wid] & 512 != 0);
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
                                            if (owner4._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = owner4._level.map;
                                            }
                                            if (n3 >= 0 && n3 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collisions3 = cast levelMap9.collisions;
                                                wid3 = levelMap9.wid;
                                                n27 = n3 + i * wid3;
                                                collision3 = collisions3[n27];
                                                flag12 = collision3 & 8 != 0
                                                    && (!levelMap9.hasColl(n3, i + 1) || n3 >= 0 && n3 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n3 + (i - 1) * levelMap9.wid] & 512 != 0);
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    }
                                    var flag21: Bool;
                                    if (!flag12) {
                                        var levelMap10: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var pickLimit4: Int = cast(pickLimit, Int);
                                        var cellIdx: Int = n3 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag21 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags> = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            flag21 = fastSpot3 != null
                                                && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                        }
                                    } else {
                                        flag21 = true;
                                    }
                                    if (!flag21) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int = n25 - absDiff3;
                                    n25 = diff;
                                    if (diff < 0) {
                                        n3 += n26;
                                        n25 += diff2;
                                    }
                                }
                            } else {
                                for (i2 in n9...n + 1) {
                                    var levelMap11: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var levelMap12: LevelMap;
                                    var collisions4: Array<Int>;
                                    var wid4: Int;
                                    var n30: Int;
                                    var collision4: Int;
                                    var flag22: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n3 >= 0 && n3 < levelMap11.hei) {
                                        if (!(i2 >= 0 && i2 < levelMap11.wid && n3 >= 0 && n3 < levelMap11.hei)
                                            || levelMap11.collisions[i2 + n3 * levelMap11.wid] & 1 != 0) {
                                            if (levelMap11.collisions[i2 + n3 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner4._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = owner4._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n3 >= 0 && n3 < levelMap12.hei) {
                                                        collisions4 = cast levelMap12.collisions;
                                                        wid4 = levelMap12.wid;
                                                        n30 = i2 + n3 * wid4;
                                                        collision4 = collisions4[n30];
                                                        flag22 = collision4 & 8 != 0
                                                            && (!levelMap12.hasColl(i2, n3 + 1) || i2 >= 0 && i2 < levelMap12.wid && n3 - 1 >= 0 && n3 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n3 - 1) * levelMap12.wid] & 512 != 0);
                                                    } else {
                                                        flag22 = false;
                                                    }
                                                } else {
                                                    flag22 = false;
                                                }
                                            } else {
                                                flag22 = true;
                                            }
                                        } else {
                                            flag22 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner4._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = owner4._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n3 >= 0 && n3 < levelMap12.hei) {
                                                collisions4 = cast levelMap12.collisions;
                                                wid4 = levelMap12.wid;
                                                n30 = i2 + n3 * wid4;
                                                collision4 = collisions4[n30];
                                                flag22 = collision4 & 8 != 0
                                                    && (!levelMap12.hasColl(i2, n3 + 1) || i2 >= 0 && i2 < levelMap12.wid && n3 - 1 >= 0 && n3 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n3 - 1) * levelMap12.wid] & 512 != 0);
                                            } else {
                                                flag22 = false;
                                            }
                                        } else {
                                            flag22 = false;
                                        }
                                    }
                                    var flag24: Bool;
                                    if (!flag22) {
                                        var levelMap13: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var pickLimit5: Int = cast(pickLimit, Int);
                                        var cellIdx: Int = i2 + n3 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag24 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags> = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            flag24 = fastSpot4 != null
                                                && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                        }
                                    } else {
                                        flag24 = true;
                                    }
                                    if (!flag24) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int = n25 - absDiff3;
                                    n25 = diff;
                                    if (diff < 0) {
                                        n3 += n26;
                                        n25 += diff2;
                                    }
                                }
                            }
                            flag13 = flag19;
                        }
                    } else {
                        var n33: Int = cx;
                        var n34: Int = n6;
                        var n35: Int = cx2;
                        var n36: Int = n8;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(cx, n6) && isPositionEmptyWithoutOneWay(cx2, n8)) {
                            var diff: Int = n8 - n6;
                            var dx: Int = cx2 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var flag25: Bool = absDiff > absDx;
                            if (flag25) {
                                n33 = n6;
                                n34 = cx;
                                n35 = n8;
                                n36 = cx2;
                            }
                            if (n35 < n33) {
                                var n41: Int = n33;
                                n33 = n35;
                                n35 = n41;
                                var n42: Int = n34;
                                n34 = n36;
                                n36 = n42;
                            }
                            var diff2: Int = n35 - n33;
                            var diff3: Int = n36 - n34;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n47: Int = Math.floor(diff2 / 2.0);
                            var n48: Int = n34;
                            var n49: Int = (n34 < n36 ? 1 : -1);
                            var flag26: Bool = true;
                            if (flag25) {
                                for (i3 in n33...n35 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(n48, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag26 = false;
                                        break;
                                    }
                                    var diff: Int = n47 - absDiff3;
                                    n47 = diff;
                                    if (diff < 0) {
                                        n48 += n49;
                                        n47 += diff2;
                                    }
                                }
                            } else {
                                for (i4 in n33...n35 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(i4, n48);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag26 = false;
                                        break;
                                    }
                                    var diff: Int = n47 - absDiff3;
                                    n47 = diff;
                                    if (diff < 0) {
                                        n48 += n49;
                                        n47 += diff2;
                                    }
                                }
                            }
                            flag13 = flag26;
                        } else {
                            flag13 = false;
                        }
                    }
                }
            } else {
                flag13 = false;
            }
            if (flag13) {
                if (e.affects[8].length <= 0) {
                    if (e.affects[15].length <= 0) {
                        continue;
                    }
                }
                super.set_cycle(this.skills.length - 1);
            }
        }
    }

    public override function incrementCycle(): Void {
        var cycle: Float = super.get_cycle();
        var value: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (cycle >= value) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (super.canHit(e, null)) {
                this.hitFromWeapon(e);
                anyHit = true;
            }
        }
        var value6: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (value6 == super.get_cycle()) {
            this.owner.tryToKickGrenades(this.areas != null ? this.areas[super.get_cycle()] : null, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(this.itemInf.props.speed, Float), this.owner.getRelevantTierFor(this.item), null, function():Void {
                this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_bumphield_block, null, null, null);
            });
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var shouldCrit: Bool = (!super.isLastCycle() ? e.affects[8].length > 0 || e.affects[15].length > 0 : true);
        atk.setTag(2, shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        var value: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (value == super.get_cycle()) {
            var owner2: en.Hero = this.owner;
            e.bump((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(super.get_curSkillInf().props.scale, Float), 0.0, null);
        }
        if (shouldCrit && atk.isSuccess() && Std.is(e, en.Mob)) {
            if ((e.life <= 0 || e.destroyed) && this.item.hasAffix("GraphicViolence")) {
                if ((cast e : en.Mob).disableDeathSplatter == false) {
                    var i: Int = 0;
                    var rand: Int = 2 + Std.random(3);
                    while (i < rand) {
                        i++;
                        Splatter.singleHeavy(e);
                    }
                    Splatter.explosion(e);
                }
                this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.legRadius, 4849664, 0.9);
                for (mob in this.owner._level.getEntities(en.Mob)) {
                    var owner3: en.Hero = this.owner;
                    var dist: Float;
                    if (owner3 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (owner3 == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float = mob.cx + mob.xr - (owner3.cx + owner3.xr);
                            var mobCenterY: Float = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei);
                            distSq = dx * dx + mobCenterY * mobCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist < this.legRadius && mob.canBeHitBy(this.owner) && this.owner._team != mob._team) {
                        mob.setAffectS(8, this.legStun);
                    }
                }
            }
            if ((cast e : en.Mob).disableDeathSplatter == false) {
                Splatter.singleHeavy(e);
                Splatter.explosion(e);
            }
        }
    }
}
