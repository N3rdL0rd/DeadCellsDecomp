// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class Bat extends en.Mob {
    public static var __eclids: Array<Int> = [7586, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Bat);

    public var awake: Bool;
    public var attach: tool.CPoint;
    public var detectionRange: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        var var19: LevelMap;
        var var25: Bool;
        this.awake = false;
        super(lvl, x, y, kind, dmgTier, lifeTier);
        super.setPosCase(x, y, null, null);
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        this.frict = 0.92;
        this.attach = new tool.CPoint(this.cx, this.cy);
        if (this._level == null) {
            var19 = null;
        } else {
            var19 = this._level.map;
        }
        var attachCx: Int = this.attach.cx;
        var var35: Int = this.attach.cy - 1;
        if (attachCx >= 0 && attachCx < var19.wid && var35 >= 0 && var35 < var19.hei) {
            if (attachCx >= 0 && attachCx < var19.wid && var35 >= 0 && var35 < var19.hei) {
                if (var19.collisions[attachCx + var35 * var19.wid] & 8 != 0) {
                    if (attachCx < 0 || attachCx >= var19.wid || var35 + 1 < 0 || var35 + 1 >= var19.hei || var19.collisions[attachCx + (var35 + 1) * var19.wid] & 1 != 0) {
                        var25 = attachCx >= 0 && attachCx < var19.wid && var35 - 1 >= 0 && var35 - 1 < var19.hei && var19.collisions[attachCx + (var35 - 1) * var19.wid] & 512 != 0;
                    } else {
                        var25 = true;
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        this.yr = (var25 ? 0.4 : 0.75);
    }

    public override function init(): Void {
        super.init();
        this.detectionRange = cast 15;
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var63: Float;
        var var69: Float;
        var var82: Float;
        var var88: Bool;
        var var13: Null<Int>;
        var var2: Entity;
        var var20: Bool;
        var var17: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var115: Bool;
        var var124: Int;
        var var137: Int;
        var var146: Int;
        var var159: Int;
        var var160: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var162: LevelMap;
        var var23: LevelMap;
        var var38: Bool;
        var var248: LevelMap;
        var var250: Int;
        var var253: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var258: Int;
        var var264: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var355: LevelMap;
        var var357: Int;
        var var360: Int;
        var var46: Bool;
        var var365: SpotFlags;
        var var369: Int;
        var var374: Bool;
        var var377: Int;
        var var378: Int;
        var var380: Int;
        var var382: Int;
        var var383: Bool;
        var var384: Int;
        var var385: Int;
        var var386: Int;
        var var387: Int;
        var var389: Int;
        var var393: Int;
        var var50: Int;
        var var51: Int;
        var var394: Bool;
        var var53: Int;
        var var397: LevelMap;
        var wid2: Int;
        var var416: Bool;
        var wid3: Int;
        var var430: LevelMap;
        var var59: Bool;
        var var484: LevelMap;
        var var486: Int;
        var wid4: Int;
        var var489: Int;
        var var61: Bool;
        var var494: SpotFlags;
        var var498: Int;
        var var504: Int;
        var var510: Int;
        var var513: LevelMap;
        var wid5: Int;
        var var535: Bool;
        var wid6: Int;
        var var549: LevelMap;
        var var604: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid7: Int;
        var var611: Int;
        var var614: Bool;
        var var617: SpotFlags;
        var var621: Int;
        var var627: Int;
        var var631: Int;
        var var632: Int;
        var var633: Int;
        var var634: Int;
        var var62: ((Int, Int) -> Bool);
        var var638: Int;
        var var639: Int;
        var var641: Int;
        var var643: Int;
        var var644: Bool;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var652: Int;
        var var656: Int;
        var var657: Int;
        var var658: Int;
        var var659: Bool;
        var var662: Int;
        var var666: Int;
        var var672: Int;
        var var676: Int;
        var var681: LevelMap;
        if (e == null) {
            var3 = 99999.0;
        } else {
            if (e == null) {
                var63 = 99999.0;
            } else {
                var69 = this.cx + this.xr - (e.cx + e.xr);
                var82 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var63 = var69 * var69 + var82 * var82;
            }
            var3 = Math.sqrt(var63);
        }
        if (var3 < this.detectionRange) {
            if (!this.awake) {
                var88 = false;
                var13 = null;
                var2 = this;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var20 = false;
                } else {
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    var20 = eCx < 0 || eCx >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[eCx + eCy * var17.wid] & 1 != 0;
                }
            } else {
                return true;
            }
            if (var20) {
                var115 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var124 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var137 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var146 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var159 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (var13 != null) {
                    var160 = var124;
                    var30 = var137;
                    var31 = var146;
                    var32 = var159;
                    if (this._level == null) {
                        var162 = null;
                    } else {
                        var162 = this._level.map;
                    }
                    if (var124 >= 0 && var124 < var162.wid && var137 >= 0 && var137 < var162.hei) {
                        if (var124 < 0 || var124 >= var162.wid || var137 < 0 || var137 >= var162.hei || var162.collisions[var124 + var137 * var162.wid] & 1 != 0 && var162.collisions[var124 + var137 * var162.wid] & 4 == 0) {
                            if (var88) {
                                if (this._level == null) {
                                    var23 = null;
                                } else {
                                    var23 = this._level.map;
                                }
                                if (var124 >= 0 && var124 < var23.wid && var137 >= 0 && var137 < var23.hei) {
                                    if (var23.collisions[var124 + var137 * var23.wid] & 8 != 0) {
                                        if (var124 < 0 || var124 >= var23.wid || var137 + 1 < 0 || var137 + 1 >= var23.hei || var23.collisions[var124 + (var137 + 1) * var23.wid] & 1 != 0) {
                                            var38 = var124 >= 0 && var124 < var23.wid && var137 - 1 >= 0 && var137 - 1 < var23.hei && var23.collisions[var124 + (var137 - 1) * var23.wid] & 512 != 0;
                                        } else {
                                            var38 = true;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (var88) {
                            if (this._level == null) {
                                var23 = null;
                            } else {
                                var23 = this._level.map;
                            }
                            if (var124 >= 0 && var124 < var23.wid && var137 >= 0 && var137 < var23.hei) {
                                if (var23.collisions[var124 + var137 * var23.wid] & 8 != 0) {
                                    if (var124 < 0 || var124 >= var23.wid || var137 + 1 < 0 || var137 + 1 >= var23.hei || var23.collisions[var124 + (var137 + 1) * var23.wid] & 1 != 0) {
                                        var38 = var124 >= 0 && var124 < var23.wid && var137 - 1 >= 0 && var137 - 1 < var23.hei && var23.collisions[var124 + (var137 - 1) * var23.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    if (!var38) {
                        if (this._level == null) {
                            var248 = null;
                        } else {
                            var248 = this._level.map;
                        }
                        var250 = cast(var13, Int);
                        var253 = var124 + var137 * var248.wid;
                        if (var253 >= var248.fastSpots.length) {
                            var41 = false;
                        } else {
                            var42 = var248.fastSpots[var253];
                            if (var42 != null) {
                                if (var250 > 31) {
                                    var258 = var42.high;
                                } else {
                                    var258 = var42.low;
                                }
                                var41 = var258 & 1 << var250 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    if (var41) {
                        if (this._level == null) {
                            var264 = null;
                        } else {
                            var264 = this._level.map;
                        }
                        if (var146 >= 0 && var146 < var264.wid && var159 >= 0 && var159 < var264.hei) {
                            if (var146 < 0 || var146 >= var264.wid || var159 < 0 || var159 >= var264.hei || var264.collisions[var146 + var159 * var264.wid] & 1 != 0 && var264.collisions[var146 + var159 * var264.wid] & 4 == 0) {
                                if (var88) {
                                    if (this._level == null) {
                                        var36 = null;
                                    } else {
                                        var36 = this._level.map;
                                    }
                                    if (var146 >= 0 && var146 < var36.wid && var159 >= 0 && var159 < var36.hei) {
                                        if (var36.collisions[var146 + var159 * var36.wid] & 8 != 0) {
                                            if (var146 < 0 || var146 >= var36.wid || var159 + 1 < 0 || var159 + 1 >= var36.hei || var36.collisions[var146 + (var159 + 1) * var36.wid] & 1 != 0) {
                                                var45 = var146 >= 0 && var146 < var36.wid && var159 - 1 >= 0 && var159 - 1 < var36.hei && var36.collisions[var146 + (var159 - 1) * var36.wid] & 512 != 0;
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
                            if (var88) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var146 >= 0 && var146 < var36.wid && var159 >= 0 && var159 < var36.hei) {
                                    if (var36.collisions[var146 + var159 * var36.wid] & 8 != 0) {
                                        if (var146 < 0 || var146 >= var36.wid || var159 + 1 < 0 || var159 + 1 >= var36.hei || var36.collisions[var146 + (var159 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var146 >= 0 && var146 < var36.wid && var159 - 1 >= 0 && var159 - 1 < var36.hei && var36.collisions[var146 + (var159 - 1) * var36.wid] & 512 != 0;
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
                            if (this._level == null) {
                                var355 = null;
                            } else {
                                var355 = this._level.map;
                            }
                            var357 = cast(var13, Int);
                            var360 = var146 + var159 * var355.wid;
                            if (var360 >= var355.fastSpots.length) {
                                var46 = false;
                            } else {
                                var365 = var355.fastSpots[var360];
                                if (var365 != null) {
                                    if (var357 > 31) {
                                        var369 = var365.high;
                                    } else {
                                        var369 = var365.low;
                                    }
                                    var46 = var369 & 1 << var357 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var374 = !var46;
                    } else {
                        var374 = true;
                    }
                    if (var374) {
                        var115 = false;
                    } else {
                        var377 = var159 - var137;
                        var378 = var146 - var124;
                        var380 = (var377 < 0 ? -var377 : var377);
                        var382 = (var378 < 0 ? -var378 : var378);
                        var383 = var380 > var382;
                        if (var380 > var382) {
                            var160 = var137;
                            var30 = var124;
                            var31 = var159;
                            var32 = var146;
                        }
                        if (var31 < var160) {
                            var384 = var160;
                            var160 = var31;
                            var31 = var384;
                            var385 = var30;
                            var30 = var32;
                            var32 = var385;
                        }
                        var386 = var31 - var160;
                        var387 = var32 - var30;
                        var389 = Math.floor((var32 - var30 < 0 ? -var387 : var387));
                        var393 = Math.floor(var386 / 2.0);
                        var50 = var30;
                        var51 = (var30 < var32 ? 1 : -1);
                        var394 = true;
                        if (var383) {
                            var53 = var31 + 1;
                            for (var395 in var160...var53) {
                                if (var2._level == null) {
                                    var397 = null;
                                } else {
                                    var397 = var2._level.map;
                                }
                                if (var50 >= 0 && var50 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                    if (var50 >= 0 && var50 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                        wid2 = var397.wid;
                                        var416 = var397.collisions[var50 + var395 * var397.wid] & 1 != 0;
                                    } else {
                                        var416 = true;
                                    }
                                    if (var416) {
                                        wid3 = var397.wid;
                                        if (var397.collisions[var50 + var395 * var397.wid] & 4 == 0) {
                                            if (var88) {
                                                if (var2._level == null) {
                                                    var430 = null;
                                                } else {
                                                    var430 = var2._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                                    if (var430.collisions[var50 + var395 * var430.wid] & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var50 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var50 + (var395 - 1) * var430.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (var88) {
                                        if (var2._level == null) {
                                            var430 = null;
                                        } else {
                                            var430 = var2._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                            if (var430.collisions[var50 + var395 * var430.wid] & 8 != 0) {
                                                if (var50 < 0 || var50 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var50 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var50 + (var395 - 1) * var430.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (var2._level == null) {
                                        var484 = null;
                                    } else {
                                        var484 = var2._level.map;
                                    }
                                    var486 = cast(var13, Int);
                                    wid4 = var484.wid;
                                    var489 = var50 + var395 * var484.wid;
                                    if (var489 >= var484.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var494 = var484.fastSpots[var489];
                                        if (var494 != null) {
                                            if (var486 > 31) {
                                                var498 = var494.high;
                                            } else {
                                                var498 = var494.low;
                                            }
                                            var61 = var498 & 1 << var486 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var394 = false;
                                    break;
                                }
                                var504 = var393 - var389;
                                var393 = var504;
                                if (var504 < 0) {
                                    var50 += var51;
                                    var393 += var386;
                                }
                            }
                        } else {
                            var510 = var31 + 1;
                            for (var511 in var160...var510) {
                                if (var2._level == null) {
                                    var513 = null;
                                } else {
                                    var513 = var2._level.map;
                                }
                                if (var511 >= 0 && var511 < var513.wid && var50 >= 0 && var50 < var513.hei) {
                                    if (var511 >= 0 && var511 < var513.wid && var50 >= 0 && var50 < var513.hei) {
                                        wid5 = var513.wid;
                                        var535 = var513.collisions[var511 + var50 * var513.wid] & 1 != 0;
                                    } else {
                                        var535 = true;
                                    }
                                    if (var535) {
                                        wid6 = var513.wid;
                                        if (var513.collisions[var511 + var50 * var513.wid] & 4 == 0) {
                                            if (var88) {
                                                if (var2._level == null) {
                                                    var549 = null;
                                                } else {
                                                    var549 = var2._level.map;
                                                }
                                                if (var511 >= 0 && var511 < var549.wid && var50 >= 0 && var50 < var549.hei) {
                                                    if (var549.collisions[var511 + var50 * var549.wid] & 8 != 0) {
                                                        if (var511 < 0 || var511 >= var549.wid || var50 + 1 < 0 || var50 + 1 >= var549.hei || var549.collisions[var511 + (var50 + 1) * var549.wid] & 1 != 0) {
                                                            var604 = var511 >= 0 && var511 < var549.wid && var50 - 1 >= 0 && var50 - 1 < var549.hei && var549.collisions[var511 + (var50 - 1) * var549.wid] & 512 != 0;
                                                        } else {
                                                            var604 = true;
                                                        }
                                                    } else {
                                                        var604 = false;
                                                    }
                                                } else {
                                                    var604 = false;
                                                }
                                            } else {
                                                var604 = false;
                                            }
                                        } else {
                                            var604 = true;
                                        }
                                    } else {
                                        var604 = true;
                                    }
                                } else {
                                    if (var88) {
                                        if (var2._level == null) {
                                            var549 = null;
                                        } else {
                                            var549 = var2._level.map;
                                        }
                                        if (var511 >= 0 && var511 < var549.wid && var50 >= 0 && var50 < var549.hei) {
                                            if (var549.collisions[var511 + var50 * var549.wid] & 8 != 0) {
                                                if (var511 < 0 || var511 >= var549.wid || var50 + 1 < 0 || var50 + 1 >= var549.hei || var549.collisions[var511 + (var50 + 1) * var549.wid] & 1 != 0) {
                                                    var604 = var511 >= 0 && var511 < var549.wid && var50 - 1 >= 0 && var50 - 1 < var549.hei && var549.collisions[var511 + (var50 - 1) * var549.wid] & 512 != 0;
                                                } else {
                                                    var604 = true;
                                                }
                                            } else {
                                                var604 = false;
                                            }
                                        } else {
                                            var604 = false;
                                        }
                                    } else {
                                        var604 = false;
                                    }
                                }
                                if (!var604) {
                                    if (var2._level == null) {
                                        var606 = null;
                                    } else {
                                        var606 = var2._level.map;
                                    }
                                    var608 = cast(var13, Int);
                                    wid7 = var606.wid;
                                    var611 = var511 + var50 * var606.wid;
                                    if (var611 >= var606.fastSpots.length) {
                                        var614 = false;
                                    } else {
                                        var617 = var606.fastSpots[var611];
                                        if (var617 != null) {
                                            if (var608 > 31) {
                                                var621 = var617.high;
                                            } else {
                                                var621 = var617.low;
                                            }
                                            var614 = var621 & 1 << var608 != 0;
                                        } else {
                                            var614 = false;
                                        }
                                    }
                                } else {
                                    var614 = true;
                                }
                                if (!var614) {
                                    var394 = false;
                                    break;
                                }
                                var627 = var393 - var389;
                                var393 = var627;
                                if (var627 < 0) {
                                    var50 += var51;
                                    var393 += var386;
                                }
                            }
                        }
                        var115 = var394;
                    }
                } else {
                    var631 = var124;
                    var632 = var137;
                    var633 = var146;
                    var634 = var159;
                    if (var88) {
                        var62 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = this.isPositionEmpty;
                    }
                    if (var62(var124, var137) && var62(var146, var159)) {
                        var638 = var159 - var137;
                        var639 = var146 - var124;
                        var641 = (var638 < 0 ? -var638 : var638);
                        var643 = (var639 < 0 ? -var639 : var639);
                        var644 = var641 > var643;
                        if (var641 > var643) {
                            var631 = var137;
                            var632 = var124;
                            var633 = var159;
                            var634 = var146;
                        }
                        if (var633 < var631) {
                            var645 = var631;
                            var631 = var633;
                            var633 = var645;
                            var646 = var632;
                            var632 = var634;
                            var634 = var646;
                        }
                        var647 = var633 - var631;
                        var648 = var634 - var632;
                        var652 = Math.floor((var634 - var632 < 0 ? -var648 : var648));
                        var656 = Math.floor(var647 / 2.0);
                        var657 = var632;
                        var658 = (var632 < var634 ? 1 : -1);
                        var659 = true;
                        if (var644) {
                            var662 = var633 + 1;
                            for (var663 in var631...var662) {
                                if (!var62(var657, var663)) {
                                    var659 = false;
                                    break;
                                }
                                var666 = var656 - var652;
                                var656 = var666;
                                if (var666 < 0) {
                                    var657 += var658;
                                    var656 += var647;
                                }
                            }
                        } else {
                            var672 = var633 + 1;
                            for (var673 in var631...var672) {
                                if (!var62(var673, var657)) {
                                    var659 = false;
                                    break;
                                }
                                var676 = var656 - var652;
                                var656 = var676;
                                if (var676 < 0) {
                                    var657 += var658;
                                    var656 += var647;
                                }
                            }
                        }
                        var115 = var659;
                    } else {
                        var115 = false;
                    }
                }
            }
            if (var115) {
                if (this._level == null) {
                    var681 = null;
                } else {
                    var681 = this._level.map;
                }
            } else {
                return false;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            return !(eCx2 < 0 || eCx2 >= var681.wid || eCy2 < 0 || eCy2 >= var681.hei || var681.collisions[eCx2 + eCy2 * var681.wid] & 1 != 0);
        }
        return false;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (!this.awake) {
            if (this.canWakeUp()) {
                this.wakeUp();
            } else {
                dy = 0.0;
                dx = 0.0;
            }
        }
        super.bump(dx, dy, ignoreResist);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (!this.awake) {
            this.wakeUp();
        }
    }

    public function canWakeUp(): Bool {
        return !this.destroyed;
    }

    public function wakeUp(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.destroyed) {
            return;
        }
        if (!this.awake) {
            this.playTriggerSound();
        }
        this.awake = true;
        this._level.fx.batWakeUp(this);
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1711276032);
        if (get2 == null || var22 >= get2.frames || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1711276032, var22);
                    cd2.fastCheck.set(1711276032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function playTriggerSound(): Void {
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onStep(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var11: Bool;
        var var12: Float;
        var var42: Float;
        var var50: Float;
        var var56: Float;
        var var64: Float;
        var var23: Bool;
        var var89: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var102: Bool;
        super.onStep();
        if (!this.cd.fastCheck.exists(134217728)) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var11 = false;
            } else {
                if (e1 == null) {
                    var12 = 99999.0;
                } else {
                    var42 = (this.cx + this.xr) * 24.0;
                    var50 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var56 = (e1.cx + e1.xr) * 24.0;
                    var64 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var12 = (var42 - var56) * (var42 - var56) + (var50 - var64) * (var50 - var64);
                }
                var11 = var12 <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            if (var11) {
                var cd2: tool.Cooldown = this.cd;
                var var81: Int = 1721761792 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                if (cd2.fastCheck.exists(var81)) {
                    var23 = true;
                } else {
                    var89 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(var81);
                    if (get2 == null || var89 >= get2.frames || !false) {
                        if (var89 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var89;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var81, var89);
                                cd2.fastCheck.set(var81, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var23 = false;
                }
                var102 = !var23;
            } else {
                var102 = false;
            }
            if (var102 && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1).hitResult == HitResult.Block) {
                var cd3: tool.Cooldown = this.cd;
                var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(134217728);
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
                var cd4: tool.Cooldown = this.cd;
                var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1730150400);
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
                this.dx *= -0.5;
                this.dy *= -0.5;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x = (this.cx + this.xr) * 24.0;
            spr2.posChanged = true;
            spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        }
        if (!this.awake) {
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.y -= 12.0;
        }
    }

    public function commonBatAi(): Void {
        var var3: LevelMap;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var item2: h2d.col.IPoint;
        var var11: LevelMap;
        var x2: Int;
        var var111: Int;
        var var37: LevelMap;
        var x3: Int;
        var y2: Int;
        var var145: Bool;
        var var147: LevelMap;
        var var154: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var162: Int;
        var var167: Bool;
        var var170: Bool;
        var dhElementsCount2: Int;
        var item3: h2d.col.IPoint;
        var var197: Float;
        var var204: Float;
        var var208: Float;
        var var211: Float;
        var var214: tool.DecisionHelper.DecisionElement;
        var dhElementsCount3: Int;
        var item4: h2d.col.IPoint;
        var var244: tool.DecisionHelper.DecisionElement;
        var pt: h2d.col.IPoint;
        var attach2: tool.CPoint;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var attachCx: Int = this.attach.cx;
        var var56: Int = this.attach.cy - 1;
        var attachHasColl: Bool = attachCx < 0 || attachCx >= var3.wid || var56 < 0 || var56 >= var3.hei || var3.collisions[attachCx + var56 * var3.wid] & 1 != 0;
        if (!this.awake && this.canWakeUp() && (this.aTarget != null || !attachHasColl)) {
            this.wakeUp();
        }
        if (this.aTarget == null && this.awake) {
            var max: Int = 12;
            var var73: Float = this.cx + this.xr;
            var var79: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var84: Float = this.attach.cx + 0.5;
            var var88: Float = this.attach.cy + 0.5;
            if (Math.sqrt((var73 - var84) * (var73 - var84) + (var79 - var88) * (var79 - var88)) >= max || !attachHasColl) {
                dh = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, max) : Array<Dynamic>));
                dhElementsCount = dh.elementsCount;
                for (var27 in 0...dhElementsCount) {
                    if (!dh.all[var27].out) {
                        item2 = dh.all[var27].item;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        x2 = item2.x;
                        var111 = item2.y - 1;
                        if (x2 < 0 || x2 >= var11.wid || var111 < 0 || var111 >= var11.hei || var11.collisions[x2 + var111 * var11.wid] & 1 != 0) {
                            if (this._level == null) {
                                var37 = null;
                            } else {
                                var37 = this._level.map;
                            }
                            x3 = item2.x;
                            y2 = item2.y;
                            var145 = !(x3 < 0 || x3 >= var37.wid || y2 < 0 || y2 >= var37.hei || var37.collisions[x3 + y2 * var37.wid] & 1 != 0);
                        } else {
                            var145 = false;
                        }
                        if (var145) {
                            if (this._level == null) {
                                var147 = null;
                            } else {
                                var147 = this._level.map;
                            }
                            var154 = item2.x + item2.y * var147.wid;
                            if (var154 >= var147.fastSpots.length) {
                                var42 = false;
                            } else {
                                var43 = var147.fastSpots[var154];
                                if (var43 != null) {
                                    if (31 < 17) {
                                        var162 = var43.high;
                                    } else {
                                        var162 = var43.low;
                                    }
                                    var42 = var162 & 1 << 17 != 0;
                                } else {
                                    var42 = false;
                                }
                            }
                            var167 = !var42;
                        } else {
                            var167 = false;
                        }
                        var170 = !var167;
                    } else {
                        var170 = false;
                    }
                    if (var170) {
                        dh.all[var27].out = true;
                    }
                }
                dhElementsCount2 = dh.elementsCount;
                for (var180 in 0...dhElementsCount2) {
                    if (!dh.all[var180].out) {
                        item3 = dh.all[var180].item;
                        var197 = this.cx + this.xr;
                        var204 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var208 = item3.x + 0.5;
                        var211 = item3.y + 0.5;
                        var214 = dh.all[var180];
                        var214.score += Math.sqrt((var197 - var208) * (var197 - var208) + (var204 - var211) * (var204 - var211)) / max;
                    }
                }
                dhElementsCount3 = dh.elementsCount;
                for (var228 in 0...dhElementsCount3) {
                    if (!dh.all[var228].out) {
                        item4 = dh.all[var228].item;
                        var244 = dh.all[var228];
                        var244.score += (super.sightCheckCase(item4.x, item4.y, false, null) ? 1.0 : 0.0);
                    }
                }
                pt = dh.getBest();
                if (pt != null) {
                    attach2 = this.attach;
                    attach2.cx = pt.x;
                    attach2.cy = pt.y;
                }
            }
            var var260: Float = this.cx + this.xr;
            var var268: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var273: Float = this.attach.cx + 0.5;
            var var278: Float = this.attach.cy + 0.5;
            if (Math.sqrt((var260 - var273) * (var260 - var273) + (var268 - var278) * (var268 - var278)) <= 0.6) {
                this.awake = false;
                super.cancelVelocities();
                super.setPosCase(this.attach.cx, this.attach.cy, 0.5, 0.5);
                this.move.stop();
            } else {
                this.move.gotoPixel((this.attach.cx + 0.5) * 24.0, (this.attach.cy + 0.1) * 24.0);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.commonBatAi();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bat.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Bat.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.awake ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.attach);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("awake");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("attach");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Bat.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.awake = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.awake = input2.get(inPos2) != 0;
        this.attach = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }
}
