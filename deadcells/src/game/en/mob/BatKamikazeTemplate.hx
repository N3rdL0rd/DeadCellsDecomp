// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
class BatKamikazeTemplate extends en.mob.Bat {
    public static function explode(source: Entity, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        var e: tool.Team.TeamIterator;
        if (source._team == null) {
            e = null;
        } else {
            var var74: tool.Team = source._team;
            e = var74.opponentsIterator.reset(var74);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var9: Float;
            if (e1 == null) {
                var9 = 99999.0;
            } else {
                var var77: Float;
                if (e1 == null) {
                    var77 = 99999.0;
                } else {
                    var sourceCx2: Int;
                    sourceCx2 = source.cx;
                    var sourceCx: Float;
                    sourceCx = source.cx;
                    var sourceXr: Float;
                    sourceXr = source.xr;
                    var var79: Float;
                    var79 = sourceCx + source.xr;
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var e1Xr: Float;
                    e1Xr = e1.xr;
                    var var83: Float;
                    var83 = var79 - (e1Cx2 + e1.xr);
                    var sourceCy: Int;
                    sourceCy = source.cy;
                    var sourceCy2: Float;
                    sourceCy2 = source.cy;
                    var sourceYr: Float;
                    sourceYr = source.yr;
                    var var87: Float;
                    var87 = sourceCy2 + source.yr;
                    var sourceHei: Float;
                    sourceHei = source.hei;
                    var var89: Float;
                    var89 = var87 - 0.020833333333333332 * source.hei;
                    var e1Cy2: Int;
                    e1Cy2 = e1.cy;
                    var e1Cy3: Float;
                    e1Cy3 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var var93: Float;
                    var93 = e1Cy3 + e1.yr;
                    var e1Hei: Float;
                    e1Hei = e1.hei;
                    var var96: Float;
                    var96 = var89 - (var93 - 0.020833333333333332 * e1.hei);
                    var77 = var83 * var83 + var96 * var96;
                }
                var9 = Math.sqrt(var77);
            }
            var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = inf.props;
            var var129: Bool;
            if (cast(inf.props.distance, Float) >= var9) {
                var var27: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var27 = false;
                } else {
                    var var24: LevelMap;
                    if (source._level == null) {
                        var24 = null;
                    } else {
                        var24 = source._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var24.wid && e1Cy >= 0 && e1Cy < var24.hei) {
                        var wid2: Int;
                        wid2 = var24.wid;
                        var27 = var24.collisions[e1Cx3 + e1Cy * var24.wid] & 1 != 0;
                    } else {
                        var27 = true;
                    }
                }
                if (var27) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var119: Int;
                    var119 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var129 = source.sightCheckCase(var119, e1.cy, false, null) || source.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var sourceCx3: Int;
                    sourceCx3 = source.cx;
                    var sourceCx4: Float;
                    sourceCx4 = source.cx;
                    var sourceXr2: Float;
                    sourceXr2 = source.xr;
                    var var138: Int;
                    var138 = Std.int((sourceCx4 + source.xr) * 24.0 / 24.0);
                    var sourceCy3: Int;
                    sourceCy3 = source.cy;
                    var sourceCy4: Float;
                    sourceCy4 = source.cy;
                    var sourceYr2: Float;
                    sourceYr2 = source.yr;
                    var var144: Float;
                    var144 = (sourceCy4 + source.yr) * 24.0;
                    var sourceHei2: Float;
                    sourceHei2 = source.hei;
                    var var151: Int;
                    var151 = Std.int((var144 - source.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var160: Int;
                    var160 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var166: Float;
                    var166 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var173: Int;
                    var173 = Std.int((var166 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var174: Int;
                        var174 = var138;
                        var var37: Int;
                        var37 = var151;
                        var var38: Int;
                        var38 = var160;
                        var var39: Int;
                        var39 = var173;
                        var var176: LevelMap;
                        if (source._level == null) {
                            var176 = null;
                        } else {
                            var176 = source._level.map;
                        }
                        var var30: LevelMap;
                        var var45: Bool;
                        if (var138 >= 0 && var138 < var176.wid && var151 >= 0 && var151 < var176.hei) {
                            var var195: Bool;
                            if (var138 >= 0 && var138 < var176.wid && var151 >= 0 && var151 < var176.hei) {
                                var wid3: Int;
                                wid3 = var176.wid;
                                var195 = var176.collisions[var138 + var151 * var176.wid] & 1 != 0;
                            } else {
                                var195 = true;
                            }
                            if (var195) {
                                var wid5: Int;
                                wid5 = var176.wid;
                                if (var176.collisions[var138 + var151 * var176.wid] & 4 == 0) {
                                    if (false) {
                                        if (source._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = source._level.map;
                                        }
                                        if (var138 >= 0 && var138 < var30.wid && var151 >= 0 && var151 < var30.hei) {
                                            if (var30.collisions[var138 + var151 * var30.wid] & 8 != 0) {
                                                if (var138 < 0 || var138 >= var30.wid || var151 + 1 < 0 || var151 + 1 >= var30.hei || var30.collisions[var138 + (var151 + 1) * var30.wid] & 1 != 0) {
                                                    var45 = var138 >= 0 && var138 < var30.wid && var151 - 1 >= 0 && var151 - 1 < var30.hei && var30.collisions[var138 + (var151 - 1) * var30.wid] & 512 != 0;
                                                } else {
                                                    var45 = true;
                                                }
                                            } else {
                                                var45 = false;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = true;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (source._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = source._level.map;
                                }
                                if (var138 >= 0 && var138 < var30.wid && var151 >= 0 && var151 < var30.hei) {
                                    if (var30.collisions[var138 + var151 * var30.wid] & 8 != 0) {
                                        if (var138 < 0 || var138 >= var30.wid || var151 + 1 < 0 || var151 + 1 >= var30.hei || var30.collisions[var138 + (var151 + 1) * var30.wid] & 1 != 0) {
                                            var45 = var138 >= 0 && var138 < var30.wid && var151 - 1 >= 0 && var151 - 1 < var30.hei && var30.collisions[var138 + (var151 - 1) * var30.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        var var48: Bool;
                        if (!var45) {
                            var var262: LevelMap;
                            if (source._level == null) {
                                var262 = null;
                            } else {
                                var262 = source._level.map;
                            }
                            var var264: Int;
                            var264 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var262.wid;
                            var var267: Int;
                            var267 = var138 + var151 * var262.wid;
                            if (var267 >= var262.fastSpots.length) {
                                var48 = false;
                            } else {
                                var var49: SpotFlags;
                                var49 = var262.fastSpots[var267];
                                if (var49 != null) {
                                    var var272: Int;
                                    if (var264 > 31) {
                                        var272 = var49.high;
                                    } else {
                                        var272 = var49.low;
                                    }
                                    var48 = var272 & 1 << var264 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var var388: Bool;
                        if (var48) {
                            var var278: LevelMap;
                            if (source._level == null) {
                                var278 = null;
                            } else {
                                var278 = source._level.map;
                            }
                            var var43: LevelMap;
                            var var52: Bool;
                            if (var160 >= 0 && var160 < var278.wid && var173 >= 0 && var173 < var278.hei) {
                                var var300: Bool;
                                if (var160 >= 0 && var160 < var278.wid && var173 >= 0 && var173 < var278.hei) {
                                    var wid7: Int;
                                    wid7 = var278.wid;
                                    var300 = var278.collisions[var160 + var173 * var278.wid] & 1 != 0;
                                } else {
                                    var300 = true;
                                }
                                if (var300) {
                                    var wid8: Int;
                                    wid8 = var278.wid;
                                    if (var278.collisions[var160 + var173 * var278.wid] & 4 == 0) {
                                        if (false) {
                                            if (source._level == null) {
                                                var43 = null;
                                            } else {
                                                var43 = source._level.map;
                                            }
                                            if (var160 >= 0 && var160 < var43.wid && var173 >= 0 && var173 < var43.hei) {
                                                if (var43.collisions[var160 + var173 * var43.wid] & 8 != 0) {
                                                    if (var160 < 0 || var160 >= var43.wid || var173 + 1 < 0 || var173 + 1 >= var43.hei || var43.collisions[var160 + (var173 + 1) * var43.wid] & 1 != 0) {
                                                        var52 = var160 >= 0 && var160 < var43.wid && var173 - 1 >= 0 && var173 - 1 < var43.hei && var43.collisions[var160 + (var173 - 1) * var43.wid] & 512 != 0;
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
                                    var52 = true;
                                }
                            } else {
                                if (false) {
                                    if (source._level == null) {
                                        var43 = null;
                                    } else {
                                        var43 = source._level.map;
                                    }
                                    if (var160 >= 0 && var160 < var43.wid && var173 >= 0 && var173 < var43.hei) {
                                        if (var43.collisions[var160 + var173 * var43.wid] & 8 != 0) {
                                            if (var160 < 0 || var160 >= var43.wid || var173 + 1 < 0 || var173 + 1 >= var43.hei || var43.collisions[var160 + (var173 + 1) * var43.wid] & 1 != 0) {
                                                var52 = var160 >= 0 && var160 < var43.wid && var173 - 1 >= 0 && var173 - 1 < var43.hei && var43.collisions[var160 + (var173 - 1) * var43.wid] & 512 != 0;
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
                                var var369: LevelMap;
                                if (source._level == null) {
                                    var369 = null;
                                } else {
                                    var369 = source._level.map;
                                }
                                var var371: Int;
                                var371 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var369.wid;
                                var var374: Int;
                                var374 = var160 + var173 * var369.wid;
                                if (var374 >= var369.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    var var379: SpotFlags;
                                    var379 = var369.fastSpots[var374];
                                    if (var379 != null) {
                                        var var383: Int;
                                        if (var371 > 31) {
                                            var383 = var379.high;
                                        } else {
                                            var383 = var379.low;
                                        }
                                        var53 = var383 & 1 << var371 != 0;
                                    } else {
                                        var53 = false;
                                    }
                                }
                            } else {
                                var53 = true;
                            }
                            var388 = !var53;
                        } else {
                            var388 = true;
                        }
                        if (var388) {
                            var129 = false;
                        } else {
                            var var391: Int;
                            var391 = var173 - var151;
                            var var392: Int;
                            var392 = var160 - var138;
                            var var394: Int;
                            var394 = (var391 < 0 ? -var391 : var391);
                            var var396: Int;
                            var396 = (var392 < 0 ? -var392 : var392);
                            var var397: Bool;
                            var397 = var394 > var396;
                            if (var394 > var396) {
                                var174 = var151;
                                var37 = var138;
                                var38 = var173;
                                var39 = var160;
                            }
                            if (var38 < var174) {
                                var var398: Int;
                                var398 = var174;
                                var174 = var38;
                                var38 = var398;
                                var var399: Int;
                                var399 = var37;
                                var37 = var39;
                                var39 = var399;
                            }
                            var var400: Int;
                            var400 = var38 - var174;
                            var var401: Int;
                            var401 = var39 - var37;
                            var var403: Int;
                            var403 = Math.floor((var39 - var37 < 0 ? -var401 : var401));
                            var var407: Int;
                            var407 = Math.floor(var400 / 2.0);
                            var var57: Int;
                            var57 = var37;
                            var var58: Int;
                            var58 = (var37 < var39 ? 1 : -1);
                            var var408: Bool;
                            var408 = true;
                            if (var397) {
                                var var60: Int;
                                var60 = var38 + 1;
                                for (var409 in var174...var60) {
                                    var var411: LevelMap;
                                    if (source._level == null) {
                                        var411 = null;
                                    } else {
                                        var411 = source._level.map;
                                    }
                                    var var444: LevelMap;
                                    var var66: Bool;
                                    if (var57 >= 0 && var57 < var411.wid && var409 >= 0 && var409 < var411.hei) {
                                        var var430: Bool;
                                        if (var57 >= 0 && var57 < var411.wid && var409 >= 0 && var409 < var411.hei) {
                                            var wid4: Int;
                                            wid4 = var411.wid;
                                            var430 = var411.collisions[var57 + var409 * var411.wid] & 1 != 0;
                                        } else {
                                            var430 = true;
                                        }
                                        if (var430) {
                                            var wid10: Int;
                                            wid10 = var411.wid;
                                            if (var411.collisions[var57 + var409 * var411.wid] & 4 == 0) {
                                                if (false) {
                                                    if (source._level == null) {
                                                        var444 = null;
                                                    } else {
                                                        var444 = source._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var444.wid && var409 >= 0 && var409 < var444.hei) {
                                                        if (var444.collisions[var57 + var409 * var444.wid] & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var444.wid || var409 + 1 < 0 || var409 + 1 >= var444.hei || var444.collisions[var57 + (var409 + 1) * var444.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var444.wid && var409 - 1 >= 0 && var409 - 1 < var444.hei && var444.collisions[var57 + (var409 - 1) * var444.wid] & 512 != 0;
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
                                            if (source._level == null) {
                                                var444 = null;
                                            } else {
                                                var444 = source._level.map;
                                            }
                                            if (var57 >= 0 && var57 < var444.wid && var409 >= 0 && var409 < var444.hei) {
                                                if (var444.collisions[var57 + var409 * var444.wid] & 8 != 0) {
                                                    if (var57 < 0 || var57 >= var444.wid || var409 + 1 < 0 || var409 + 1 >= var444.hei || var444.collisions[var57 + (var409 + 1) * var444.wid] & 1 != 0) {
                                                        var66 = var57 >= 0 && var57 < var444.wid && var409 - 1 >= 0 && var409 - 1 < var444.hei && var444.collisions[var57 + (var409 - 1) * var444.wid] & 512 != 0;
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
                                        var var498: LevelMap;
                                        if (source._level == null) {
                                            var498 = null;
                                        } else {
                                            var498 = source._level.map;
                                        }
                                        var var500: Int;
                                        var500 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var498.wid;
                                        var var503: Int;
                                        var503 = var57 + var409 * var498.wid;
                                        if (var503 >= var498.fastSpots.length) {
                                            var68 = false;
                                        } else {
                                            var var508: SpotFlags;
                                            var508 = var498.fastSpots[var503];
                                            if (var508 != null) {
                                                var var512: Int;
                                                if (var500 > 31) {
                                                    var512 = var508.high;
                                                } else {
                                                    var512 = var508.low;
                                                }
                                                var68 = var512 & 1 << var500 != 0;
                                            } else {
                                                var68 = false;
                                            }
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                    if (!var68) {
                                        var408 = false;
                                        break;
                                    }
                                    var var518: Int;
                                    var518 = var407 - var403;
                                    var407 = var518;
                                    if (var518 < 0) {
                                        var57 += var58;
                                        var407 += var400;
                                    }
                                }
                            } else {
                                var var524: Int;
                                var524 = var38 + 1;
                                for (var525 in var174...var524) {
                                    var var527: LevelMap;
                                    if (source._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = source._level.map;
                                    }
                                    var var563: LevelMap;
                                    var var618: Bool;
                                    if (var525 >= 0 && var525 < var527.wid && var57 >= 0 && var57 < var527.hei) {
                                        var var549: Bool;
                                        if (var525 >= 0 && var525 < var527.wid && var57 >= 0 && var57 < var527.hei) {
                                            var wid12: Int;
                                            wid12 = var527.wid;
                                            var549 = var527.collisions[var525 + var57 * var527.wid] & 1 != 0;
                                        } else {
                                            var549 = true;
                                        }
                                        if (var549) {
                                            var wid13: Int;
                                            wid13 = var527.wid;
                                            if (var527.collisions[var525 + var57 * var527.wid] & 4 == 0) {
                                                if (false) {
                                                    if (source._level == null) {
                                                        var563 = null;
                                                    } else {
                                                        var563 = source._level.map;
                                                    }
                                                    if (var525 >= 0 && var525 < var563.wid && var57 >= 0 && var57 < var563.hei) {
                                                        if (var563.collisions[var525 + var57 * var563.wid] & 8 != 0) {
                                                            if (var525 < 0 || var525 >= var563.wid || var57 + 1 < 0 || var57 + 1 >= var563.hei || var563.collisions[var525 + (var57 + 1) * var563.wid] & 1 != 0) {
                                                                var618 = var525 >= 0 && var525 < var563.wid && var57 - 1 >= 0 && var57 - 1 < var563.hei && var563.collisions[var525 + (var57 - 1) * var563.wid] & 512 != 0;
                                                            } else {
                                                                var618 = true;
                                                            }
                                                        } else {
                                                            var618 = false;
                                                        }
                                                    } else {
                                                        var618 = false;
                                                    }
                                                } else {
                                                    var618 = false;
                                                }
                                            } else {
                                                var618 = true;
                                            }
                                        } else {
                                            var618 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (source._level == null) {
                                                var563 = null;
                                            } else {
                                                var563 = source._level.map;
                                            }
                                            if (var525 >= 0 && var525 < var563.wid && var57 >= 0 && var57 < var563.hei) {
                                                if (var563.collisions[var525 + var57 * var563.wid] & 8 != 0) {
                                                    if (var525 < 0 || var525 >= var563.wid || var57 + 1 < 0 || var57 + 1 >= var563.hei || var563.collisions[var525 + (var57 + 1) * var563.wid] & 1 != 0) {
                                                        var618 = var525 >= 0 && var525 < var563.wid && var57 - 1 >= 0 && var57 - 1 < var563.hei && var563.collisions[var525 + (var57 - 1) * var563.wid] & 512 != 0;
                                                    } else {
                                                        var618 = true;
                                                    }
                                                } else {
                                                    var618 = false;
                                                }
                                            } else {
                                                var618 = false;
                                            }
                                        } else {
                                            var618 = false;
                                        }
                                    }
                                    var var628: Bool;
                                    if (!var618) {
                                        var var620: LevelMap;
                                        if (source._level == null) {
                                            var620 = null;
                                        } else {
                                            var620 = source._level.map;
                                        }
                                        var var622: Int;
                                        var622 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var620.wid;
                                        var var625: Int;
                                        var625 = var525 + var57 * var620.wid;
                                        if (var625 >= var620.fastSpots.length) {
                                            var628 = false;
                                        } else {
                                            var var631: SpotFlags;
                                            var631 = var620.fastSpots[var625];
                                            if (var631 != null) {
                                                var var635: Int;
                                                if (var622 > 31) {
                                                    var635 = var631.high;
                                                } else {
                                                    var635 = var631.low;
                                                }
                                                var628 = var635 & 1 << var622 != 0;
                                            } else {
                                                var628 = false;
                                            }
                                        }
                                    } else {
                                        var628 = true;
                                    }
                                    if (!var628) {
                                        var408 = false;
                                        break;
                                    }
                                    var var641: Int;
                                    var641 = var407 - var403;
                                    var407 = var641;
                                    if (var641 < 0) {
                                        var57 += var58;
                                        var407 += var400;
                                    }
                                }
                            }
                            var129 = var408;
                        }
                    } else {
                        var var645: Int;
                        var645 = var138;
                        var var646: Int;
                        var646 = var151;
                        var var647: Int;
                        var647 = var160;
                        var var648: Int;
                        var648 = var173;
                        var var69: ((Int, Int) -> Bool);
                        if (false) {
                            var69 = source.isPositionEmptyWithoutOneWay;
                        } else {
                            var69 = source.isPositionEmpty;
                        }
                        if (var69(var138, var151) && var69(var160, var173)) {
                            var var652: Int;
                            var652 = var173 - var151;
                            var var653: Int;
                            var653 = var160 - var138;
                            var var655: Int;
                            var655 = (var652 < 0 ? -var652 : var652);
                            var var657: Int;
                            var657 = (var653 < 0 ? -var653 : var653);
                            var var658: Bool;
                            var658 = var655 > var657;
                            if (var655 > var657) {
                                var645 = var151;
                                var646 = var138;
                                var647 = var173;
                                var648 = var160;
                            }
                            if (var647 < var645) {
                                var var659: Int;
                                var659 = var645;
                                var645 = var647;
                                var647 = var659;
                                var var660: Int;
                                var660 = var646;
                                var646 = var648;
                                var648 = var660;
                            }
                            var var661: Int;
                            var661 = var647 - var645;
                            var var662: Int;
                            var662 = var648 - var646;
                            var var666: Int;
                            var666 = Math.floor((var648 - var646 < 0 ? -var662 : var662));
                            var var670: Int;
                            var670 = Math.floor(var661 / 2.0);
                            var var671: Int;
                            var671 = var646;
                            var var672: Int;
                            var672 = (var646 < var648 ? 1 : -1);
                            var var673: Bool;
                            var673 = true;
                            if (var658) {
                                var var676: Int;
                                var676 = var647 + 1;
                                for (var677 in var645...var676) {
                                    if (!var69(var671, var677)) {
                                        var673 = false;
                                        break;
                                    }
                                    var var680: Int;
                                    var680 = var670 - var666;
                                    var670 = var680;
                                    if (var680 < 0) {
                                        var671 += var672;
                                        var670 += var661;
                                    }
                                }
                            } else {
                                var var686: Int;
                                var686 = var647 + 1;
                                for (var687 in var645...var686) {
                                    if (!var69(var687, var671)) {
                                        var673 = false;
                                        break;
                                    }
                                    var var690: Int;
                                    var690 = var670 - var666;
                                    var670 = var690;
                                    if (var690 < 0) {
                                        var671 += var672;
                                        var670 += var661;
                                    }
                                }
                            }
                            var129 = var673;
                        } else {
                            var129 = false;
                        }
                    }
                }
            } else {
                var129 = false;
            }
            if (var129) {
                var infPower: Dynamic = inf.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(source, inf.power, null);
                a.addTag(9);
                tool.atk.AttackUtils.hit(a, e1);
                var var698: Int;
                if (e1 == null) {
                    var698 = source.dir;
                } else {
                    var sourceCx5: Int;
                    sourceCx5 = source.cx;
                    var sourceCx6: Float;
                    sourceCx6 = source.cx;
                    var sourceXr3: Float;
                    sourceXr3 = source.xr;
                    var var702: Float;
                    var702 = sourceCx6 + source.xr;
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var698 = ((e1Cx8 + e1.xr) * 24.0 < var702 * 24.0 ? -1 : 1);
                }
                var var717: Float = var698 * (0.5 + Math.random() * 0.19999999999999996);
                var sourceCy5: Int = source.cy;
                var sourceCy6: Float = source.cy;
                var sourceYr3: Float = source.yr;
                var var723: Float = (sourceCy6 + source.yr) * 24.0;
                var sourceHei3: Float = source.hei;
                var var727: Float = var723 - source.hei * 0.5;
                var e1Cy7: Int = e1.cy;
                var e1Cy8: Float = e1.cy;
                var e1Yr3: Float = e1.yr;
                var var731: Float = e1Cy8 + e1.yr;
                var e1Hei3: Float = e1.hei;
                var var738: Int = (var727 < var731 * 24.0 - e1.hei * 0.5 ? 1 : -1);
                var var739: Float = var738;
                var random2: Float = Math.random();
                e1.bump(var717, var739 * (0.2 + random2 * 0.09999999999999998), null);
                if (a.isSuccess()) {
                    e1.setAffectS(8, 1.0);
                }
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatKamikazeTemplate);
    public var offAng: Float;
    public var offAngDir: Int;
    public var offDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.offAng = 0.0;
        this.offAngDir = 0;
        this.offDist = 0.0;
        super.disableRepellingForS(99999.0, true);
    }

    public static var __eclids: Array<Int> = [12619, 7586, 32068, 38538];

    public function get_tx(): Float {
        var var12: Float;
        var var13: Int;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var aTarget2: Entity = this.aTarget;
            var12 = (aTarget3.cx + aTarget3.xr) * 24.0;
            if (aTarget2 == null) {
                var13 = this.dir;
            } else {
                var13 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return (this.cx + this.xr) * 24.0;
        }
        return var12 - var13 * 45;
    }

    public function get_ty(): Float {
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            return (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - 15.0;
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
            return !this.cd.fastCheck.exists(2126512128);
        }
        return false;
    }

    public override function wakeUp(): Void {
        var var13: Float;
        var var28: Float;
        var var35: Float;
        var var48: Float;
        var var21: Bool;
        var eCd: tool.Cooldown;
        var var65: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.wakeUp();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12619) : Array<en.mob.BatKamikazeTemplate>)) {
            if (e != this && !e.awake) {
                if (e == null) {
                    var13 = 99999.0;
                } else {
                    if (e == null) {
                        var28 = 99999.0;
                    } else {
                        var35 = this.cx + this.xr - (e.cx + e.xr);
                        var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var28 = var35 * var35 + var48 * var48;
                    }
                    var13 = Math.sqrt(var28);
                }
                var21 = var13 <= 4.0;
            } else {
                var21 = false;
            }
            if (var21) {
                eCd = e.cd;
                var65 = Math.ffloor((0.7 + Math.random() * 0.20000000000000007) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(2126512128);
                if (get2 != null && var65 < get2.frames && false) {
                    continue;
                }
                if (var65 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var65;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2126512128, var65);
                        eCd.fastCheck.set(2126512128, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        this.offAng += 0.25 * this.offAngDir;
        if (!this.cd.fastCheck.exists(2122317824)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2122317824, (1.0 + Math.random() * 0.5) * this.cd.baseFps, false);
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
        if (!this.awake && !this.cd._hasSetF(2124414976, 0.1 * this.cd.baseFps, false)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12619) : Array<en.mob.BatKamikazeTemplate>)) {
                var var113: Bool;
                if (e != this && e.life > 0 && !e.destroyed && !e.awake) {
                    var var75: Float;
                    if (e == null) {
                        var75 = 99999.0;
                    } else {
                        var var81: Float;
                        var81 = (this.cx + this.xr) * 24.0;
                        var var90: Float;
                        var90 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var var96: Float;
                        var96 = (e.cx + e.xr) * 24.0;
                        var var104: Float;
                        var104 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var75 = Math.sqrt((var81 - var96) * (var81 - var96) + (var90 - var104) * (var90 - var104));
                    }
                    var113 = var75 <= 6.0;
                } else {
                    var113 = false;
                }
                if (var113) {
                    var a: Float;
                    if (e == null) {
                        a = 0.0;
                    } else {
                        a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    }
                    var var26: LevelMap;
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    var var152: Int;
                    var152 = this.cx - 1;
                    var cy2: Int;
                    cy2 = this.cy;
                    if (!(var152 < 0 || var152 >= var26.wid || cy2 < 0 || cy2 >= var26.hei || var26.collisions[var152 + cy2 * var26.wid] & 1 != 0)) {
                        this.dx -= Math.cos(a) * 0.1;
                    }
                    var var29: LevelMap;
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    var var175: Int;
                    var175 = e.cx + 1;
                    var eCy: Int;
                    eCy = e.cy;
                    if (!(var175 < 0 || var175 >= var29.wid || eCy < 0 || eCy >= var29.hei || var29.collisions[var175 + eCy * var29.wid] & 1 != 0)) {
                        e.dx += Math.cos(a) * 0.1;
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.BatKamikazeTemplate.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var offAng2: Float = this.offAng;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), offAng2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, offAng2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var offAngDir2: Int = this.offAngDir;
        if (offAngDir2 >= 0 && offAngDir2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = offAngDir2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), offAngDir2);
            @:privateAccess out5.pos += 4;
        }
        var offDist2: Float = this.offDist;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), offDist2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, offDist2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("offAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offAngDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.BatKamikazeTemplate.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offAng = float;
        var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offAngDir = var15;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offDist = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatKamikazeTemplate.__eclids;
    }
}
