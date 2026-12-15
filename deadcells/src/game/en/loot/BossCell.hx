// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import ui.BossCell as Pkg_libs_Cooldown_BossCell;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class BossCell extends en.Loot {
    public static var __eclids: Array<Int> = [13790, 35645, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.BossCell);

    public var item: tool.InventItem;
    public var c: Pkg_libs_Cooldown_BossCell;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String) {
        var var36: Int;
        super(lvl, x, y);
        this.item = tool.InventItem.fromItem(k, null);
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = true;
        this.tailColor = 16749082;
        this.magnetMaxDurationS = 1.0;
        this.activationPriority = 9.0;
        super.lockFor(0.8 + Math.random() * 0.3999999999999999);
        this.hei = 33.599999999999994;
        this.radius = 13.200000000000001;
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.needSightToMagnet = true;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var36 = this.dir;
        } else {
            var36 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.dx = -var36 * 0.2;
        this.dy = -0.4;
        super.lockFor(99999.0);
        this.frict = 0.9;
        this.isAlwaysUpdated = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.BossCell {
        var e: en.loot.BossCell = new en.loot.BossCell(lvl, x, y, k);
        e.init();
        return e;
    }

    public override function onTouchGround(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var dy2: Float = this.dy;
        this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * 0.7;
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(631242752);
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
                    cdInst = new tool.Cooldown.CdInst(631242752, var24);
                    cd2.fastCheck.set(631242752, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.c = new Pkg_libs_Cooldown_BossCell(this._level.game);
        this._level.scroller.addChildAt(this.c.root, Const.DP_FOREGROUND);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var60: Bool;
        var var3: Null<Int>;
        var var4: Entity;
        var var12: Bool;
        var var8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var127: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var213: LevelMap;
        var var215: Int;
        var var218: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var223: Int;
        var var229: LevelMap;
        var var34: LevelMap;
        var var42: Bool;
        var var320: LevelMap;
        var var322: Int;
        var var325: Int;
        var var43: Bool;
        var var330: SpotFlags;
        var var334: Int;
        var var339: Bool;
        var var349: Int;
        var var350: Int;
        var var50: Int;
        var var362: LevelMap;
        var wid2: Int;
        var var381: Bool;
        var wid3: Int;
        var var395: LevelMap;
        var var56: Bool;
        var var449: LevelMap;
        var var451: Int;
        var wid4: Int;
        var var454: Int;
        var var58: Bool;
        var var459: SpotFlags;
        var var463: Int;
        var var469: Int;
        var var475: Int;
        var var478: LevelMap;
        var wid5: Int;
        var var500: Bool;
        var wid6: Int;
        var var514: LevelMap;
        var var569: Bool;
        var var571: LevelMap;
        var var573: Int;
        var wid7: Int;
        var var576: Int;
        var var579: Bool;
        var var582: SpotFlags;
        var var586: Int;
        var var592: Int;
        var var59: ((Int, Int) -> Bool);
        var var604: Int;
        var var606: Int;
        var var631: Int;
        var var641: Int;
        if (!this.magneting) {
            var60 = false;
            var3 = null;
            var4 = by;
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
        } else {
            return false;
        }
        if (var12) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var93: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var104: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var113: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var124: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var3 != null) {
            var var125: Int = var93;
            var var28: Int = var104;
            var var29: Int = var113;
            var var30: Int = var124;
            if (by._level == null) {
                var127 = null;
            } else {
                var127 = by._level.map;
            }
            if (var93 >= 0 && var93 < var127.wid && var104 >= 0 && var104 < var127.hei) {
                if (var93 < 0 || var93 >= var127.wid || var104 < 0 || var104 >= var127.hei || var127.collisions[var93 + var104 * var127.wid] & 1 != 0 && var127.collisions[var93 + var104 * var127.wid] & 4 == 0) {
                    if (var60) {
                        if (by._level == null) {
                            var15 = null;
                        } else {
                            var15 = by._level.map;
                        }
                        if (var93 >= 0 && var93 < var15.wid && var104 >= 0 && var104 < var15.hei) {
                            if (var15.collisions[var93 + var104 * var15.wid] & 8 != 0) {
                                if (var93 < 0 || var93 >= var15.wid || var104 + 1 < 0 || var104 + 1 >= var15.hei || var15.collisions[var93 + (var104 + 1) * var15.wid] & 1 != 0) {
                                    var36 = var93 >= 0 && var93 < var15.wid && var104 - 1 >= 0 && var104 - 1 < var15.hei && var15.collisions[var93 + (var104 - 1) * var15.wid] & 512 != 0;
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
                if (var60) {
                    if (by._level == null) {
                        var15 = null;
                    } else {
                        var15 = by._level.map;
                    }
                    if (var93 >= 0 && var93 < var15.wid && var104 >= 0 && var104 < var15.hei) {
                        if (var15.collisions[var93 + var104 * var15.wid] & 8 != 0) {
                            if (var93 < 0 || var93 >= var15.wid || var104 + 1 < 0 || var104 + 1 >= var15.hei || var15.collisions[var93 + (var104 + 1) * var15.wid] & 1 != 0) {
                                var36 = var93 >= 0 && var93 < var15.wid && var104 - 1 >= 0 && var104 - 1 < var15.hei && var15.collisions[var93 + (var104 - 1) * var15.wid] & 512 != 0;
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
                    var213 = null;
                } else {
                    var213 = by._level.map;
                }
                var215 = cast(var3, Int);
                var218 = var93 + var104 * var213.wid;
                if (var218 >= var213.fastSpots.length) {
                    var39 = false;
                } else {
                    var40 = var213.fastSpots[var218];
                    if (var40 != null) {
                        if (var215 > 31) {
                            var223 = var40.high;
                        } else {
                            var223 = var40.low;
                        }
                        var39 = var223 & 1 << var215 != 0;
                    } else {
                        var39 = false;
                    }
                }
            } else {
                var39 = true;
            }
            if (var39) {
                if (by._level == null) {
                    var229 = null;
                } else {
                    var229 = by._level.map;
                }
                if (var113 >= 0 && var113 < var229.wid && var124 >= 0 && var124 < var229.hei) {
                    if (var113 < 0 || var113 >= var229.wid || var124 < 0 || var124 >= var229.hei || var229.collisions[var113 + var124 * var229.wid] & 1 != 0 && var229.collisions[var113 + var124 * var229.wid] & 4 == 0) {
                        if (var60) {
                            if (by._level == null) {
                                var34 = null;
                            } else {
                                var34 = by._level.map;
                            }
                            if (var113 >= 0 && var113 < var34.wid && var124 >= 0 && var124 < var34.hei) {
                                if (var34.collisions[var113 + var124 * var34.wid] & 8 != 0) {
                                    if (var113 < 0 || var113 >= var34.wid || var124 + 1 < 0 || var124 + 1 >= var34.hei || var34.collisions[var113 + (var124 + 1) * var34.wid] & 1 != 0) {
                                        var42 = var113 >= 0 && var113 < var34.wid && var124 - 1 >= 0 && var124 - 1 < var34.hei && var34.collisions[var113 + (var124 - 1) * var34.wid] & 512 != 0;
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = true;
                    }
                } else {
                    if (var60) {
                        if (by._level == null) {
                            var34 = null;
                        } else {
                            var34 = by._level.map;
                        }
                        if (var113 >= 0 && var113 < var34.wid && var124 >= 0 && var124 < var34.hei) {
                            if (var34.collisions[var113 + var124 * var34.wid] & 8 != 0) {
                                if (var113 < 0 || var113 >= var34.wid || var124 + 1 < 0 || var124 + 1 >= var34.hei || var34.collisions[var113 + (var124 + 1) * var34.wid] & 1 != 0) {
                                    var42 = var113 >= 0 && var113 < var34.wid && var124 - 1 >= 0 && var124 - 1 < var34.hei && var34.collisions[var113 + (var124 - 1) * var34.wid] & 512 != 0;
                                } else {
                                    var42 = true;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = false;
                    }
                }
                if (!var42) {
                    if (by._level == null) {
                        var320 = null;
                    } else {
                        var320 = by._level.map;
                    }
                    var322 = cast(var3, Int);
                    var325 = var113 + var124 * var320.wid;
                    if (var325 >= var320.fastSpots.length) {
                        var43 = false;
                    } else {
                        var330 = var320.fastSpots[var325];
                        if (var330 != null) {
                            if (var322 > 31) {
                                var334 = var330.high;
                            } else {
                                var334 = var330.low;
                            }
                            var43 = var334 & 1 << var322 != 0;
                        } else {
                            var43 = false;
                        }
                    }
                } else {
                    var43 = true;
                }
                var339 = !var43;
            } else {
                var339 = true;
            }
            if (var339) {
                return false;
            }
            var var342: Int = var124 - var104;
            var var343: Int = var113 - var93;
            var var345: Int = (var342 < 0 ? -var342 : var342);
            var var347: Int = (var343 < 0 ? -var343 : var343);
            var var348: Bool = var345 > var347;
            if (var345 > var347) {
                var125 = var104;
                var28 = var93;
                var29 = var124;
                var30 = var113;
            }
            if (var29 < var125) {
                var349 = var125;
                var125 = var29;
                var29 = var349;
                var350 = var28;
                var28 = var30;
                var30 = var350;
            }
            var var351: Int = var29 - var125;
            var var352: Int = var30 - var28;
            var var354: Int = Math.floor((var30 - var28 < 0 ? -var352 : var352));
            var var358: Int = Math.floor(var351 / 2.0);
            var var47: Int = var28;
            var var48: Int = (var28 < var30 ? 1 : -1);
            var var359: Bool = true;
            if (var348) {
                var50 = var29 + 1;
                for (var360 in var125...var50) {
                    if (var4._level == null) {
                        var362 = null;
                    } else {
                        var362 = var4._level.map;
                    }
                    if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                        if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                            wid2 = var362.wid;
                            var381 = var362.collisions[var47 + var360 * var362.wid] & 1 != 0;
                        } else {
                            var381 = true;
                        }
                        if (var381) {
                            wid3 = var362.wid;
                            if (var362.collisions[var47 + var360 * var362.wid] & 4 == 0) {
                                if (var60) {
                                    if (var4._level == null) {
                                        var395 = null;
                                    } else {
                                        var395 = var4._level.map;
                                    }
                                    if (var47 >= 0 && var47 < var395.wid && var360 >= 0 && var360 < var395.hei) {
                                        if (var395.collisions[var47 + var360 * var395.wid] & 8 != 0) {
                                            if (var47 < 0 || var47 >= var395.wid || var360 + 1 < 0 || var360 + 1 >= var395.hei || var395.collisions[var47 + (var360 + 1) * var395.wid] & 1 != 0) {
                                                var56 = var47 >= 0 && var47 < var395.wid && var360 - 1 >= 0 && var360 - 1 < var395.hei && var395.collisions[var47 + (var360 - 1) * var395.wid] & 512 != 0;
                                            } else {
                                                var56 = true;
                                            }
                                        } else {
                                            var56 = false;
                                        }
                                    } else {
                                        var56 = false;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = true;
                            }
                        } else {
                            var56 = true;
                        }
                    } else {
                        if (var60) {
                            if (var4._level == null) {
                                var395 = null;
                            } else {
                                var395 = var4._level.map;
                            }
                            if (var47 >= 0 && var47 < var395.wid && var360 >= 0 && var360 < var395.hei) {
                                if (var395.collisions[var47 + var360 * var395.wid] & 8 != 0) {
                                    if (var47 < 0 || var47 >= var395.wid || var360 + 1 < 0 || var360 + 1 >= var395.hei || var395.collisions[var47 + (var360 + 1) * var395.wid] & 1 != 0) {
                                        var56 = var47 >= 0 && var47 < var395.wid && var360 - 1 >= 0 && var360 - 1 < var395.hei && var395.collisions[var47 + (var360 - 1) * var395.wid] & 512 != 0;
                                    } else {
                                        var56 = true;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = false;
                            }
                        } else {
                            var56 = false;
                        }
                    }
                    if (!var56) {
                        if (var4._level == null) {
                            var449 = null;
                        } else {
                            var449 = var4._level.map;
                        }
                        var451 = cast(var3, Int);
                        wid4 = var449.wid;
                        var454 = var47 + var360 * var449.wid;
                        if (var454 >= var449.fastSpots.length) {
                            var58 = false;
                        } else {
                            var459 = var449.fastSpots[var454];
                            if (var459 != null) {
                                if (var451 > 31) {
                                    var463 = var459.high;
                                } else {
                                    var463 = var459.low;
                                }
                                var58 = var463 & 1 << var451 != 0;
                            } else {
                                var58 = false;
                            }
                        }
                    } else {
                        var58 = true;
                    }
                    if (!var58) {
                        var359 = false;
                        break;
                    }
                    var469 = var358 - var354;
                    var358 = var469;
                    if (var469 < 0) {
                        var47 += var48;
                        var358 += var351;
                    }
                }
            } else {
                var475 = var29 + 1;
                for (var476 in var125...var475) {
                    if (var4._level == null) {
                        var478 = null;
                    } else {
                        var478 = var4._level.map;
                    }
                    if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                        if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                            wid5 = var478.wid;
                            var500 = var478.collisions[var476 + var47 * var478.wid] & 1 != 0;
                        } else {
                            var500 = true;
                        }
                        if (var500) {
                            wid6 = var478.wid;
                            if (var478.collisions[var476 + var47 * var478.wid] & 4 == 0) {
                                if (var60) {
                                    if (var4._level == null) {
                                        var514 = null;
                                    } else {
                                        var514 = var4._level.map;
                                    }
                                    if (var476 >= 0 && var476 < var514.wid && var47 >= 0 && var47 < var514.hei) {
                                        if (var514.collisions[var476 + var47 * var514.wid] & 8 != 0) {
                                            if (var476 < 0 || var476 >= var514.wid || var47 + 1 < 0 || var47 + 1 >= var514.hei || var514.collisions[var476 + (var47 + 1) * var514.wid] & 1 != 0) {
                                                var569 = var476 >= 0 && var476 < var514.wid && var47 - 1 >= 0 && var47 - 1 < var514.hei && var514.collisions[var476 + (var47 - 1) * var514.wid] & 512 != 0;
                                            } else {
                                                var569 = true;
                                            }
                                        } else {
                                            var569 = false;
                                        }
                                    } else {
                                        var569 = false;
                                    }
                                } else {
                                    var569 = false;
                                }
                            } else {
                                var569 = true;
                            }
                        } else {
                            var569 = true;
                        }
                    } else {
                        if (var60) {
                            if (var4._level == null) {
                                var514 = null;
                            } else {
                                var514 = var4._level.map;
                            }
                            if (var476 >= 0 && var476 < var514.wid && var47 >= 0 && var47 < var514.hei) {
                                if (var514.collisions[var476 + var47 * var514.wid] & 8 != 0) {
                                    if (var476 < 0 || var476 >= var514.wid || var47 + 1 < 0 || var47 + 1 >= var514.hei || var514.collisions[var476 + (var47 + 1) * var514.wid] & 1 != 0) {
                                        var569 = var476 >= 0 && var476 < var514.wid && var47 - 1 >= 0 && var47 - 1 < var514.hei && var514.collisions[var476 + (var47 - 1) * var514.wid] & 512 != 0;
                                    } else {
                                        var569 = true;
                                    }
                                } else {
                                    var569 = false;
                                }
                            } else {
                                var569 = false;
                            }
                        } else {
                            var569 = false;
                        }
                    }
                    if (!var569) {
                        if (var4._level == null) {
                            var571 = null;
                        } else {
                            var571 = var4._level.map;
                        }
                        var573 = cast(var3, Int);
                        wid7 = var571.wid;
                        var576 = var476 + var47 * var571.wid;
                        if (var576 >= var571.fastSpots.length) {
                            var579 = false;
                        } else {
                            var582 = var571.fastSpots[var576];
                            if (var582 != null) {
                                if (var573 > 31) {
                                    var586 = var582.high;
                                } else {
                                    var586 = var582.low;
                                }
                                var579 = var586 & 1 << var573 != 0;
                            } else {
                                var579 = false;
                            }
                        }
                    } else {
                        var579 = true;
                    }
                    if (!var579) {
                        var359 = false;
                        break;
                    }
                    var592 = var358 - var354;
                    var358 = var592;
                    if (var592 < 0) {
                        var47 += var48;
                        var358 += var351;
                    }
                }
            }
            return var359;
        }
        var var596: Int = var93;
        var var597: Int = var104;
        var var598: Int = var113;
        var var599: Int = var124;
        if (var60) {
            var59 = by.isPositionEmptyWithoutOneWay;
        } else {
            var59 = by.isPositionEmpty;
        }
        if (var59(var93, var104) && var59(var113, var124)) {
            var var603: Int = var124 - var104;
            var604 = var113 - var93;
            var606 = (var603 < 0 ? -var603 : var603);
        } else {
            return false;
        }
        var var608: Int = (var604 < 0 ? -var604 : var604);
        var var609: Bool = var606 > var608;
        if (var606 > var608) {
            var596 = var104;
            var597 = var93;
            var598 = var124;
            var599 = var113;
        }
        if (var598 < var596) {
            var var610: Int = var596;
            var596 = var598;
            var598 = var610;
            var var611: Int = var597;
            var597 = var599;
            var599 = var611;
        }
        var var612: Int = var598 - var596;
        var var613: Int = var599 - var597;
        var var617: Int = Math.floor((var599 - var597 < 0 ? -var613 : var613));
        var var621: Int = Math.floor(var612 / 2.0);
        var var622: Int = var597;
        var var623: Int = (var597 < var599 ? 1 : -1);
        var var624: Bool = true;
        if (var609) {
            var var627: Int = var598 + 1;
            for (var628 in var596...var627) {
                if (!var59(var622, var628)) {
                    var624 = false;
                    break;
                }
                var631 = var621 - var617;
                var621 = var631;
                if (var631 < 0) {
                    var622 += var623;
                    var621 += var612;
                }
            }
        } else {
            var var637: Int = var598 + 1;
            for (var638 in var596...var637) {
                if (!var59(var638, var622)) {
                    var624 = false;
                    break;
                }
                var641 = var621 - var617;
                var621 = var641;
                if (var641 < 0) {
                    var622 += var623;
                    var621 += var612;
                }
            }
        }
        return var624;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.pickUp(by);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Absorber", null), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.c.destroyed = true;
        this.c = null;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.pickItem(this, this.item, (_arg) -> this.destroy());
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cRoot: h2d.Layers = this.c.root;
        cRoot.posChanged = true;
        cRoot.x = (this.cx + this.xr) * 24.0;
        var cRoot2: h2d.Layers = this.c.root;
        var var32: Float = (this.cy + this.yr) * 24.0 - 16.0 + 3.0 * Math.cos(pr.Game.ME.ftime * 0.03);
        cRoot2.posChanged = true;
        cRoot2.y = var32;
        this.c.root.set_visible(this.visible);
        var cRoot3: h2d.Layers = this.c.root;
        var var44: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        cRoot3.posChanged = true;
        cRoot3.scaleX = var44;
        cRoot3.posChanged = true;
        cRoot3.scaleY = var44;
        if (this.cd.fastCheck.exists(413138944)) {
            var cRoot4: h2d.Layers = this.c.root;
            var var62: Float = cRoot4.x + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot4.posChanged = true;
            cRoot4.x = var62;
            var cRoot5: h2d.Layers = this.c.root;
            var var78: Float = cRoot5.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot5.posChanged = true;
            cRoot5.y = var78;
        }
    }

    public override function fixedUpdate(): Void {
        var var12: Bool;
        var var78: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var94: Bool;
        var var10: Float;
        var var121: CdInst;
        var var35: LevelMap;
        var var40: LevelMap;
        var var172: LevelMap;
        var cx3: Int;
        var var177: Int;
        var yr2: Float;
        var var44: LevelMap;
        var var224: Bool;
        var var206: LevelMap;
        var var208: Int;
        var var209: Int;
        var var226: LevelMap;
        var var233: Int;
        var var236: Bool;
        var var51: SpotFlags;
        var var241: Int;
        var var246: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var item2: h2d.col.IPoint;
        var var297: LevelMap;
        var x2: Int;
        var y2: Int;
        var var319: LevelMap;
        var x3: Int;
        var var324: Int;
        var var340: Bool;
        var var342: LevelMap;
        var var349: Int;
        var var59: Bool;
        var var354: SpotFlags;
        var var358: Int;
        var var363: Bool;
        var var366: Bool;
        var item3: h2d.col.IPoint;
        var var393: Float;
        var var400: Float;
        var var404: Float;
        var var407: Float;
        var var410: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var439: tool.DecisionHelper.DecisionElement;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(631242752) && !pr.Game.ME.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var72: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(633339904)) {
                var12 = true;
            } else {
                var78 = Math.ffloor(var72 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(633339904);
                if (get2 == null || !(var78 < get2.frames) || !false) {
                    if (var78 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var78;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(633339904, var78);
                            cd2.fastCheck.set(633339904, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var94 = !var12;
        } else {
            var94 = false;
        }
        if (var94) {
            var gc: GameCinematic = new GameCinematic();
            var hero: en.Hero = pr.Game.ME.hero;
            var gcCd: Cooldown = gc.cd;
            var10 = Math.ffloor(5.0 * gc.cd.baseFps * 1000.0);
            var10 /= 1000.0;
            var var25: CdInst = gcCd._getCdObject(213909504);
            if (var25 == null || !(var10 < var25.frames) || !false) {
                if (var10 <= 0.0) {
                    if (var25 != null) {
                        gcCd.cdList.remove(var25);
                        var25.frames = 0.0;
                        var25.cb = null;
                        gcCd.fastCheck.remove(var25.k);
                    }
                } else {
                    gcCd.fastCheck.set(213909504, true);
                    if (var25 != null) {
                        var25.frames = var10;
                    } else {
                        gcCd.cdList.push(new CdInst(213909504, var10));
                    }
                }
                if (null != null) {
                    if (var10 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var121 = gcCd._getCdObject(213909504);
                        if (var121 == null) {
                            throw 'cannot bind onComplete(${213909504}): cooldown ${213909504} isn\'t running';
                        }
                        var121.cb = null;
                    }
                }
            }
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntilEntity(hero, this, cast 24, 2.0, null), 0, null);
            gc.cm.__add(__anon_26607, 0, "walk");
            gc.cm.__add(() -> this.pickUp(hero), 0, null);
        }
        if (this.dx + this.bdx == 0.0 && this.dy + this.bdy == 0.0 && !this.cd.fastCheck.exists(465567744)) {
            if (this._level == null) {
                var35 = null;
            } else {
                var35 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(cx2 < 0 || cx2 >= var35.wid || cy2 < 0 || cy2 >= var35.hei || var35.collisions[cx2 + cy2 * var35.wid] & 1 != 0)) {
                if (this._level != null) {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    if (var40 != null) {
                        if (this._level == null) {
                            var172 = null;
                        } else {
                            var172 = this._level.map;
                        }
                        cx3 = this.cx;
                        var177 = this.cy + 1;
                        if (cx3 < 0 || cx3 >= var172.wid || var177 < 0 || var177 >= var172.hei || var172.collisions[cx3 + var177 * var172.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var44 = null;
                            } else {
                                var44 = this._level.map;
                            }
                            var10 = var44.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= var10 && this.dy == 0.0) {
                                var224 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var206 = null;
                                    } else {
                                        var206 = this._level.map;
                                    }
                                    var208 = this.cx;
                                    var209 = this.cy;
                                    var224 = var208 >= 0 && var208 < var206.wid && var209 >= 0 && var209 < var206.hei && var206.collisions[var208 + var209 * var206.wid] & 512 != 0;
                                } else {
                                    var224 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var206 = null;
                                } else {
                                    var206 = this._level.map;
                                }
                                var208 = this.cx;
                                var209 = this.cy;
                                var224 = var208 >= 0 && var208 < var206.wid && var209 >= 0 && var209 < var206.hei && var206.collisions[var208 + var209 * var206.wid] & 512 != 0;
                            } else {
                                var224 = false;
                            }
                        }
                    } else {
                        var224 = false;
                    }
                } else {
                    var224 = false;
                }
                if (var224) {
                    if (this._level == null) {
                        var226 = null;
                    } else {
                        var226 = this._level.map;
                    }
                    var233 = this.cx + this.cy * var226.wid;
                    if (var233 >= var226.fastSpots.length) {
                        var236 = false;
                    } else {
                        var51 = var226.fastSpots[var233];
                        if (var51 != null) {
                            if (31 < 25) {
                                var241 = var51.high;
                            } else {
                                var241 = var51.low;
                            }
                            var246 = var241 & 1 << 25 != 0;
                        } else {
                            var246 = false;
                        }
                        var236 = var246;
                    }
                } else {
                    var236 = false;
                }
            } else {
                var236 = true;
            }
        } else {
            var236 = false;
        }
        if (var236) {
            var cd3: tool.Cooldown = this.cd;
            var var258: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(465567744);
            if (get3 == null || !(var258 < get3.frames) || !false) {
                if (var258 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var258;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(465567744, var258);
                        cd3.fastCheck.set(465567744, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, 8) : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var284 in 0...dhElementsCount) {
                if (!dh.all[var284].out) {
                    item2 = dh.all[var284].item;
                    if (this._level == null) {
                        var297 = null;
                    } else {
                        var297 = this._level.map;
                    }
                    x2 = item2.x;
                    y2 = item2.y;
                    if (!(x2 < 0 || x2 >= var297.wid || y2 < 0 || y2 >= var297.hei || var297.collisions[x2 + y2 * var297.wid] & 1 != 0)) {
                        if (this._level == null) {
                            var319 = null;
                        } else {
                            var319 = this._level.map;
                        }
                        x3 = item2.x;
                        var324 = item2.y + 1;
                        var340 = x3 < 0 || x3 >= var319.wid || var324 < 0 || var324 >= var319.hei || var319.collisions[x3 + var324 * var319.wid] & 1 != 0;
                    } else {
                        var340 = false;
                    }
                    if (var340) {
                        if (this._level == null) {
                            var342 = null;
                        } else {
                            var342 = this._level.map;
                        }
                        var349 = item2.x + item2.y * var342.wid;
                        if (var349 >= var342.fastSpots.length) {
                            var59 = false;
                        } else {
                            var354 = var342.fastSpots[var349];
                            if (var354 != null) {
                                if (31 < 25) {
                                    var358 = var354.high;
                                } else {
                                    var358 = var354.low;
                                }
                                var59 = var358 & 1 << 25 != 0;
                            } else {
                                var59 = false;
                            }
                        }
                        var363 = !var59;
                    } else {
                        var363 = false;
                    }
                    var366 = !var363;
                } else {
                    var366 = false;
                }
                if (var366) {
                    dh.all[var284].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var376 in 0...dhElementsCount2) {
                if (!dh.all[var376].out) {
                    item3 = dh.all[var376].item;
                    var393 = this.cx + this.xr;
                    var400 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var404 = item3.x + 0.5;
                    var407 = item3.y + 0.5;
                    var410 = dh.all[var376];
                    var410.score += -Math.sqrt((var393 - var404) * (var393 - var404) + (var400 - var407) * (var400 - var407));
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var423 in 0...dhElementsCount3) {
                if (!dh.all[var423].out) {
                    item4 = dh.all[var423].item;
                    var439 = dh.all[var423];
                    var439.score += (this._level.game.hero != null && this._level.game.hero.sightCheckCase(item4.x, item4.y, false, null) ? 3.0 : 0.0);
                }
            }
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                if (this._level.game.hero != null) {
                    super.setPosCase(this._level.game.hero.cx, this._level.game.hero.cy, null, null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.BossCell.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.BossCell.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.BossCell.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public static function __anon_26607(): Void {
    }
}
