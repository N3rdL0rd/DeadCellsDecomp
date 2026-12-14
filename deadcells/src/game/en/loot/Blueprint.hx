// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import ui.LogManager;
import ui.icon.Icon;

class Blueprint extends en.Loot {
    public static var __eclids: Array<Int> = [60887, 35645, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.Blueprint);

    public var itemId: String;
    public var icon: Icon;
    public var rarity: String;
    public var active: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String) {
        this.active = true;
        super(lvl, x, y);
        this.itemId = k;
        var r: String = Cdb.getBlueprintRarity(k);
        this.rarity = (r != null ? r : "Always");
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = false;
        this.tailColor = 16749082;
        this.magnetMaxDurationS = 1.0;
        this.activationPriority = 9.0;
        super.lockFor(0.8 + Math.random() * 0.3999999999999999);
        this.hei = 33.599999999999994;
        this.radius = 19.200000000000003;
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.needSightToMagnet = true;
        this.dx = 0.0;
        this.dy = -0.35;
        super.lockFor(99999.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.Blueprint {
        var e: en.loot.Blueprint = new en.loot.Blueprint(lvl, x, y, k);
        e.init();
        return e;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var12: Bool;
        var var8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var87: Bool;
        var var94: Int;
        var var105: Int;
        var var114: Int;
        var var125: Int;
        var var126: Int;
        var var28: Int;
        var var29: Int;
        var var30: Int;
        var var128: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var214: LevelMap;
        var var216: Int;
        var var219: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var224: Int;
        var var230: LevelMap;
        var var34: LevelMap;
        var var43: Bool;
        var var321: LevelMap;
        var var323: Int;
        var var326: Int;
        var var44: Bool;
        var var331: SpotFlags;
        var var335: Int;
        var var340: Bool;
        var var343: Int;
        var var344: Int;
        var var346: Int;
        var var348: Int;
        var var349: Bool;
        var var350: Int;
        var var351: Int;
        var var352: Int;
        var var353: Int;
        var var355: Int;
        var var359: Int;
        var var48: Int;
        var var49: Int;
        var var360: Bool;
        var var51: Int;
        var var363: LevelMap;
        var wid2: Int;
        var var382: Bool;
        var wid3: Int;
        var var396: LevelMap;
        var var57: Bool;
        var var450: LevelMap;
        var var452: Int;
        var wid4: Int;
        var var455: Int;
        var var59: Bool;
        var var460: SpotFlags;
        var var464: Int;
        var var470: Int;
        var var476: Int;
        var var479: LevelMap;
        var wid5: Int;
        var var501: Bool;
        var wid6: Int;
        var var515: LevelMap;
        var var570: Bool;
        var var572: LevelMap;
        var var574: Int;
        var wid7: Int;
        var var577: Int;
        var var580: Bool;
        var var583: SpotFlags;
        var var587: Int;
        var var593: Int;
        var var597: Int;
        var var598: Int;
        var var599: Int;
        var var600: Int;
        var var60: ((Int, Int) -> Bool);
        var var604: Int;
        var var605: Int;
        var var607: Int;
        var var609: Int;
        var var610: Bool;
        var var611: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var618: Int;
        var var622: Int;
        var var623: Int;
        var var624: Int;
        var var625: Bool;
        var var628: Int;
        var var632: Int;
        var var638: Int;
        var var642: Int;
        var var648: LevelMap;
        var var669: Bool;
        if (!this.magneting) {
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var12 = false;
            } else {
                if (by._level == null) {
                    var8 = null;
                } else {
                    var8 = by._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var12 = cx2 < 0 || cx2 >= var8.wid || cy2 < 0 || cy2 >= var8.hei || var8.collisions[cx2 + cy2 * var8.wid] & 1 != 0;
            }
            if (var12) {
                var87 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
            } else {
                var94 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var105 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var114 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var125 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (null != null) {
                    var126 = var94;
                    var28 = var105;
                    var29 = var114;
                    var30 = var125;
                    if (by._level == null) {
                        var128 = null;
                    } else {
                        var128 = by._level.map;
                    }
                    if (var94 >= 0 && var94 < var128.wid && var105 >= 0 && var105 < var128.hei) {
                        if (var94 < 0 || var94 >= var128.wid || var105 < 0 || var105 >= var128.hei || var128.collisions[var94 + var105 * var128.wid] & 1 != 0 && var128.collisions[var94 + var105 * var128.wid] & 4 == 0) {
                            if (false) {
                                if (by._level == null) {
                                    var15 = null;
                                } else {
                                    var15 = by._level.map;
                                }
                                if (var94 >= 0 && var94 < var15.wid && var105 >= 0 && var105 < var15.hei) {
                                    if (var15.collisions[var94 + var105 * var15.wid] & 8 != 0) {
                                        if (var94 < 0 || var94 >= var15.wid || var105 + 1 < 0 || var105 + 1 >= var15.hei || var15.collisions[var94 + (var105 + 1) * var15.wid] & 1 != 0) {
                                            var36 = var94 >= 0 && var94 < var15.wid && var105 - 1 >= 0 && var105 - 1 < var15.hei && var15.collisions[var94 + (var105 - 1) * var15.wid] & 512 != 0;
                                        } else {
                                            var36 = true;
                                        }
                                    } else {
                                        var36 = false;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                    } else {
                        if (false) {
                            if (by._level == null) {
                                var15 = null;
                            } else {
                                var15 = by._level.map;
                            }
                            if (var94 >= 0 && var94 < var15.wid && var105 >= 0 && var105 < var15.hei) {
                                if (var15.collisions[var94 + var105 * var15.wid] & 8 != 0) {
                                    if (var94 < 0 || var94 >= var15.wid || var105 + 1 < 0 || var105 + 1 >= var15.hei || var15.collisions[var94 + (var105 + 1) * var15.wid] & 1 != 0) {
                                        var36 = var94 >= 0 && var94 < var15.wid && var105 - 1 >= 0 && var105 - 1 < var15.hei && var15.collisions[var94 + (var105 - 1) * var15.wid] & 512 != 0;
                                    } else {
                                        var36 = true;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    }
                    if (!var36) {
                        if (by._level == null) {
                            var214 = null;
                        } else {
                            var214 = by._level.map;
                        }
                        var216 = cast(null, Int);
                        var219 = var94 + var105 * var214.wid;
                        if (var219 >= var214.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var214.fastSpots[var219];
                            if (var40 != null) {
                                if (var216 > 31) {
                                    var224 = var40.high;
                                } else {
                                    var224 = var40.low;
                                }
                                var39 = var224 & 1 << var216 != 0;
                            } else {
                                var39 = false;
                            }
                        }
                    } else {
                        var39 = true;
                    }
                    if (var39) {
                        if (by._level == null) {
                            var230 = null;
                        } else {
                            var230 = by._level.map;
                        }
                        if (var114 >= 0 && var114 < var230.wid && var125 >= 0 && var125 < var230.hei) {
                            if (var114 < 0 || var114 >= var230.wid || var125 < 0 || var125 >= var230.hei || var230.collisions[var114 + var125 * var230.wid] & 1 != 0 && var230.collisions[var114 + var125 * var230.wid] & 4 == 0) {
                                if (false) {
                                    if (by._level == null) {
                                        var34 = null;
                                    } else {
                                        var34 = by._level.map;
                                    }
                                    if (var114 >= 0 && var114 < var34.wid && var125 >= 0 && var125 < var34.hei) {
                                        if (var34.collisions[var114 + var125 * var34.wid] & 8 != 0) {
                                            if (var114 < 0 || var114 >= var34.wid || var125 + 1 < 0 || var125 + 1 >= var34.hei || var34.collisions[var114 + (var125 + 1) * var34.wid] & 1 != 0) {
                                                var43 = var114 >= 0 && var114 < var34.wid && var125 - 1 >= 0 && var125 - 1 < var34.hei && var34.collisions[var114 + (var125 - 1) * var34.wid] & 512 != 0;
                                            } else {
                                                var43 = true;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (by._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = by._level.map;
                                }
                                if (var114 >= 0 && var114 < var34.wid && var125 >= 0 && var125 < var34.hei) {
                                    if (var34.collisions[var114 + var125 * var34.wid] & 8 != 0) {
                                        if (var114 < 0 || var114 >= var34.wid || var125 + 1 < 0 || var125 + 1 >= var34.hei || var34.collisions[var114 + (var125 + 1) * var34.wid] & 1 != 0) {
                                            var43 = var114 >= 0 && var114 < var34.wid && var125 - 1 >= 0 && var125 - 1 < var34.hei && var34.collisions[var114 + (var125 - 1) * var34.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        }
                        if (!var43) {
                            if (by._level == null) {
                                var321 = null;
                            } else {
                                var321 = by._level.map;
                            }
                            var323 = cast(null, Int);
                            var326 = var114 + var125 * var321.wid;
                            if (var326 >= var321.fastSpots.length) {
                                var44 = false;
                            } else {
                                var331 = var321.fastSpots[var326];
                                if (var331 != null) {
                                    if (var323 > 31) {
                                        var335 = var331.high;
                                    } else {
                                        var335 = var331.low;
                                    }
                                    var44 = var335 & 1 << var323 != 0;
                                } else {
                                    var44 = false;
                                }
                            }
                        } else {
                            var44 = true;
                        }
                        var340 = !var44;
                    } else {
                        var340 = true;
                    }
                    if (var340) {
                        var87 = false;
                    } else {
                        var343 = var125 - var105;
                        var344 = var114 - var94;
                        var346 = (var343 < 0 ? -var343 : var343);
                        var348 = (var344 < 0 ? -var344 : var344);
                        var349 = var346 > var348;
                        if (var346 > var348) {
                            var126 = var105;
                            var28 = var94;
                            var29 = var125;
                            var30 = var114;
                        }
                        if (var29 < var126) {
                            var350 = var126;
                            var126 = var29;
                            var29 = var350;
                            var351 = var28;
                            var28 = var30;
                            var30 = var351;
                        }
                        var352 = var29 - var126;
                        var353 = var30 - var28;
                        var355 = Math.floor((var30 - var28 < 0 ? -var353 : var353));
                        var359 = Math.floor(var352 / 2.0);
                        var48 = var28;
                        var49 = (var28 < var30 ? 1 : -1);
                        var360 = true;
                        if (var349) {
                            var51 = var29 + 1;
                            for (var361 in var126...var51) {
                                if (by._level == null) {
                                    var363 = null;
                                } else {
                                    var363 = by._level.map;
                                }
                                if (var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                                    if (var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                                        wid2 = var363.wid;
                                        var382 = var363.collisions[var48 + var361 * var363.wid] & 1 != 0;
                                    } else {
                                        var382 = true;
                                    }
                                    if (var382) {
                                        wid3 = var363.wid;
                                        if (var363.collisions[var48 + var361 * var363.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var396 = null;
                                                } else {
                                                    var396 = by._level.map;
                                                }
                                                if (var48 >= 0 && var48 < var396.wid && var361 >= 0 && var361 < var396.hei) {
                                                    if (var396.collisions[var48 + var361 * var396.wid] & 8 != 0) {
                                                        if (var48 < 0 || var48 >= var396.wid || var361 + 1 < 0 || var361 + 1 >= var396.hei || var396.collisions[var48 + (var361 + 1) * var396.wid] & 1 != 0) {
                                                            var57 = var48 >= 0 && var48 < var396.wid && var361 - 1 >= 0 && var361 - 1 < var396.hei && var396.collisions[var48 + (var361 - 1) * var396.wid] & 512 != 0;
                                                        } else {
                                                            var57 = true;
                                                        }
                                                    } else {
                                                        var57 = false;
                                                    }
                                                } else {
                                                    var57 = false;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = true;
                                        }
                                    } else {
                                        var57 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (by._level == null) {
                                            var396 = null;
                                        } else {
                                            var396 = by._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var396.wid && var361 >= 0 && var361 < var396.hei) {
                                            if (var396.collisions[var48 + var361 * var396.wid] & 8 != 0) {
                                                if (var48 < 0 || var48 >= var396.wid || var361 + 1 < 0 || var361 + 1 >= var396.hei || var396.collisions[var48 + (var361 + 1) * var396.wid] & 1 != 0) {
                                                    var57 = var48 >= 0 && var48 < var396.wid && var361 - 1 >= 0 && var361 - 1 < var396.hei && var396.collisions[var48 + (var361 - 1) * var396.wid] & 512 != 0;
                                                } else {
                                                    var57 = true;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                }
                                if (!var57) {
                                    if (by._level == null) {
                                        var450 = null;
                                    } else {
                                        var450 = by._level.map;
                                    }
                                    var452 = cast(null, Int);
                                    wid4 = var450.wid;
                                    var455 = var48 + var361 * var450.wid;
                                    if (var455 >= var450.fastSpots.length) {
                                        var59 = false;
                                    } else {
                                        var460 = var450.fastSpots[var455];
                                        if (var460 != null) {
                                            if (var452 > 31) {
                                                var464 = var460.high;
                                            } else {
                                                var464 = var460.low;
                                            }
                                            var59 = var464 & 1 << var452 != 0;
                                        } else {
                                            var59 = false;
                                        }
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var360 = false;
                                    break;
                                }
                                var470 = var359 - var355;
                                var359 = var470;
                                if (var470 < 0) {
                                    var48 += var49;
                                    var359 += var352;
                                }
                            }
                        } else {
                            var476 = var29 + 1;
                            for (var477 in var126...var476) {
                                if (by._level == null) {
                                    var479 = null;
                                } else {
                                    var479 = by._level.map;
                                }
                                if (var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei) {
                                    if (var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei) {
                                        wid5 = var479.wid;
                                        var501 = var479.collisions[var477 + var48 * var479.wid] & 1 != 0;
                                    } else {
                                        var501 = true;
                                    }
                                    if (var501) {
                                        wid6 = var479.wid;
                                        if (var479.collisions[var477 + var48 * var479.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var515 = null;
                                                } else {
                                                    var515 = by._level.map;
                                                }
                                                if (var477 >= 0 && var477 < var515.wid && var48 >= 0 && var48 < var515.hei) {
                                                    if (var515.collisions[var477 + var48 * var515.wid] & 8 != 0) {
                                                        if (var477 < 0 || var477 >= var515.wid || var48 + 1 < 0 || var48 + 1 >= var515.hei || var515.collisions[var477 + (var48 + 1) * var515.wid] & 1 != 0) {
                                                            var570 = var477 >= 0 && var477 < var515.wid && var48 - 1 >= 0 && var48 - 1 < var515.hei && var515.collisions[var477 + (var48 - 1) * var515.wid] & 512 != 0;
                                                        } else {
                                                            var570 = true;
                                                        }
                                                    } else {
                                                        var570 = false;
                                                    }
                                                } else {
                                                    var570 = false;
                                                }
                                            } else {
                                                var570 = false;
                                            }
                                        } else {
                                            var570 = true;
                                        }
                                    } else {
                                        var570 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (by._level == null) {
                                            var515 = null;
                                        } else {
                                            var515 = by._level.map;
                                        }
                                        if (var477 >= 0 && var477 < var515.wid && var48 >= 0 && var48 < var515.hei) {
                                            if (var515.collisions[var477 + var48 * var515.wid] & 8 != 0) {
                                                if (var477 < 0 || var477 >= var515.wid || var48 + 1 < 0 || var48 + 1 >= var515.hei || var515.collisions[var477 + (var48 + 1) * var515.wid] & 1 != 0) {
                                                    var570 = var477 >= 0 && var477 < var515.wid && var48 - 1 >= 0 && var48 - 1 < var515.hei && var515.collisions[var477 + (var48 - 1) * var515.wid] & 512 != 0;
                                                } else {
                                                    var570 = true;
                                                }
                                            } else {
                                                var570 = false;
                                            }
                                        } else {
                                            var570 = false;
                                        }
                                    } else {
                                        var570 = false;
                                    }
                                }
                                if (!var570) {
                                    if (by._level == null) {
                                        var572 = null;
                                    } else {
                                        var572 = by._level.map;
                                    }
                                    var574 = cast(null, Int);
                                    wid7 = var572.wid;
                                    var577 = var477 + var48 * var572.wid;
                                    if (var577 >= var572.fastSpots.length) {
                                        var580 = false;
                                    } else {
                                        var583 = var572.fastSpots[var577];
                                        if (var583 != null) {
                                            if (var574 > 31) {
                                                var587 = var583.high;
                                            } else {
                                                var587 = var583.low;
                                            }
                                            var580 = var587 & 1 << var574 != 0;
                                        } else {
                                            var580 = false;
                                        }
                                    }
                                } else {
                                    var580 = true;
                                }
                                if (!var580) {
                                    var360 = false;
                                    break;
                                }
                                var593 = var359 - var355;
                                var359 = var593;
                                if (var593 < 0) {
                                    var48 += var49;
                                    var359 += var352;
                                }
                            }
                        }
                        var87 = var360;
                    }
                } else {
                    var597 = var94;
                    var598 = var105;
                    var599 = var114;
                    var600 = var125;
                    if (false) {
                        var60 = by.isPositionEmptyWithoutOneWay;
                    } else {
                        var60 = by.isPositionEmpty;
                    }
                    if (var60(var94, var105) && var60(var114, var125)) {
                        var604 = var125 - var105;
                        var605 = var114 - var94;
                        var607 = (var604 < 0 ? -var604 : var604);
                        var609 = (var605 < 0 ? -var605 : var605);
                        var610 = var607 > var609;
                        if (var607 > var609) {
                            var597 = var105;
                            var598 = var94;
                            var599 = var125;
                            var600 = var114;
                        }
                        if (var599 < var597) {
                            var611 = var597;
                            var597 = var599;
                            var599 = var611;
                            var612 = var598;
                            var598 = var600;
                            var600 = var612;
                        }
                        var613 = var599 - var597;
                        var614 = var600 - var598;
                        var618 = Math.floor((var600 - var598 < 0 ? -var614 : var614));
                        var622 = Math.floor(var613 / 2.0);
                        var623 = var598;
                        var624 = (var598 < var600 ? 1 : -1);
                        var625 = true;
                        if (var610) {
                            var628 = var599 + 1;
                            for (var629 in var597...var628) {
                                if (!var60(var623, var629)) {
                                    var625 = false;
                                    break;
                                }
                                var632 = var622 - var618;
                                var622 = var632;
                                if (var632 < 0) {
                                    var623 += var624;
                                    var622 += var613;
                                }
                            }
                        } else {
                            var638 = var599 + 1;
                            for (var639 in var597...var638) {
                                if (!var60(var639, var623)) {
                                    var625 = false;
                                    break;
                                }
                                var642 = var622 - var618;
                                var622 = var642;
                                if (var642 < 0) {
                                    var623 += var624;
                                    var622 += var613;
                                }
                            }
                        }
                        var87 = var625;
                    } else {
                        var87 = false;
                    }
                }
            }
        } else {
            var87 = false;
        }
        if (var87) {
            if (this._level == null) {
                var648 = null;
            } else {
                var648 = this._level.map;
            }
            var byCx: Int = by.cx;
            var byCy: Int = by.cy;
            var669 = !(byCx < 0 || byCx >= var648.wid || byCy < 0 || byCy >= var648.hei || var648.collisions[byCx + byCy * var648.wid] & 1 != 0);
        } else {
            var669 = false;
        }
        if (var669) {
            return this.active;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.pickUp(by);
        by.lockControlsS(0.2);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ramasser", null), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        this.icon = null;
    }

    public override function onDropAsLoot(): Void {
        var var43: Int;
        var var20: hxd.res.Sound;
        super.onDropAsLoot();
        var fx2: Fx = this._level.fx;
        var var23: Float = this.cx + this.xr;
        var var33: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.rarity != null) {
            var chance2: Float = (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance;
            var43 = ((cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance >= chance2 ? 15967534 : 2462669);
        } else {
            var43 = 2462669;
        }
        fx2.blueprintPop(var23 * 24.0, var33, var43);
        var var15: Audio = Audio.ME;
        if (this.rarity != null) {
            var chance3: Float = (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance;
            if ((cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance >= chance3) {
                var20 = (cast hxd.Res.get_loader().loadCache("sfx/inter/drop_blueprint_rare.wav", hxd.res.Sound) : hxd.res.Sound);
            } else {
                var20 = (cast hxd.Res.get_loader().loadCache("sfx/inter/drop_blueprint.wav", hxd.res.Sound) : hxd.res.Sound);
            }
        } else {
            var20 = (cast hxd.Res.get_loader().loadCache("sfx/inter/drop_blueprint.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        var15.playUIEvent(var20, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, this.getBackgroundImage(), 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.icon = Icon.createItemIcon(this.itemId, null);
        this._level.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        this.icon.setCenterRatio(0.5, cast 1);
    }

    public function getBackgroundImage(): String {
        if (this.rarity != null) {
            var chance2: Float = (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance;
            if ((cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance >= chance2) {
                return "scrollRare";
            }
        }
        return "scroll";
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function pickUp(h: en.Hero): Void {
        var var29: Room;
        var var30: LevelMap;
        var var70: Bool;
        var var84: Room;
        var var86: LevelMap;
        var gameCd: Cooldown;
        var var102: Float;
        var var45: CdInst;
        var var121: CdInst;
        super.pickUp(h);
        h.setHeadMode(tool.HeadMode.Electric(15834369, 2462669), 0.5, null);
        this._level.fx.pickUpUpgrade(h, 15834369, null);
        if (h.pickBlueprint(this.itemId)) {
            HUD.ME.onBlueprintPick(this.itemId, super.get_globalSprX(), super.get_globalSprY());
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var ii: tool.InventItem = tool.InventItem.fromItem(this.itemId, null);
            var gameLog: LogManager = this._level.game.log;
            var itemId2: String = this.itemId;
            var rarity2: String = this.rarity;
            var hasTag2: Bool = ii.hasTag("InstantBlueprint");
            if (this._level.game.isScoring()) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var30 = this._level.map;
                    }
                    var29 = var30.getRoomAt(this.cx, this.cy);
                }
                var70 = var29.rType == "Boss";
            } else {
                var70 = false;
            }
            gameLog.blueprint(itemId2, rarity2, hasTag2, var70);
        } else {
            h.popError(GetText.inlineL113(Lang.t, "Schéma déjà obtenu (::name::)", { _name: Lang.t.get((cast Data.item.byId.get(this.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).name, null) }), null);
        }
        if (this._level.game.isScoring()) {
            if (this._level == null) {
                var84 = null;
            } else {
                if (this._level == null) {
                    var86 = null;
                } else {
                    var86 = this._level.map;
                }
                var84 = var86.getRoomAt(this.cx, this.cy);
            }
            if (var84.rType == "Boss") {
                gameCd = this._level.game.cd;
                var102 = Math.ffloor(3.0 * this._level.game.cd.baseFps * 1000.0) / 1000.0;
                var45 = gameCd._getCdObject(125829120);
                if (var45 == null || var102 >= var45.frames || !false) {
                    if (var102 <= 0.0) {
                        if (var45 != null) {
                            gameCd.cdList.remove(var45);
                            var45.frames = 0.0;
                            var45.cb = null;
                            gameCd.fastCheck.remove(var45.k);
                        }
                    } else {
                        gameCd.fastCheck.set(125829120, true);
                        if (var45 != null) {
                            var45.frames = var102;
                        } else {
                            gameCd.cdList.push(new CdInst(125829120, var102));
                        }
                    }
                    if (null != null) {
                        if (var102 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var121 = gameCd._getCdObject(125829120);
                            if (var121 == null) {
                                throw 'cannot bind onComplete(${125829120}): cooldown ${125829120} isn\'t running';
                            }
                            var121.cb = null;
                        }
                    }
                }
            }
        }
        super.destroy();
    }

    public override function postUpdate(): Void {
        var var52: Float;
        var var59: Float;
        var var14: LevelMap;
        var var68: LevelMap;
        var cx2: Int;
        var var71: Int;
        var yr2: Float;
        var var18: LevelMap;
        var var24: Bool;
        var var98: LevelMap;
        var var100: Int;
        var var101: Int;
        var var30: Bool;
        var var124: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var140: Bool;
        var chance2: Float;
        var var169: Int;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var y2: Float = spr2.y;
        var var4: Float = -4.0 + Math.cos(this.__uid + pr.Game.ME.ftime * 0.03) * 2.0;
        spr2.posChanged = true;
        spr2.y = y2 + var4;
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        if (this.spr != null) {
            var52 = this.spr.x;
        } else {
            var52 = (this.cx + this.xr) * 24.0;
        }
        icon2.x = var52;
        icon2.posChanged = true;
        if (this.spr != null) {
            var59 = this.spr.y;
        } else {
            var59 = (this.cy + this.yr) * 24.0;
        }
        icon2.y = var59 - 3.0;
        if (this.active) {
            if (this._level != null) {
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                if (var14 != null) {
                    if (this._level == null) {
                        var68 = null;
                    } else {
                        var68 = this._level.map;
                    }
                    cx2 = this.cx;
                    var71 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var68.wid || var71 < 0 || var71 >= var68.hei || var68.collisions[cx2 + var71 * var68.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var18 = null;
                        } else {
                            var18 = this._level.map;
                        }
                        var4 = var18.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var4 && this.dy == 0.0) {
                            var24 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = this._level.map;
                                }
                                var100 = this.cx;
                                var101 = this.cy;
                                var24 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var100 = this.cx;
                            var101 = this.cy;
                            var24 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (var24) {
            var cd2: tool.Cooldown = this.cd;
            var var118: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var30 = true;
            } else {
                var124 = Math.ffloor(var118 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var124 >= get2.frames || !false) {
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
                            cdInst = new tool.Cooldown.CdInst(146800640, var124);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var30 = false;
            }
            var140 = !var30;
        } else {
            var140 = false;
        }
        if (var140) {
            var fx2: Fx = this._level.fx;
            var var146: Float = this.cx + this.xr;
            var var158: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this.rarity != null) {
                chance2 = (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance;
                var169 = ((cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).chance >= chance2 ? 15967534 : 2462669);
            } else {
                var169 = 2462669;
            }
            fx2.blueprintShine(var146 * 24.0, var158, var169);
        }
    }

    public override function fixedUpdate(): Void {
        var var3: LevelMap;
        var var18: Float;
        var cdInst: tool.Cooldown.CdInst;
        var item2: h2d.col.IPoint;
        var var10: LevelMap;
        var x2: Int;
        var y2: Int;
        var var127: Bool;
        var item3: h2d.col.IPoint;
        var var151: LevelMap;
        var x3: Int;
        var var156: Int;
        var var159: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var199: Float;
        var x4: Int;
        var var206: Float;
        var y3: Int;
        var var36: Float;
        var var210: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var var239: tool.DecisionHelper.DecisionElement;
        var pt: h2d.col.IPoint;
        var var269: LevelMap;
        var var272: LevelMap;
        var cx3: Int;
        var var277: Int;
        var yr2: Float;
        var var34: LevelMap;
        var var326: Bool;
        var var306: LevelMap;
        var var308: Int;
        var var309: Int;
        var var50: Bool;
        var var338: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var358: Bool;
        var var376: LevelMap;
        var var379: LevelMap;
        var eCx: Int;
        var var384: Int;
        var eYr: Float;
        var var404: LevelMap;
        var var438: Bool;
        var var418: LevelMap;
        var var420: Int;
        var var421: Int;
        var var439: Bool;
        var eCd: tool.Cooldown;
        var var468: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var497: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var518: LevelMap;
        var var530: Bool;
        var var536: Int;
        var item6: h2d.col.IPoint;
        var var564: LevelMap;
        var x5: Int;
        var y4: Int;
        var var584: Bool;
        var item7: h2d.col.IPoint;
        var var610: Float;
        var var618: Float;
        var var622: Float;
        var var625: Float;
        var var628: tool.DecisionHelper.DecisionElement;
        var item8: h2d.col.IPoint;
        var var656: LevelMap;
        var x6: Int;
        var var661: Int;
        var var664: tool.DecisionHelper.DecisionElement;
        var var705: tool.DecisionHelper.DecisionElement;
        var var718: Int;
        super.fixedUpdate();
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var3.wid || cy2 < 0 || cy2 >= var3.hei || var3.collisions[cx2 + cy2 * var3.wid] & 1 != 0 && !this.cd.fastCheck.exists(465567744)) {
            var cd2: tool.Cooldown = this.cd;
            var18 = Math.ffloor(this.cd.baseFps * 1000.0);
            var18 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(465567744);
            if (get2 == null || var18 >= get2.frames || !false) {
                if (var18 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var18;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(465567744, var18);
                        cd2.fastCheck.set(465567744, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, 15) : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var100 in 0...dhElementsCount) {
                if (!dh.all[var100].out) {
                    item2 = dh.all[var100].item;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    x2 = item2.x;
                    y2 = item2.y;
                    var127 = !!(x2 < 0 || x2 >= var10.wid || y2 < 0 || y2 >= var10.hei || var10.collisions[x2 + y2 * var10.wid] & 1 != 0);
                } else {
                    var127 = false;
                }
                if (var127) {
                    dh.all[var100].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var136 in 0...dhElementsCount2) {
                if (!dh.all[var136].out) {
                    item3 = dh.all[var136].item;
                    if (this._level == null) {
                        var151 = null;
                    } else {
                        var151 = this._level.map;
                    }
                    x3 = item3.x;
                    var156 = item3.y + 1;
                    var159 = dh.all[var136];
                    var159.score += (x3 < 0 || x3 >= var151.wid || var156 < 0 || var156 >= var151.hei || var151.collisions[x3 + var156 * var151.wid] & 1 != 0 ? 5.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var183 in 0...dhElementsCount3) {
                if (!dh.all[var183].out) {
                    item4 = dh.all[var183].item;
                    var199 = this.cx + this.xr;
                    var18 = this.cy;
                    var18 += this.yr;
                    var18 -= 0.020833333333333332 * this.hei;
                    x4 = item4.x;
                    var206 = item4.x + 0.5;
                    y3 = item4.y;
                    var36 = item4.y;
                    var36 += 0.5;
                    var210 = dh.all[var183];
                    var210.score += -Math.sqrt((var199 - var206) * (var199 - var206) + (var18 - var36) * (var18 - var36));
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var223 in 0...dhElementsCount4) {
                if (!dh.all[var223].out) {
                    item5 = dh.all[var223].item;
                    var239 = dh.all[var223];
                    var239.score += (this._level.game.hero != null && this._level.game.hero.sightCheckCase(item5.x, item5.y, false, null) ? 3.0 : 0.0);
                }
            }
            pt = dh.getBest();
            if (pt != null) {
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                if (this._level.game.hero != null) {
                    super.setPosCase(this._level.game.hero.cx, this._level.game.hero.cy, null, null);
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var269 = null;
            } else {
                var269 = this._level.map;
            }
            if (var269 != null) {
                if (this._level == null) {
                    var272 = null;
                } else {
                    var272 = this._level.map;
                }
                cx3 = this.cx;
                var277 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var272.wid || var277 < 0 || var277 >= var272.hei || var272.collisions[cx3 + var277 * var272.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var34 = null;
                    } else {
                        var34 = this._level.map;
                    }
                    var18 = var34.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var18 && this.dy == 0.0) {
                        var326 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var306 = null;
                            } else {
                                var306 = this._level.map;
                            }
                            var308 = this.cx;
                            var309 = this.cy;
                            var326 = var308 >= 0 && var308 < var306.wid && var309 >= 0 && var309 < var306.hei && var306.collisions[var308 + var309 * var306.wid] & 512 != 0;
                        } else {
                            var326 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var306 = null;
                        } else {
                            var306 = this._level.map;
                        }
                        var308 = this.cx;
                        var309 = this.cy;
                        var326 = var308 >= 0 && var308 < var306.wid && var309 >= 0 && var309 < var306.hei && var306.collisions[var308 + var309 * var306.wid] & 512 != 0;
                    } else {
                        var326 = false;
                    }
                }
            } else {
                var326 = false;
            }
        } else {
            var326 = false;
        }
        if (var326) {
            var cd3: tool.Cooldown = this.cd;
            var var330: Float = 0.35 * this.cd.baseFps;
            if (cd3.fastCheck.exists(467664896)) {
                var50 = true;
            } else {
                var338 = Math.ffloor(var330 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(467664896);
                if (get3 == null || var338 >= get3.frames || !false) {
                    if (var338 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var338;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(467664896, var338);
                            cd3.fastCheck.set(467664896, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var50 = false;
            }
            var358 = !var50;
        } else {
            var358 = false;
        }
        if (var358) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                if (this.cx == e.cx && this.cy == e.cy) {
                    if (e._level != null) {
                        if (e._level == null) {
                            var376 = null;
                        } else {
                            var376 = e._level.map;
                        }
                        if (var376 != null) {
                            if (e._level == null) {
                                var379 = null;
                            } else {
                                var379 = e._level.map;
                            }
                            eCx = e.cx;
                            var384 = e.cy + 1;
                            if (eCx < 0 || eCx >= var379.wid || var384 < 0 || var384 >= var379.hei || var379.collisions[eCx + var384 * var379.wid] & 1 != 0) {
                                eYr = e.yr;
                                if (e._level == null) {
                                    var404 = null;
                                } else {
                                    var404 = e._level.map;
                                }
                                var36 = e.xr;
                                var36 = var404.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                                if (eYr >= var36 && e.dy == 0.0) {
                                    var438 = true;
                                } else {
                                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                        if (e._level == null) {
                                            var418 = null;
                                        } else {
                                            var418 = e._level.map;
                                        }
                                        var420 = e.cx;
                                        var421 = e.cy;
                                        var438 = var420 >= 0 && var420 < var418.wid && var421 >= 0 && var421 < var418.hei && var418.collisions[var420 + var421 * var418.wid] & 512 != 0;
                                    } else {
                                        var438 = false;
                                    }
                                }
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var418 = null;
                                    } else {
                                        var418 = e._level.map;
                                    }
                                    var420 = e.cx;
                                    var421 = e.cy;
                                    var438 = var420 >= 0 && var420 < var418.wid && var421 >= 0 && var421 < var418.hei && var418.collisions[var420 + var421 * var418.wid] & 512 != 0;
                                } else {
                                    var438 = false;
                                }
                            }
                        } else {
                            var438 = false;
                        }
                    } else {
                        var438 = false;
                    }
                    var439 = !var438;
                } else {
                    var439 = true;
                }
                if (!var439) {
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    super.bump(this.dir * 0.25 * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    eCd = e.cd;
                    var468 = Math.ffloor(0.4 * e.cd.baseFps * 1000.0) / 1000.0;
                    get4 = eCd.fastCheck.get(467664896);
                    if (get4 == null || var468 >= get4.frames || !false) {
                        if (var468 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                eCd.cdList.remove(get4);
                                get4.frames = 0.0;
                                eCd.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var468;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(467664896, var468);
                                eCd.fastCheck.set(467664896, cdInst3);
                                eCd.cdList.push(cdInst3);
                            }
                        }
                    }
                    cd4 = this.cd;
                    var497 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(467664896);
                    if (get5 != null && var497 < get5.frames && false) {
                        continue;
                    }
                    if (var497 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var497;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(467664896, var497);
                            cd4.fastCheck.set(467664896, cdInst4);
                            cd4.cdList.push(cdInst4);
                        }
                    }
                }
            }
        }
        if (this._level == null) {
            var518 = null;
        } else {
            var518 = this._level.map;
        }
        var var527: Int = this.cx + (this.cy - 8) * var518.wid;
        if (var527 >= var518.fastSpots.length) {
            var530 = false;
        } else {
            var var56: SpotFlags = var518.fastSpots[var527];
            if (var56 != null) {
                if (31 < 12) {
                    var536 = var56.high;
                } else {
                    var536 = var56.low;
                }
                var530 = var536 & 1 << 12 != 0;
            } else {
                var530 = false;
            }
        }
        if (var530) {
            var dh1: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<Dynamic>));
            var dh1ElementsCount: Int = dh1.elementsCount;
            for (var549 in 0...dh1ElementsCount) {
                if (!dh1.all[var549].out) {
                    item6 = dh1.all[var549].item;
                    if (this._level == null) {
                        var564 = null;
                    } else {
                        var564 = this._level.map;
                    }
                    x5 = item6.x;
                    y4 = item6.y;
                    var584 = !!(x5 < 0 || x5 >= var564.wid || y4 < 0 || y4 >= var564.hei || var564.collisions[x5 + y4 * var564.wid] & 1 != 0);
                } else {
                    var584 = false;
                }
                if (var584) {
                    dh1.all[var549].out = true;
                }
            }
            var dh1ElementsCount2: Int = dh1.elementsCount;
            for (var593 in 0...dh1ElementsCount2) {
                if (!dh1.all[var593].out) {
                    item7 = dh1.all[var593].item;
                    var610 = this.cx + this.xr;
                    var618 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var622 = item7.x + 0.5;
                    var625 = item7.y + 0.5;
                    var628 = dh1.all[var593];
                    var628.score += -Math.sqrt((var610 - var622) * (var610 - var622) + (var618 - var625) * (var618 - var625));
                }
            }
            var dh1ElementsCount3: Int = dh1.elementsCount;
            for (var641 in 0...dh1ElementsCount3) {
                if (!dh1.all[var641].out) {
                    item8 = dh1.all[var641].item;
                    if (this._level == null) {
                        var656 = null;
                    } else {
                        var656 = this._level.map;
                    }
                    x6 = item8.x;
                    var661 = item8.y + 1;
                    var664 = dh1.all[var641];
                    var664.score += (x6 < 0 || x6 >= var656.wid || var661 < 0 || var661 >= var656.hei || var656.collisions[x6 + var661 * var656.wid] & 1 != 0 ? 10.0 : 0.0);
                }
            }
            var dh1ElementsCount4: Int = dh1.elementsCount;
            for (var689 in 0...dh1ElementsCount4) {
                if (!dh1.all[var689].out) {
                    dh1.all[var689].item;
                    var705 = dh1.all[var689];
                    var705.score += Math.random() * 2.0;
                }
            }
            pt = dh1.getBest();
            if (pt != null) {
                var718 = (this.dir * -1 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var718) {
                    this.onDirChange(var718);
                }
                this.dir = var718;
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Blueprint.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.Blueprint.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var itemId2: String = this.itemId;
        if (itemId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(itemId2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var rarity2: String = this.rarity;
        if (rarity2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(rarity2, null);
            var var66: Int = ofString3.length + 1;
            if (var66 >= 0 && var66 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var66;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var66);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("itemId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("rarity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.Blueprint.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.active = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var11 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.itemId = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var26: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var28: Int = input3.get(inPos3);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var28 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var28 - 1, null);
            __ctx.inPos += var28 - 1;
        }
        this.rarity = v0;
    }
}
