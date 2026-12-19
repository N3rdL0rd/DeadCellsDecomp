// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.__ClosureCtx_12341;
class BatKamikaze extends en.mob.BatKamikazeTemplate {
    public static var __eclids: Array<Int> = [63499, 12619, 7586, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatKamikaze);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BatKamikaze", dmgTier, lifeTier);
        this.offAng = Math.random() * 6.28;
        this.offAngDir = Std.random(2) * 2 - 1;
        this.offDist = 20.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatKamikaze {
        var e: en.mob.BatKamikaze = new en.mob.BatKamikaze(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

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
                    var var95: Float;
                    var95 = var93 - 0.020833333333333332 * e1.hei;
                    var77 = var83 * var83 + (var89 - var95) * (var89 - var95);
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
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var262.fastSpots;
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
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var369.fastSpots;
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
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var498.fastSpots;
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
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var620.fastSpots;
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
        for (entity in source._level.listCurrentQuadElements) {
            var var758: Float;
            if (entity == null) {
                var758 = 99999.0;
            } else {
                var var760: Float;
                if (entity == null) {
                    var760 = 99999.0;
                } else {
                    var sourceCx7: Int;
                    sourceCx7 = source.cx;
                    var sourceCx8: Float;
                    sourceCx8 = source.cx;
                    var sourceXr4: Float;
                    sourceXr4 = source.xr;
                    var var765: Float;
                    var765 = sourceCx8 + source.xr;
                    var entityCx: Int;
                    entityCx = entity.cx;
                    var entityCx2: Float;
                    entityCx2 = entity.cx;
                    var entityXr: Float;
                    entityXr = entity.xr;
                    var var770: Float;
                    var770 = var765 - (entityCx2 + entity.xr);
                    var sourceCy7: Int;
                    sourceCy7 = source.cy;
                    var sourceCy8: Float;
                    sourceCy8 = source.cy;
                    var sourceYr4: Float;
                    sourceYr4 = source.yr;
                    var var774: Float;
                    var774 = sourceCy8 + source.yr;
                    var sourceHei4: Float;
                    sourceHei4 = source.hei;
                    var var777: Float;
                    var777 = var774 - 0.020833333333333332 * source.hei;
                    var entityCy: Int;
                    entityCy = entity.cy;
                    var entityCy2: Float;
                    entityCy2 = entity.cy;
                    var entityYr: Float;
                    entityYr = entity.yr;
                    var var781: Float;
                    var781 = entityCy2 + entity.yr;
                    var entityHei: Float;
                    entityHei = entity.hei;
                    var var784: Float;
                    var784 = var781 - 0.020833333333333332 * entity.hei;
                    var760 = var770 * var770 + (var777 - var784) * (var777 - var784);
                }
                var758 = Math.sqrt(var760);
            }
            var infProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            infProps2 = inf.props;
            if (var758 < cast(inf.props.distance, Float)) {
                tool.atk.AttackUtils.createFromMobAndHit(source, inf.power, null, entity);
            }
        }
        source._level.fx.deflagration((source.cx + source.xr) * 24.0, (source.cy + source.yr) * 24.0 - source.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "doorBreaker", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("doorBreakerSleep", 1, null, () -> !this.awake);
        this.spr.get_anim().registerStateAnim("doorBreaker", 0, 0.5, null);
    }

    public override function dropLoot(): Void {
        if (!this.cd.fastCheck.exists(668991488)) {
            super.dropLoot();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("core");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = function(): Bool {
        var tx: Float = this.get_tx();
        var ty: Float = this.get_ty();
        var var12: Float = (this.cx + this.xr) * 24.0;
        var var20: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return Math.sqrt((var12 - tx) * (var12 - tx) + (var20 - ty) * (var20 - ty)) <= 36.0;
    };
        atk.dynOnChargeStart = () -> {
        this.move.stop();
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var12: en.mob.BatKamikaze = this;
        var12.dx *= 0.5;
        var var14: en.mob.BatKamikaze = this;
        var14.dy *= 0.5;
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var20: Float = 0.1 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1734344704)) {
            var10 = true;
        } else {
            var var23: Float = Math.ffloor(var20 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1734344704);
            if (get2 == null || !(var23 < get2.frames) || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1734344704, var23);
                        arg0Cd.fastCheck.set(1734344704, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this.colorBlink(16711680, cast 1, 0.1);
        }
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27432(__ClosureCtx_12341.Ctx(inf, atk, this), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("turbo");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.cd._setS(1730150400, cast(inf1.props.duration, Float), false);
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function behaviourAi(): Void {
        var var1: Float = (this.cd.fastCheck.exists(1730150400) ? 1.5 : 0.5);
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        super.get_mvFly().speed = var1 * moveSpeedMul;
        super.behaviourAi();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.awake) {
            if (this.cd.fastCheck.exists(1730150400)) {
                this._level.fx.tailLine(this, 14867741, 1.0, 2.0, null);
            } else {
                this._level.fx.tailLine(this, 2676591, 0.6, 1.0, null);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var chargeF2: Float = super.getOldSkill("core").chargeF;
        if (chargeF2 > 0.0) {
            this.dx *= 0.6;
            this.dy *= 0.6;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatKamikaze.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BatKamikaze.__clid;
    }

    public static function __anon_27432(inf: __ClosureCtx_12341, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        en.mob.BatKamikazeTemplate.explode((switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_12341.Ctx(__param, _, _): __param; }));
        var diffLayer2: Int = (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).diffLayer;
        if (diffLayer2 >= 1) {
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).getOldSkillInfos("sub");
            var n: Null<Int> = inf1.props.count;
            var base: Float = 6.28 / cast(n, Int);
            var s: Null<Float> = inf1.props.speed;
            for (i in 0...cast(n, Int)) {
                var a: Float;
                a = base + 6.28 * i / cast(n, Int);
                var e: en.gr.EnemyFloatingGrenade;
                e = new en.gr.EnemyFloatingGrenade((switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }));
                e.init();
                var eCd: tool.Cooldown;
                eCd = e.cd;
                var var58: Float;
                var58 = inf1.charge + 0.3 * i / (cast(n, Int) - 1);
                var eCd2: tool.Cooldown;
                eCd2 = e.cd;
                eCd._setF(369098752, var58 * e.cd.baseFps, false);
                e.throwFree(Math.cos(a) * cast(s, Float), Math.sin(a) * cast(s, Float));
                e.frict = 0.9;
                e.onTrigger = () -> en.mob.BatKamikazeTemplate.explode(e, inf1);
            }
        }
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).markAsSuicided();
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).kill();
    }
}
