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
        var var95: Float;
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
        var fastSpots2: Array<SpotFlags>;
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
        var fastSpots3: Array<SpotFlags>;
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
        var fastSpots4: Array<SpotFlags>;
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
        var fastSpots5: Array<SpotFlags>;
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
        var var758: Float;
        var var760: Float;
        var sourceCx7: Int;
        var sourceCx8: Float;
        var sourceXr4: Float;
        var var765: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var770: Float;
        var sourceCy7: Int;
        var sourceCy8: Float;
        var sourceYr4: Float;
        var var774: Float;
        var sourceHei4: Float;
        var var777: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var781: Float;
        var entityHei: Float;
        var var784: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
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
                    var95 = var93 - 0.020833333333333332 * e1.hei;
                    var77 = var83 * var83 + (var89 - var95) * (var89 - var95);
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
                                fastSpots2 = cast var262.fastSpots;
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
                                    fastSpots3 = cast var369.fastSpots;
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
                                            fastSpots4 = cast var498.fastSpots;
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
                                            fastSpots5 = cast var620.fastSpots;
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
                    e1.setAffectS(8, 1.0);
                }
            }
        }
        for (entity in source._level.listCurrentQuadElements) {
            if (entity == null) {
                var758 = 99999.0;
            } else {
                if (entity == null) {
                    var760 = 99999.0;
                } else {
                    sourceCx7 = source.cx;
                    sourceCx8 = source.cx;
                    sourceXr4 = source.xr;
                    var765 = sourceCx8 + source.xr;
                    entityCx = entity.cx;
                    entityCx2 = entity.cx;
                    entityXr = entity.xr;
                    var770 = var765 - (entityCx2 + entity.xr);
                    sourceCy7 = source.cy;
                    sourceCy8 = source.cy;
                    sourceYr4 = source.yr;
                    var774 = sourceCy8 + source.yr;
                    sourceHei4 = source.hei;
                    var777 = var774 - 0.020833333333333332 * source.hei;
                    entityCy = entity.cy;
                    entityCy2 = entity.cy;
                    entityYr = entity.yr;
                    var781 = entityCy2 + entity.yr;
                    entityHei = entity.hei;
                    var784 = var781 - 0.020833333333333332 * entity.hei;
                    var760 = var770 * var770 + (var777 - var784) * (var777 - var784);
                }
                var758 = Math.sqrt(var760);
            }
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
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1730150400);
        if (get2 == null || !(var24 < get2.frames) || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1730150400, var24);
                    cd2.fastCheck.set(1730150400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var a: Float;
        var e: en.gr.EnemyFloatingGrenade;
        var eCd: tool.Cooldown;
        var var58: Float;
        var eCd2: tool.Cooldown;
        var var65: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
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
                a = base + 6.28 * i / cast(n, Int);
                e = new en.gr.EnemyFloatingGrenade((switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }));
                e.init();
                eCd = e.cd;
                var58 = inf1.charge + 0.3 * i / (cast(n, Int) - 1);
                eCd2 = e.cd;
                var65 = Math.ffloor(var58 * e.cd.baseFps * 1000.0) / 1000.0;
                fastCheck2 = eCd.fastCheck;
                get2 = eCd.fastCheck.get(369098752);
                if (get2 == null || !(var65 < get2.frames) || !false) {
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
                            cdInst = new tool.Cooldown.CdInst(369098752, var65);
                            eCd.fastCheck.set(369098752, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                e.throwFree(Math.cos(a) * cast(s, Float), Math.sin(a) * cast(s, Float));
                e.frict = 0.9;
                e.onTrigger = () -> en.mob.BatKamikazeTemplate.explode(e, inf1);
            }
        }
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).markAsSuicided();
        (switch (inf) { case __ClosureCtx_12341.Ctx(_, _, __param): __param; }).kill();
    }
}
