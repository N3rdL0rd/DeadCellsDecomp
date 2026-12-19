// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class Pokecharge extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Pokecharge);

    public var target: en.Mob;
    public var ok: Bool;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var15 in 0...dhElementsCount) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement>;
            dhAll = cast dh.all;
            if (!dh.all[var15].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                dhAll2 = cast dh.all;
                var var117: tool.DecisionHelper.DecisionElement;
                var117 = dh.all[var15];
                var item4: Dynamic;
                item4 = var117.item;
                var item3: en.Mob;
                item3 = var117.item;
                var affects2: Array<Dynamic>;
                affects2 = item3.affects;
                if (item3.affects[60].length <= 0) {
                    var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll3 = cast dh.all;
                    dh.all[var15].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        var var80: String;
        for (var136 in 0...dhElementsCount2) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
            dhAll4 = cast dh.all;
            var var795: Bool;
            if (!dh.all[var136].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                dhAll5 = cast dh.all;
                var var145: tool.DecisionHelper.DecisionElement;
                var145 = dh.all[var136];
                var item5: Dynamic;
                item5 = var145.item;
                var item6: en.Mob;
                item6 = var145.item;
                var is2: Bool;
                is2 = Std.is(item6, en.inter.Door);
                var var27: Bool;
                if (!is2 && !Std.is(item6, en.active.EtheralDoorSocle)) {
                    var27 = false;
                } else {
                    var var26: LevelMap;
                    if (owner._level == null) {
                        var26 = null;
                    } else {
                        var26 = owner._level.map;
                    }
                    var cx2: Int;
                    cx2 = item6.cx;
                    var cy2: Int;
                    cy2 = item6.cy;
                    if (cx2 >= 0 && cx2 < var26.wid && cy2 >= 0 && cy2 < var26.hei) {
                        var wid2: Int;
                        wid2 = var26.wid;
                        var27 = var26.collisions[cx2 + cy2 * var26.wid] & 1 != 0;
                    } else {
                        var27 = true;
                    }
                }
                var var180: Bool;
                if (var27) {
                    var cx3: Int;
                    cx3 = item6.cx;
                    var var170: Int;
                    var170 = item6.cx - 1;
                    var cy3: Int;
                    cy3 = item6.cy;
                    var180 = owner.sightCheckCase(var170, item6.cy, false, null) || owner.sightCheckCase(item6.cx + 1, item6.cy, false, null);
                } else {
                    var ownerCx2: Int;
                    ownerCx2 = owner.cx;
                    var ownerCx: Float;
                    ownerCx = owner.cx;
                    var ownerXr: Float;
                    ownerXr = owner.xr;
                    var var187: Int;
                    var187 = Std.int((ownerCx + owner.xr) * 24.0 / 24.0);
                    var ownerCy: Int;
                    ownerCy = owner.cy;
                    var ownerCy2: Float;
                    ownerCy2 = owner.cy;
                    var ownerYr: Float;
                    ownerYr = owner.yr;
                    var var192: Float;
                    var192 = (ownerCy2 + owner.yr) * 24.0;
                    var ownerHei2: Float;
                    ownerHei2 = owner.hei;
                    var var198: Int;
                    var198 = Std.int((var192 - owner.hei * 0.5) / 24.0);
                    var cx4: Int;
                    cx4 = item6.cx;
                    var cx5: Float;
                    cx5 = item6.cx;
                    var xr2: Float;
                    xr2 = item6.xr;
                    var var207: Int;
                    var207 = Std.int((cx5 + item6.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = item6.cy;
                    var cy5: Float;
                    cy5 = item6.cy;
                    var yr2: Float;
                    yr2 = item6.yr;
                    var var212: Float;
                    var212 = (cy5 + item6.yr) * 24.0;
                    var hei4: Float;
                    hei4 = item6.hei;
                    var var218: Int;
                    var218 = Std.int((var212 - item6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var219: Int;
                        var219 = var187;
                        var var43: Int;
                        var43 = var198;
                        var var44: Int;
                        var44 = var207;
                        var var45: Int;
                        var45 = var218;
                        var var221: LevelMap;
                        if (owner._level == null) {
                            var221 = null;
                        } else {
                            var221 = owner._level.map;
                        }
                        var var30: LevelMap;
                        var var259: Array<Int>;
                        var var260: Int;
                        var var262: Int;
                        var var264: Int;
                        var var51: Bool;
                        if (var187 >= 0 && var187 < var221.wid && var198 >= 0 && var198 < var221.hei) {
                            var var240: Bool;
                            if (var187 >= 0 && var187 < var221.wid && var198 >= 0 && var198 < var221.hei) {
                                var wid3: Int;
                                wid3 = var221.wid;
                                var240 = var221.collisions[var187 + var198 * var221.wid] & 1 != 0;
                            } else {
                                var240 = true;
                            }
                            if (var240) {
                                var wid5: Int;
                                wid5 = var221.wid;
                                if (var221.collisions[var187 + var198 * var221.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = owner._level.map;
                                        }
                                        if (var187 >= 0 && var187 < var30.wid && var198 >= 0 && var198 < var30.hei) {
                                            var259 = var30.collisions;
                                            var260 = var30.wid;
                                            var262 = var187 + var198 * var260;
                                            var264 = var259[var262];
                                            if (var264 & 8 != 0) {
                                                if (var187 < 0 || var187 >= var30.wid || var198 + 1 < 0 || var198 + 1 >= var30.hei || var30.collisions[var187 + (var198 + 1) * var30.wid] & 1 != 0) {
                                                    var51 = var187 >= 0 && var187 < var30.wid && var198 - 1 >= 0 && var198 - 1 < var30.hei && var30.collisions[var187 + (var198 - 1) * var30.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = true;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (owner._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = owner._level.map;
                                }
                                if (var187 >= 0 && var187 < var30.wid && var198 >= 0 && var198 < var30.hei) {
                                    var259 = var30.collisions;
                                    var260 = var30.wid;
                                    var262 = var187 + var198 * var260;
                                    var264 = var259[var262];
                                    if (var264 & 8 != 0) {
                                        if (var187 < 0 || var187 >= var30.wid || var198 + 1 < 0 || var198 + 1 >= var30.hei || var30.collisions[var187 + (var198 + 1) * var30.wid] & 1 != 0) {
                                            var51 = var187 >= 0 && var187 < var30.wid && var198 - 1 >= 0 && var198 - 1 < var30.hei && var30.collisions[var187 + (var198 - 1) * var30.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        var var53: Bool;
                        if (!var51) {
                            var var307: LevelMap;
                            if (owner._level == null) {
                                var307 = null;
                            } else {
                                var307 = owner._level.map;
                            }
                            var var309: Int;
                            var309 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var307.wid;
                            var var312: Int;
                            var312 = var187 + var198 * var307.wid;
                            if (var312 >= var307.fastSpots.length) {
                                var53 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var307.fastSpots;
                                var var54: SpotFlags;
                                var54 = var307.fastSpots[var312];
                                if (var54 != null) {
                                    var var320: Int;
                                    if (var309 > 31) {
                                        var320 = var54.high;
                                    } else {
                                        var320 = var54.low;
                                    }
                                    var53 = var320 & 1 << var309 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        var var436: Bool;
                        if (var53) {
                            var var326: LevelMap;
                            if (owner._level == null) {
                                var326 = null;
                            } else {
                                var326 = owner._level.map;
                            }
                            var var49: LevelMap;
                            var var367: Array<Int>;
                            var var368: Int;
                            var var370: Int;
                            var var372: Int;
                            var var55: Bool;
                            if (var207 >= 0 && var207 < var326.wid && var218 >= 0 && var218 < var326.hei) {
                                var var348: Bool;
                                if (var207 >= 0 && var207 < var326.wid && var218 >= 0 && var218 < var326.hei) {
                                    var wid7: Int;
                                    wid7 = var326.wid;
                                    var348 = var326.collisions[var207 + var218 * var326.wid] & 1 != 0;
                                } else {
                                    var348 = true;
                                }
                                if (var348) {
                                    var wid8: Int;
                                    wid8 = var326.wid;
                                    if (var326.collisions[var207 + var218 * var326.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner._level == null) {
                                                var49 = null;
                                            } else {
                                                var49 = owner._level.map;
                                            }
                                            if (var207 >= 0 && var207 < var49.wid && var218 >= 0 && var218 < var49.hei) {
                                                var367 = var49.collisions;
                                                var368 = var49.wid;
                                                var370 = var207 + var218 * var368;
                                                var372 = var367[var370];
                                                if (var372 & 8 != 0) {
                                                    if (var207 < 0 || var207 >= var49.wid || var218 + 1 < 0 || var218 + 1 >= var49.hei || var49.collisions[var207 + (var218 + 1) * var49.wid] & 1 != 0) {
                                                        var55 = var207 >= 0 && var207 < var49.wid && var218 - 1 >= 0 && var218 - 1 < var49.hei && var49.collisions[var207 + (var218 - 1) * var49.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner._level == null) {
                                        var49 = null;
                                    } else {
                                        var49 = owner._level.map;
                                    }
                                    if (var207 >= 0 && var207 < var49.wid && var218 >= 0 && var218 < var49.hei) {
                                        var367 = var49.collisions;
                                        var368 = var49.wid;
                                        var370 = var207 + var218 * var368;
                                        var372 = var367[var370];
                                        if (var372 & 8 != 0) {
                                            if (var207 < 0 || var207 >= var49.wid || var218 + 1 < 0 || var218 + 1 >= var49.hei || var49.collisions[var207 + (var218 + 1) * var49.wid] & 1 != 0) {
                                                var55 = var207 >= 0 && var207 < var49.wid && var218 - 1 >= 0 && var218 - 1 < var49.hei && var49.collisions[var207 + (var218 - 1) * var49.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            var var56: Bool;
                            if (!var55) {
                                var var417: LevelMap;
                                if (owner._level == null) {
                                    var417 = null;
                                } else {
                                    var417 = owner._level.map;
                                }
                                var var419: Int;
                                var419 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var417.wid;
                                var var422: Int;
                                var422 = var207 + var218 * var417.wid;
                                if (var422 >= var417.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var417.fastSpots;
                                    var var427: SpotFlags;
                                    var427 = var417.fastSpots[var422];
                                    if (var427 != null) {
                                        var var431: Int;
                                        if (var419 > 31) {
                                            var431 = var427.high;
                                        } else {
                                            var431 = var427.low;
                                        }
                                        var56 = var431 & 1 << var419 != 0;
                                    } else {
                                        var56 = false;
                                    }
                                }
                            } else {
                                var56 = true;
                            }
                            var436 = !var56;
                        } else {
                            var436 = true;
                        }
                        if (var436) {
                            var180 = false;
                        } else {
                            var var439: Int;
                            var439 = var218 - var198;
                            var var440: Int;
                            var440 = var207 - var187;
                            var var442: Int;
                            var442 = (var439 < 0 ? -var439 : var439);
                            var var444: Int;
                            var444 = (var440 < 0 ? -var440 : var440);
                            var var445: Bool;
                            var445 = var442 > var444;
                            if (var442 > var444) {
                                var219 = var198;
                                var43 = var187;
                                var44 = var218;
                                var45 = var207;
                            }
                            if (var44 < var219) {
                                var var446: Int;
                                var446 = var219;
                                var219 = var44;
                                var44 = var446;
                                var var447: Int;
                                var447 = var43;
                                var43 = var45;
                                var45 = var447;
                            }
                            var var448: Int;
                            var448 = var44 - var219;
                            var var449: Int;
                            var449 = var45 - var43;
                            var var451: Int;
                            var451 = Math.floor((var45 - var43 < 0 ? -var449 : var449));
                            var var455: Int;
                            var455 = Math.floor(var448 / 2.0);
                            var var60: Int;
                            var60 = var43;
                            var var61: Int;
                            var61 = (var43 < var45 ? 1 : -1);
                            var var456: Bool;
                            var456 = true;
                            if (var445) {
                                var var63: Int;
                                var63 = var44 + 1;
                                for (var457 in var219...var63) {
                                    var var459: LevelMap;
                                    if (owner._level == null) {
                                        var459 = null;
                                    } else {
                                        var459 = owner._level.map;
                                    }
                                    var var492: LevelMap;
                                    var var498: Array<Int>;
                                    var var499: Int;
                                    var var501: Int;
                                    var var503: Int;
                                    var var69: Bool;
                                    if (var60 >= 0 && var60 < var459.wid && var457 >= 0 && var457 < var459.hei) {
                                        var var478: Bool;
                                        if (var60 >= 0 && var60 < var459.wid && var457 >= 0 && var457 < var459.hei) {
                                            var wid4: Int;
                                            wid4 = var459.wid;
                                            var478 = var459.collisions[var60 + var457 * var459.wid] & 1 != 0;
                                        } else {
                                            var478 = true;
                                        }
                                        if (var478) {
                                            var wid10: Int;
                                            wid10 = var459.wid;
                                            if (var459.collisions[var60 + var457 * var459.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner._level == null) {
                                                        var492 = null;
                                                    } else {
                                                        var492 = owner._level.map;
                                                    }
                                                    if (var60 >= 0 && var60 < var492.wid && var457 >= 0 && var457 < var492.hei) {
                                                        var498 = var492.collisions;
                                                        var499 = var492.wid;
                                                        var501 = var60 + var457 * var499;
                                                        var503 = var498[var501];
                                                        if (var503 & 8 != 0) {
                                                            if (var60 < 0 || var60 >= var492.wid || var457 + 1 < 0 || var457 + 1 >= var492.hei || var492.collisions[var60 + (var457 + 1) * var492.wid] & 1 != 0) {
                                                                var69 = var60 >= 0 && var60 < var492.wid && var457 - 1 >= 0 && var457 - 1 < var492.hei && var492.collisions[var60 + (var457 - 1) * var492.wid] & 512 != 0;
                                                            } else {
                                                                var69 = true;
                                                            }
                                                        } else {
                                                            var69 = false;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner._level == null) {
                                                var492 = null;
                                            } else {
                                                var492 = owner._level.map;
                                            }
                                            if (var60 >= 0 && var60 < var492.wid && var457 >= 0 && var457 < var492.hei) {
                                                var498 = var492.collisions;
                                                var499 = var492.wid;
                                                var501 = var60 + var457 * var499;
                                                var503 = var498[var501];
                                                if (var503 & 8 != 0) {
                                                    if (var60 < 0 || var60 >= var492.wid || var457 + 1 < 0 || var457 + 1 >= var492.hei || var492.collisions[var60 + (var457 + 1) * var492.wid] & 1 != 0) {
                                                        var69 = var60 >= 0 && var60 < var492.wid && var457 - 1 >= 0 && var457 - 1 < var492.hei && var492.collisions[var60 + (var457 - 1) * var492.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    }
                                    var var71: Bool;
                                    if (!var69) {
                                        var var546: LevelMap;
                                        if (owner._level == null) {
                                            var546 = null;
                                        } else {
                                            var546 = owner._level.map;
                                        }
                                        var var548: Int;
                                        var548 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var546.wid;
                                        var var551: Int;
                                        var551 = var60 + var457 * var546.wid;
                                        if (var551 >= var546.fastSpots.length) {
                                            var71 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var546.fastSpots;
                                            var var556: SpotFlags;
                                            var556 = var546.fastSpots[var551];
                                            if (var556 != null) {
                                                var var560: Int;
                                                if (var548 > 31) {
                                                    var560 = var556.high;
                                                } else {
                                                    var560 = var556.low;
                                                }
                                                var71 = var560 & 1 << var548 != 0;
                                            } else {
                                                var71 = false;
                                            }
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                    if (!var71) {
                                        var456 = false;
                                        break;
                                    }
                                    var var566: Int;
                                    var566 = var455 - var451;
                                    var455 = var566;
                                    if (var566 < 0) {
                                        var60 += var61;
                                        var455 += var448;
                                    }
                                }
                            } else {
                                var var572: Int;
                                var572 = var44 + 1;
                                for (var573 in var219...var572) {
                                    var var575: LevelMap;
                                    if (owner._level == null) {
                                        var575 = null;
                                    } else {
                                        var575 = owner._level.map;
                                    }
                                    var var611: LevelMap;
                                    var var617: Array<Int>;
                                    var var618: Int;
                                    var var620: Int;
                                    var var622: Int;
                                    var var666: Bool;
                                    if (var573 >= 0 && var573 < var575.wid && var60 >= 0 && var60 < var575.hei) {
                                        var var597: Bool;
                                        if (var573 >= 0 && var573 < var575.wid && var60 >= 0 && var60 < var575.hei) {
                                            var wid12: Int;
                                            wid12 = var575.wid;
                                            var597 = var575.collisions[var573 + var60 * var575.wid] & 1 != 0;
                                        } else {
                                            var597 = true;
                                        }
                                        if (var597) {
                                            var wid13: Int;
                                            wid13 = var575.wid;
                                            if (var575.collisions[var573 + var60 * var575.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner._level == null) {
                                                        var611 = null;
                                                    } else {
                                                        var611 = owner._level.map;
                                                    }
                                                    if (var573 >= 0 && var573 < var611.wid && var60 >= 0 && var60 < var611.hei) {
                                                        var617 = var611.collisions;
                                                        var618 = var611.wid;
                                                        var620 = var573 + var60 * var618;
                                                        var622 = var617[var620];
                                                        if (var622 & 8 != 0) {
                                                            if (var573 < 0 || var573 >= var611.wid || var60 + 1 < 0 || var60 + 1 >= var611.hei || var611.collisions[var573 + (var60 + 1) * var611.wid] & 1 != 0) {
                                                                var666 = var573 >= 0 && var573 < var611.wid && var60 - 1 >= 0 && var60 - 1 < var611.hei && var611.collisions[var573 + (var60 - 1) * var611.wid] & 512 != 0;
                                                            } else {
                                                                var666 = true;
                                                            }
                                                        } else {
                                                            var666 = false;
                                                        }
                                                    } else {
                                                        var666 = false;
                                                    }
                                                } else {
                                                    var666 = false;
                                                }
                                            } else {
                                                var666 = true;
                                            }
                                        } else {
                                            var666 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner._level == null) {
                                                var611 = null;
                                            } else {
                                                var611 = owner._level.map;
                                            }
                                            if (var573 >= 0 && var573 < var611.wid && var60 >= 0 && var60 < var611.hei) {
                                                var617 = var611.collisions;
                                                var618 = var611.wid;
                                                var620 = var573 + var60 * var618;
                                                var622 = var617[var620];
                                                if (var622 & 8 != 0) {
                                                    if (var573 < 0 || var573 >= var611.wid || var60 + 1 < 0 || var60 + 1 >= var611.hei || var611.collisions[var573 + (var60 + 1) * var611.wid] & 1 != 0) {
                                                        var666 = var573 >= 0 && var573 < var611.wid && var60 - 1 >= 0 && var60 - 1 < var611.hei && var611.collisions[var573 + (var60 - 1) * var611.wid] & 512 != 0;
                                                    } else {
                                                        var666 = true;
                                                    }
                                                } else {
                                                    var666 = false;
                                                }
                                            } else {
                                                var666 = false;
                                            }
                                        } else {
                                            var666 = false;
                                        }
                                    }
                                    var var676: Bool;
                                    if (!var666) {
                                        var var668: LevelMap;
                                        if (owner._level == null) {
                                            var668 = null;
                                        } else {
                                            var668 = owner._level.map;
                                        }
                                        var var670: Int;
                                        var670 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var668.wid;
                                        var var673: Int;
                                        var673 = var573 + var60 * var668.wid;
                                        if (var673 >= var668.fastSpots.length) {
                                            var676 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var668.fastSpots;
                                            var var679: SpotFlags;
                                            var679 = var668.fastSpots[var673];
                                            if (var679 != null) {
                                                var var683: Int;
                                                if (var670 > 31) {
                                                    var683 = var679.high;
                                                } else {
                                                    var683 = var679.low;
                                                }
                                                var676 = var683 & 1 << var670 != 0;
                                            } else {
                                                var676 = false;
                                            }
                                        }
                                    } else {
                                        var676 = true;
                                    }
                                    if (!var676) {
                                        var456 = false;
                                        break;
                                    }
                                    var var689: Int;
                                    var689 = var455 - var451;
                                    var455 = var689;
                                    if (var689 < 0) {
                                        var60 += var61;
                                        var455 += var448;
                                    }
                                }
                            }
                            var180 = var456;
                        }
                    } else {
                        var var693: Int;
                        var693 = var187;
                        var var694: Int;
                        var694 = var198;
                        var var695: Int;
                        var695 = var207;
                        var var696: Int;
                        var696 = var218;
                        var var72: ((Int, Int) -> Bool);
                        if (false) {
                            var72 = owner.isPositionEmptyWithoutOneWay;
                        } else {
                            var72 = owner.isPositionEmpty;
                        }
                        if (var72(var187, var198) && var72(var207, var218)) {
                            var var700: Int;
                            var700 = var218 - var198;
                            var var701: Int;
                            var701 = var207 - var187;
                            var var703: Int;
                            var703 = (var700 < 0 ? -var700 : var700);
                            var var705: Int;
                            var705 = (var701 < 0 ? -var701 : var701);
                            var var706: Bool;
                            var706 = var703 > var705;
                            if (var703 > var705) {
                                var693 = var198;
                                var694 = var187;
                                var695 = var218;
                                var696 = var207;
                            }
                            if (var695 < var693) {
                                var var707: Int;
                                var707 = var693;
                                var693 = var695;
                                var695 = var707;
                                var var708: Int;
                                var708 = var694;
                                var694 = var696;
                                var696 = var708;
                            }
                            var var709: Int;
                            var709 = var695 - var693;
                            var var710: Int;
                            var710 = var696 - var694;
                            var var714: Int;
                            var714 = Math.floor((var696 - var694 < 0 ? -var710 : var710));
                            var var718: Int;
                            var718 = Math.floor(var709 / 2.0);
                            var var719: Int;
                            var719 = var694;
                            var var720: Int;
                            var720 = (var694 < var696 ? 1 : -1);
                            var var721: Bool;
                            var721 = true;
                            if (var706) {
                                var var724: Int;
                                var724 = var695 + 1;
                                for (var725 in var693...var724) {
                                    var var726: Bool;
                                    var726 = var72(var719, var725);
                                    if (!var726) {
                                        var721 = false;
                                        break;
                                    }
                                    var var728: Int;
                                    var728 = var718 - var714;
                                    var718 = var728;
                                    if (var728 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            } else {
                                var var734: Int;
                                var734 = var695 + 1;
                                for (var735 in var693...var734) {
                                    var var736: Bool;
                                    var736 = var72(var735, var719);
                                    if (!var736) {
                                        var721 = false;
                                        break;
                                    }
                                    var var738: Int;
                                    var738 = var718 - var714;
                                    var718 = var738;
                                    if (var738 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            }
                            var180 = var721;
                        } else {
                            var180 = false;
                        }
                    }
                }
                var var793: Bool;
                if (var180) {
                    var var743: Float;
                    if (item6 == null) {
                        var743 = 99999.0;
                    } else {
                        var var745: Float;
                        if (item6 == null) {
                            var745 = 99999.0;
                        } else {
                            var ownerCx3: Int;
                            ownerCx3 = owner.cx;
                            var ownerCx4: Float;
                            ownerCx4 = owner.cx;
                            var ownerXr2: Float;
                            ownerXr2 = owner.xr;
                            var var750: Float;
                            var750 = ownerCx4 + owner.xr;
                            var cx6: Int;
                            cx6 = item6.cx;
                            var cx7: Float;
                            cx7 = item6.cx;
                            var xr3: Float;
                            xr3 = item6.xr;
                            var var755: Float;
                            var755 = var750 - (cx7 + item6.xr);
                            var ownerCy3: Int;
                            ownerCy3 = owner.cy;
                            var ownerCy4: Float;
                            ownerCy4 = owner.cy;
                            var ownerYr2: Float;
                            ownerYr2 = owner.yr;
                            var var759: Float;
                            var759 = ownerCy4 + owner.yr;
                            var ownerHei: Float;
                            ownerHei = owner.hei;
                            var var761: Float;
                            var761 = var759 - 0.020833333333333332 * owner.hei;
                            var cy6: Int;
                            cy6 = item6.cy;
                            var cy7: Float;
                            cy7 = item6.cy;
                            var yr3: Float;
                            yr3 = item6.yr;
                            var var765: Float;
                            var765 = cy7 + item6.yr;
                            var hei2: Float;
                            hei2 = item6.hei;
                            var var767: Float;
                            var767 = var765 - 0.020833333333333332 * item6.hei;
                            var745 = var755 * var755 + (var761 - var767) * (var761 - var767);
                        }
                        var743 = Math.sqrt(var745);
                    }
                    var var75: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var75 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
                            kind2 = item7.kind;
                            switch (kind2) {
                                case Weapon(enumParam1069):
                                    var80 = enumParam1069;
                                case Active(enumParam1070):
                                    var80 = enumParam1070;
                                case Talisman(enumParam1071):
                                    var80 = enumParam1071;
                                case BagItem(enumParam1072):
                                    var80 = enumParam1072;
                                case __D_Passive:
                                    var80 = null;
                                case Consumable(enumParam1073):
                                    var80 = enumParam1073;
                                case PreciousLoot(enumParam1074):
                                    var80 = enumParam1074;
                                case Meta(enumParam1075):
                                    var80 = enumParam1075;
                                case Perk(enumParam1076):
                                    var80 = enumParam1076;
                                case Skin(enumParam1077):
                                    var80 = enumParam1077;
                                case Head(enumParam1078):
                                    var80 = enumParam1078;
                                case Aspect(enumParam1079):
                                    var80 = enumParam1079;
                                case BossRushStatueUnlock(enumParam1080):
                                    var80 = enumParam1080;
                            }
                            var byId2: haxe.ds.StringMap<Dynamic>;
                            byId2 = dataItem.byId;
                            item7._itemData = dataItem.byId.get(var80);
                        }
                        var75 = item7._itemData;
                    }
                    var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props2 = var75.props;
                    var793 = var743 <= cast(var75.props.distance, Float) * 1.5;
                } else {
                    var793 = false;
                }
                var795 = !var793;
            } else {
                var795 = false;
            }
            if (var795) {
                var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                dhAll6 = cast dh.all;
                dh.all[var136].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var805 in 0...dhElementsCount3) {
            var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
            dhAll7 = cast dh.all;
            if (!dh.all[var805].out) {
                var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                dhAll8 = cast dh.all;
                var var814: tool.DecisionHelper.DecisionElement;
                var814 = dh.all[var805];
                var score2: Float;
                score2 = var814.score;
                var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                dhAll9 = cast dh.all;
                var var84: tool.DecisionHelper.DecisionElement;
                var84 = dh.all[var805];
                var item8: Dynamic;
                item8 = var84.item;
                var item9: en.Mob;
                item9 = var84.item;
                var var825: Float;
                if (item9 == null) {
                    var825 = 99999.0;
                } else {
                    var var827: Float;
                    if (item9 == null) {
                        var827 = 99999.0;
                    } else {
                        var ownerCx5: Int;
                        ownerCx5 = owner.cx;
                        var ownerCx6: Float;
                        ownerCx6 = owner.cx;
                        var ownerXr3: Float;
                        ownerXr3 = owner.xr;
                        var var832: Float;
                        var832 = ownerCx6 + owner.xr;
                        var cx8: Int;
                        cx8 = item9.cx;
                        var cx9: Float;
                        cx9 = item9.cx;
                        var xr4: Float;
                        xr4 = item9.xr;
                        var var837: Float;
                        var837 = var832 - (cx9 + item9.xr);
                        var ownerCy5: Int;
                        ownerCy5 = owner.cy;
                        var ownerCy6: Float;
                        ownerCy6 = owner.cy;
                        var ownerYr3: Float;
                        ownerYr3 = owner.yr;
                        var var841: Float;
                        var841 = ownerCy6 + owner.yr;
                        var ownerHei3: Float;
                        ownerHei3 = owner.hei;
                        var var844: Float;
                        var844 = var841 - 0.020833333333333332 * owner.hei;
                        var cy8: Int;
                        cy8 = item9.cy;
                        var cy9: Float;
                        cy9 = item9.cy;
                        var yr4: Float;
                        yr4 = item9.yr;
                        var var848: Float;
                        var848 = cy9 + item9.yr;
                        var hei3: Float;
                        hei3 = item9.hei;
                        var var850: Float;
                        var850 = var848 - 0.020833333333333332 * item9.hei;
                        var827 = var837 * var837 + (var844 - var850) * (var844 - var850);
                    }
                    var825 = Math.sqrt(var827);
                }
                var814.score = score2 + -var825;
            }
        }
        this.target = dh.getBest();
        this.ok = false;
        if (this.target == null) {
            owner.popError(GetText.inlineL113(Lang.t, "Aucune cible", null), null);
        } else {
            var var868: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var868 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                if (item10._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item10.kind;
                    switch (kind3) {
                        case Weapon(enumParam1081):
                            var80 = enumParam1081;
                        case Active(enumParam1082):
                            var80 = enumParam1082;
                        case Talisman(enumParam1083):
                            var80 = enumParam1083;
                        case BagItem(enumParam1084):
                            var80 = enumParam1084;
                        case __D_Passive:
                            var80 = null;
                        case Consumable(enumParam1085):
                            var80 = enumParam1085;
                        case PreciousLoot(enumParam1086):
                            var80 = enumParam1086;
                        case Meta(enumParam1087):
                            var80 = enumParam1087;
                        case Perk(enumParam1088):
                            var80 = enumParam1088;
                        case Skin(enumParam1089):
                            var80 = enumParam1089;
                        case Head(enumParam1090):
                            var80 = enumParam1090;
                        case Aspect(enumParam1091):
                            var80 = enumParam1091;
                        case BossRushStatueUnlock(enumParam1092):
                            var80 = enumParam1092;
                    }
                    item10._itemData = dataItem2.byId.get(var80);
                }
                var868 = item10._itemData;
            }
            var ct: Null<Float> = var868.props.castTime;
            var play2: AnimManager = owner.spr.get_anim().play("idleCastA", null, null);
            var var905: Float = (owner.spr.lib.groups.get("idleCastA") : LibGroup).anim.length / 30.0 / cast(ct, Float);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var905;
            }
            play2.play("castA", 1, true);
            play2.loop(null);
            var cd2: tool.Cooldown = this.cd;
            var var931: Float = Math.ffloor(cast(ct, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
            if (get2 != null && var931 < get2.frames && false) {
            } else {
                if (var931 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var931;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(134217728, var931);
                        cd2.fastCheck.set(134217728, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var101 = null;
            } else {
                var item11: tool.InventItem;
                item11 = this.item;
                if (item11._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item11.kind;
                    switch (kind4) {
                        case Weapon(enumParam1093):
                            var80 = enumParam1093;
                        case Active(enumParam1094):
                            var80 = enumParam1094;
                        case Talisman(enumParam1095):
                            var80 = enumParam1095;
                        case BagItem(enumParam1096):
                            var80 = enumParam1096;
                        case __D_Passive:
                            var80 = null;
                        case Consumable(enumParam1097):
                            var80 = enumParam1097;
                        case PreciousLoot(enumParam1098):
                            var80 = enumParam1098;
                        case Meta(enumParam1099):
                            var80 = enumParam1099;
                        case Perk(enumParam1100):
                            var80 = enumParam1100;
                        case Skin(enumParam1101):
                            var80 = enumParam1101;
                        case Head(enumParam1102):
                            var80 = enumParam1102;
                        case Aspect(enumParam1103):
                            var80 = enumParam1103;
                        case BossRushStatueUnlock(enumParam1104):
                            var80 = enumParam1104;
                    }
                    item11._itemData = dataItem3.byId.get(var80);
                }
                var101 = item11._itemData;
            }
            super.setDurationS(cast(ct, Float) + cast(var101.props.duration, Float));
            if (this.isTooFar()) {
                super.setDurationS(cast(ct, Float) + 0.15);
                owner.popError(GetText.inlineL113(Lang.t, "Trop loin!", null), 8885980);
            } else {
                var lifeRatio: Float;
                lifeRatio = this.target.getLifeRatio();
                var var102: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var102 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind5: tool.InventItemKind;
                        kind5 = item12.kind;
                        switch (kind5) {
                            case Weapon(enumParam1105):
                                var80 = enumParam1105;
                            case Active(enumParam1106):
                                var80 = enumParam1106;
                            case Talisman(enumParam1107):
                                var80 = enumParam1107;
                            case BagItem(enumParam1108):
                                var80 = enumParam1108;
                            case __D_Passive:
                                var80 = null;
                            case Consumable(enumParam1109):
                                var80 = enumParam1109;
                            case PreciousLoot(enumParam1110):
                                var80 = enumParam1110;
                            case Meta(enumParam1111):
                                var80 = enumParam1111;
                            case Perk(enumParam1112):
                                var80 = enumParam1112;
                            case Skin(enumParam1113):
                                var80 = enumParam1113;
                            case Head(enumParam1114):
                                var80 = enumParam1114;
                            case Aspect(enumParam1115):
                                var80 = enumParam1115;
                            case BossRushStatueUnlock(enumParam1116):
                                var80 = enumParam1116;
                        }
                        item12._itemData = dataItem4.byId.get(var80);
                    }
                    var102 = item12._itemData;
                }
                if (cast(var102.props.prct, Float) < lifeRatio) {
                    super.setDurationS(cast(ct, Float) + 0.15);
                    this.target.popError(GetText.inlineL113(Lang.t, "Trop de vie!", null), 16764994);
                } else {
                    this.target.setAffectS(8, 0.6);
                    this.ok = true;
                }
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
            var var1039: Float;
            if (get3 == null) {
                var1039 = 0.0;
            } else {
                var1039 = get3.frames;
            }
            owner2.lockControlsS(var1039 / this.cd.baseFps + 0.06);
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_extractor.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.8, null, null);
        }
    }

    public override function onDurationEnd(): Void {
        super.onDurationEnd();
        if (this.ok && this.target != null) {
            var k: String;
            if (this.target.forcedBlueprint == null) {
                var user2: User;
                user2 = pr.Game.ME.user;
                var target2: en.Mob;
                target2 = this.target;
                if (target2._infos == null) {
                    target2._infos = Data.mob.byId.get(target2.type);
                }
                k = user2.getPokebombBlueprintFor(target2._infos.id, (cast this.owner : en.Hero).blueprints);
            } else {
                k = this.target.forcedBlueprint;
            }
            if (k != null) {
                (new en.loot.Blueprint(this.owner._level, this.target.cx, this.target.cy, k)).init();
                this.owner._level.game.log.text(GetText.inlineL113(Lang.t, "Nouveau schéma découvert", null), 16772224, null, null);
                for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    m.refreshIcons();
                }
            } else {
                this.owner._level.game.log.text(GetText.inlineL113(Lang.t, "Aucun nouveau schéma", null), 16772224, null, null);
            }
            this.target.removeAllAffects(60);
            this.target.kill();
            this.removeItem();
        }
    }

    public function removeItem(): Void {
        (cast this.owner : en.Hero).inventory.remove(this.item);
        HUD.ME.initItems((cast this.owner : en.Hero));
        (cast this.owner : en.Hero).computeTiers();
    }

    public override function onEnd(): Void {
        super.onEnd();
        this.owner.spr.get_anim().stopWithStateAnims();
    }

    public function isTooFar(): Bool {
        var owner2: Entity = this.owner;
        var target2: en.Mob = this.target;
        var var3: Float;
        if (target2 == null) {
            var3 = 99999.0;
        } else {
            var var24: Float;
            if (target2 == null) {
                var24 = 99999.0;
            } else {
                var var30: Float;
                var30 = owner2.cx + owner2.xr - (target2.cx + target2.xr);
                var var43: Float;
                var43 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (target2.cy + target2.yr - 0.020833333333333332 * target2.hei);
                var24 = var30 * var30 + var43 * var43;
            }
            var3 = Math.sqrt(var24);
        }
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var18: String;
                switch (kind2) {
                    case Weapon(enumParam65):
                        var18 = enumParam65;
                    case Active(enumParam66):
                        var18 = enumParam66;
                    case Talisman(enumParam67):
                        var18 = enumParam67;
                    case BagItem(enumParam68):
                        var18 = enumParam68;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam69):
                        var18 = enumParam69;
                    case PreciousLoot(enumParam70):
                        var18 = enumParam70;
                    case Meta(enumParam71):
                        var18 = enumParam71;
                    case Perk(enumParam72):
                        var18 = enumParam72;
                    case Skin(enumParam73):
                        var18 = enumParam73;
                    case Head(enumParam74):
                        var18 = enumParam74;
                    case Aspect(enumParam75):
                        var18 = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        var18 = enumParam76;
                }
                item3._itemData = dataItem.byId.get(var18);
            }
            var13 = item3._itemData;
        }
        return var3 > cast(var13.props.distance, Float);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.target == null) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        var var65: Bool;
        if (this.target != null) {
            var target7: en.Mob = this.target;
            var65 = !(target7.life > 0 && !target7.destroyed);
        } else {
            var65 = false;
        }
        if (var65) {
            this.owner.popError(GetText.inlineL113(Lang.t, "Échec", null), null);
            this.removeItem();
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        if (this.owner.isUnconscious()) {
            this.owner.popError(GetText.inlineL113(Lang.t, "Interruption", null), null);
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        this.owner.lookAt(this.target);
        var var104: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            var104 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "castA");
        } else {
            var104 = false;
        }
        if (var104) {
            this.owner.spr.get_anim().play("castA", null, null).loop(null);
        }
        var var142: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var var118: Float = 0.12 * this.cd.baseFps;
            var var28: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                var28 = true;
            } else {
                var var124: Float;
                var124 = Math.ffloor(var118 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 != null && var124 < get2.frames && false) {
                } else {
                    if (var124 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var124;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(423624704, var124);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            var142 = !var28;
        } else {
            var142 = false;
        }
        if (var142) {
            var shootX: Float = this.owner.get_shootX();
            var shootY: Float = this.owner.get_shootY();
            var target8: en.Mob = this.target;
            var var154: Float = (target8.cx + target8.xr) * 24.0;
            var target2: en.Mob = this.target;
            var var162: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var d: Float = Math.sqrt((shootX - var154) * (shootX - var154) + (shootY - var162) * (shootY - var162));
            if (this.isTooFar()) {
                var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var40 = null;
                } else {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        var var23: String;
                        switch (kind2) {
                            case Weapon(enumParam280):
                                var23 = enumParam280;
                            case Active(enumParam281):
                                var23 = enumParam281;
                            case Talisman(enumParam282):
                                var23 = enumParam282;
                            case BagItem(enumParam283):
                                var23 = enumParam283;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam284):
                                var23 = enumParam284;
                            case PreciousLoot(enumParam285):
                                var23 = enumParam285;
                            case Meta(enumParam286):
                                var23 = enumParam286;
                            case Perk(enumParam287):
                                var23 = enumParam287;
                            case Skin(enumParam288):
                                var23 = enumParam288;
                            case Head(enumParam289):
                                var23 = enumParam289;
                            case Aspect(enumParam290):
                                var23 = enumParam290;
                            case BossRushStatueUnlock(enumParam291):
                                var23 = enumParam291;
                        }
                        item3._itemData = dataItem.byId.get(var23);
                    }
                    var40 = item3._itemData;
                }
                d = (cast(var40.props.distance, Float) - 1.5) * 24.0;
            } else {
                if (!this.ok) {
                    d -= 36.0;
                }
            }
            var target3: en.Mob = this.target;
            var var207: Float = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5 - this.owner.get_shootY();
            var target4: en.Mob = this.target;
            var a: Float = Math.atan2(var207, (target4.cx + target4.xr) * 24.0 - this.owner.get_shootX());
            var c: Int = (this.ok ? 8443688 : 14182761);
            this.owner._level.fx.lightningBolt(this.owner.get_shootX(), this.owner.get_shootY(), this.owner.get_shootX() + Math.cos(a) * d, this.owner.get_shootY() + Math.sin(a) * d, Math.random() * 3.0 * (Std.random(2) * 2 - 1), c, c, 0.8, true, false);
            if (this.ok) {
                var target5: en.Mob;
                target5 = this.target;
                var target6: en.Mob;
                target6 = this.target;
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var var250: Float;
                if (target5.spr != null) {
                    var250 = target5.spr.x;
                } else {
                    var250 = (target5.cx + target5.xr) * 24.0;
                }
                var var258: Float;
                if (target6.spr != null) {
                    var258 = target6.spr.y;
                } else {
                    var258 = (target6.cy + target6.yr) * 24.0;
                }
                fx2.pokeCharge(var250, var258 - this.target.hei * 0.5, 48.0, 1.0 - this.cd._getRatio(241172480), 9684253, 14784512);
            }
        }
    }

    public override function getCLID(): Int {
        return pow.Pokecharge.__clid;
    }
}
