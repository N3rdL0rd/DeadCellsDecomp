// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
class BatKamikazeTemplate extends en.mob.Bat {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatKamikazeTemplate);
    public static var __eclids: Array<Int> = [12619, 7586, 32068, 38538];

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

    public static function explode(source: Entity, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        var e: tool.Team.TeamIterator;
        var var9: Float;
        var var77: Float;
        var sourceCx2: Int;
        var sourceCx: Float;
        var sourceXr: Float;
        var var79: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var83: Float;
        var sourceCy: Int;
        var sourceCy2: Float;
        var sourceYr: Float;
        var var87: Float;
        var sourceHei: Float;
        var var89: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr: Float;
        var var93: Float;
        var e1Hei: Float;
        var var96: Float;
        var var27: Bool;
        var var24: LevelMap;
        var e1Cx3: Int;
        var e1Cy: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var119: Int;
        var e1Cy4: Int;
        var var129: Bool;
        var sourceCx3: Int;
        var sourceCx4: Float;
        var sourceXr2: Float;
        var var138: Int;
        var sourceCy3: Int;
        var sourceCy4: Float;
        var sourceYr2: Float;
        var var144: Float;
        var sourceHei2: Float;
        var var151: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var160: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var166: Float;
        var e1Hei2: Float;
        var var173: Int;
        var var174: Int;
        var var37: Int;
        var var38: Int;
        var var39: Int;
        var var176: LevelMap;
        var wid3: Int;
        var var195: Bool;
        var wid5: Int;
        var var30: LevelMap;
        var var45: Bool;
        var var262: LevelMap;
        var var264: Int;
        var wid6: Int;
        var var267: Int;
        var var48: Bool;
        var var49: SpotFlags;
        var var272: Int;
        var var278: LevelMap;
        var wid7: Int;
        var var300: Bool;
        var wid8: Int;
        var var43: LevelMap;
        var var52: Bool;
        var var369: LevelMap;
        var var371: Int;
        var wid9: Int;
        var var374: Int;
        var var53: Bool;
        var var379: SpotFlags;
        var var383: Int;
        var var388: Bool;
        var var391: Int;
        var var392: Int;
        var var394: Int;
        var var396: Int;
        var var397: Bool;
        var var398: Int;
        var var399: Int;
        var var400: Int;
        var var401: Int;
        var var403: Int;
        var var407: Int;
        var var57: Int;
        var var58: Int;
        var var408: Bool;
        var var60: Int;
        var var411: LevelMap;
        var wid4: Int;
        var var430: Bool;
        var wid10: Int;
        var var444: LevelMap;
        var var66: Bool;
        var var498: LevelMap;
        var var500: Int;
        var wid11: Int;
        var var503: Int;
        var var68: Bool;
        var var508: SpotFlags;
        var var512: Int;
        var var518: Int;
        var var524: Int;
        var var527: LevelMap;
        var wid12: Int;
        var var549: Bool;
        var wid13: Int;
        var var563: LevelMap;
        var var618: Bool;
        var var620: LevelMap;
        var var622: Int;
        var wid14: Int;
        var var625: Int;
        var var628: Bool;
        var var631: SpotFlags;
        var var635: Int;
        var var641: Int;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var69: ((Int, Int) -> Bool);
        var var652: Int;
        var var653: Int;
        var var655: Int;
        var var657: Int;
        var var658: Bool;
        var var659: Int;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var666: Int;
        var var670: Int;
        var var671: Int;
        var var672: Int;
        var var673: Bool;
        var var676: Int;
        var var680: Int;
        var var686: Int;
        var var690: Int;
        var var698: Int;
        var sourceCx5: Int;
        var sourceCx6: Float;
        var sourceXr3: Float;
        var var702: Float;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr3: Float;
        if (source._team == null) {
            e = null;
        } else {
            var var74: tool.Team = source._team;
            e = var74.opponentsIterator.reset(var74);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1 == null) {
                var9 = 99999.0;
            } else {
                if (e1 == null) {
                    var77 = 99999.0;
                } else {
                    sourceCx2 = source.cx;
                    sourceCx = source.cx;
                    sourceXr = source.xr;
                    var79 = sourceCx + source.xr;
                    e1Cx = e1.cx;
                    e1Cx2 = e1.cx;
                    e1Xr = e1.xr;
                    var83 = var79 - (e1Cx2 + e1.xr);
                    sourceCy = source.cy;
                    sourceCy2 = source.cy;
                    sourceYr = source.yr;
                    var87 = sourceCy2 + source.yr;
                    sourceHei = source.hei;
                    var89 = var87 - 0.020833333333333332 * source.hei;
                    e1Cy2 = e1.cy;
                    e1Cy3 = e1.cy;
                    e1Yr = e1.yr;
                    var93 = e1Cy3 + e1.yr;
                    e1Hei = e1.hei;
                    var96 = var89 - (var93 - 0.020833333333333332 * e1.hei);
                    var77 = var83 * var83 + var96 * var96;
                }
                var9 = Math.sqrt(var77);
            }
            var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = inf.props;
            if (cast(inf.props.distance, Float) >= var9) {
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var27 = false;
                } else {
                    if (source._level == null) {
                        var24 = null;
                    } else {
                        var24 = source._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var24.wid && e1Cy >= 0 && e1Cy < var24.hei) {
                        wid2 = var24.wid;
                        var27 = var24.collisions[e1Cx3 + e1Cy * var24.wid] & 1 != 0;
                    } else {
                        var27 = true;
                    }
                }
                if (var27) {
                    e1Cx4 = e1.cx;
                    var119 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var129 = source.sightCheckCase(var119, e1.cy, false, null) || source.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    sourceCx3 = source.cx;
                    sourceCx4 = source.cx;
                    sourceXr2 = source.xr;
                    var138 = Std.int((sourceCx4 + source.xr) * 24.0 / 24.0);
                    sourceCy3 = source.cy;
                    sourceCy4 = source.cy;
                    sourceYr2 = source.yr;
                    var144 = (sourceCy4 + source.yr) * 24.0;
                    sourceHei2 = source.hei;
                    var151 = Std.int((var144 - source.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var160 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var166 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var173 = Std.int((var166 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var174 = var138;
                        var37 = var151;
                        var38 = var160;
                        var39 = var173;
                        if (source._level == null) {
                            var176 = null;
                        } else {
                            var176 = source._level.map;
                        }
                        if (var138 >= 0 && var138 < var176.wid && var151 >= 0 && var151 < var176.hei) {
                            if (var138 >= 0 && var138 < var176.wid && var151 >= 0 && var151 < var176.hei) {
                                wid3 = var176.wid;
                                var195 = var176.collisions[var138 + var151 * var176.wid] & 1 != 0;
                            } else {
                                var195 = true;
                            }
                            if (var195) {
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
                        if (!var45) {
                            if (source._level == null) {
                                var262 = null;
                            } else {
                                var262 = source._level.map;
                            }
                            var264 = cast(null, Int);
                            wid6 = var262.wid;
                            var267 = var138 + var151 * var262.wid;
                            if (var267 >= var262.fastSpots.length) {
                                var48 = false;
                            } else {
                                var49 = var262.fastSpots[var267];
                                if (var49 != null) {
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
                        if (var48) {
                            if (source._level == null) {
                                var278 = null;
                            } else {
                                var278 = source._level.map;
                            }
                            if (var160 >= 0 && var160 < var278.wid && var173 >= 0 && var173 < var278.hei) {
                                if (var160 >= 0 && var160 < var278.wid && var173 >= 0 && var173 < var278.hei) {
                                    wid7 = var278.wid;
                                    var300 = var278.collisions[var160 + var173 * var278.wid] & 1 != 0;
                                } else {
                                    var300 = true;
                                }
                                if (var300) {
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
                            if (!var52) {
                                if (source._level == null) {
                                    var369 = null;
                                } else {
                                    var369 = source._level.map;
                                }
                                var371 = cast(null, Int);
                                wid9 = var369.wid;
                                var374 = var160 + var173 * var369.wid;
                                if (var374 >= var369.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    var379 = var369.fastSpots[var374];
                                    if (var379 != null) {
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
                            var391 = var173 - var151;
                            var392 = var160 - var138;
                            var394 = (var391 < 0 ? -var391 : var391);
                            var396 = (var392 < 0 ? -var392 : var392);
                            var397 = var394 > var396;
                            if (var394 > var396) {
                                var174 = var151;
                                var37 = var138;
                                var38 = var173;
                                var39 = var160;
                            }
                            if (var38 < var174) {
                                var398 = var174;
                                var174 = var38;
                                var38 = var398;
                                var399 = var37;
                                var37 = var39;
                                var39 = var399;
                            }
                            var400 = var38 - var174;
                            var401 = var39 - var37;
                            var403 = Math.floor((var39 - var37 < 0 ? -var401 : var401));
                            var407 = Math.floor(var400 / 2.0);
                            var57 = var37;
                            var58 = (var37 < var39 ? 1 : -1);
                            var408 = true;
                            if (var397) {
                                var60 = var38 + 1;
                                for (var409 in var174...var60) {
                                    if (source._level == null) {
                                        var411 = null;
                                    } else {
                                        var411 = source._level.map;
                                    }
                                    if (var57 >= 0 && var57 < var411.wid && var409 >= 0 && var409 < var411.hei) {
                                        if (var57 >= 0 && var57 < var411.wid && var409 >= 0 && var409 < var411.hei) {
                                            wid4 = var411.wid;
                                            var430 = var411.collisions[var57 + var409 * var411.wid] & 1 != 0;
                                        } else {
                                            var430 = true;
                                        }
                                        if (var430) {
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
                                    if (!var66) {
                                        if (source._level == null) {
                                            var498 = null;
                                        } else {
                                            var498 = source._level.map;
                                        }
                                        var500 = cast(null, Int);
                                        wid11 = var498.wid;
                                        var503 = var57 + var409 * var498.wid;
                                        if (var503 >= var498.fastSpots.length) {
                                            var68 = false;
                                        } else {
                                            var508 = var498.fastSpots[var503];
                                            if (var508 != null) {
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
                                    var518 = var407 - var403;
                                    var407 = var518;
                                    if (var518 < 0) {
                                        var57 += var58;
                                        var407 += var400;
                                    }
                                }
                            } else {
                                var524 = var38 + 1;
                                for (var525 in var174...var524) {
                                    if (source._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = source._level.map;
                                    }
                                    if (var525 >= 0 && var525 < var527.wid && var57 >= 0 && var57 < var527.hei) {
                                        if (var525 >= 0 && var525 < var527.wid && var57 >= 0 && var57 < var527.hei) {
                                            wid12 = var527.wid;
                                            var549 = var527.collisions[var525 + var57 * var527.wid] & 1 != 0;
                                        } else {
                                            var549 = true;
                                        }
                                        if (var549) {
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
                                    if (!var618) {
                                        if (source._level == null) {
                                            var620 = null;
                                        } else {
                                            var620 = source._level.map;
                                        }
                                        var622 = cast(null, Int);
                                        wid14 = var620.wid;
                                        var625 = var525 + var57 * var620.wid;
                                        if (var625 >= var620.fastSpots.length) {
                                            var628 = false;
                                        } else {
                                            var631 = var620.fastSpots[var625];
                                            if (var631 != null) {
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
                        var645 = var138;
                        var646 = var151;
                        var647 = var160;
                        var648 = var173;
                        if (false) {
                            var69 = source.isPositionEmptyWithoutOneWay;
                        } else {
                            var69 = source.isPositionEmpty;
                        }
                        if (var69(var138, var151) && var69(var160, var173)) {
                            var652 = var173 - var151;
                            var653 = var160 - var138;
                            var655 = (var652 < 0 ? -var652 : var652);
                            var657 = (var653 < 0 ? -var653 : var653);
                            var658 = var655 > var657;
                            if (var655 > var657) {
                                var645 = var151;
                                var646 = var138;
                                var647 = var173;
                                var648 = var160;
                            }
                            if (var647 < var645) {
                                var659 = var645;
                                var645 = var647;
                                var647 = var659;
                                var660 = var646;
                                var646 = var648;
                                var648 = var660;
                            }
                            var661 = var647 - var645;
                            var662 = var648 - var646;
                            var666 = Math.floor((var648 - var646 < 0 ? -var662 : var662));
                            var670 = Math.floor(var661 / 2.0);
                            var671 = var646;
                            var672 = (var646 < var648 ? 1 : -1);
                            var673 = true;
                            if (var658) {
                                var676 = var647 + 1;
                                for (var677 in var645...var676) {
                                    if (!var69(var671, var677)) {
                                        var673 = false;
                                        break;
                                    }
                                    var680 = var670 - var666;
                                    var670 = var680;
                                    if (var680 < 0) {
                                        var671 += var672;
                                        var670 += var661;
                                    }
                                }
                            } else {
                                var686 = var647 + 1;
                                for (var687 in var645...var686) {
                                    if (!var69(var687, var671)) {
                                        var673 = false;
                                        break;
                                    }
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
                if (e1 == null) {
                    var698 = source.dir;
                } else {
                    sourceCx5 = source.cx;
                    sourceCx6 = source.cx;
                    sourceXr3 = source.xr;
                    var702 = sourceCx6 + source.xr;
                    e1Cx7 = e1.cx;
                    e1Cx8 = e1.cx;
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
                    e1.setAffectS(8, 1.0, 0.0, null);
                }
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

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
        var cdInst: tool.Cooldown.CdInst;
        this.offAng += 0.25 * this.offAngDir;
        if (!this.cd.fastCheck.exists(2122317824)) {
            var cd2: tool.Cooldown = this.cd;
            var var33: Float = Math.ffloor((1.0 + Math.random() * 0.5) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2122317824);
            if (get2 == null || var33 >= get2.frames || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2122317824, var33);
                        cd2.fastCheck.set(2122317824, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.offAngDir = Std.random(2) * 2 - 1;
        }
        if (this.aTarget != null && this.awake) {
            this.move.gotoPixel(this.get_tx(), this.get_ty());
            this.dx += Math.cos(this.offAng) * 0.008;
            this.dy += Math.sin(this.offAng) * 0.008;
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var62: Bool;
        var var75: Float;
        var var81: Float;
        var var90: Float;
        var var96: Float;
        var var104: Float;
        var var113: Bool;
        var a: Float;
        var var26: LevelMap;
        var var152: Int;
        var cy2: Int;
        var var29: LevelMap;
        var var175: Int;
        var eCy: Int;
        super.fixedUpdate();
        if (!this.awake) {
            this.dx *= 0.5;
            this.dy *= 0.5;
        }
        if (!this.awake) {
            var cd2: tool.Cooldown = this.cd;
            var var42: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(2124414976)) {
                var9 = true;
            } else {
                var46 = Math.ffloor(var42 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2124414976);
                if (get2 == null || var46 >= get2.frames || !false) {
                    if (var46 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2124414976, var46);
                            cd2.fastCheck.set(2124414976, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var62 = !var9;
        } else {
            var62 = false;
        }
        if (var62) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12619) : Array<en.mob.BatKamikazeTemplate>)) {
                if (e != this && e.life > 0 && !e.destroyed && !e.awake) {
                    if (e == null) {
                        var75 = 99999.0;
                    } else {
                        var81 = (this.cx + this.xr) * 24.0;
                        var90 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var96 = (e.cx + e.xr) * 24.0;
                        var104 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var75 = Math.sqrt((var81 - var96) * (var81 - var96) + (var90 - var104) * (var90 - var104));
                    }
                    var113 = var75 <= 6.0;
                } else {
                    var113 = false;
                }
                if (var113) {
                    if (e == null) {
                        a = 0.0;
                    } else {
                        a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    }
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    var152 = this.cx - 1;
                    cy2 = this.cy;
                    if (!(var152 < 0 || var152 >= var26.wid || cy2 < 0 || cy2 >= var26.hei || var26.collisions[var152 + cy2 * var26.wid] & 1 != 0)) {
                        this.dx -= Math.cos(a) * 0.1;
                    }
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    var175 = e.cx + 1;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var13: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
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
