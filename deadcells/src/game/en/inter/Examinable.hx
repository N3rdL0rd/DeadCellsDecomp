// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.LoreManager;
import ui.LightTip;
import ui.Saying;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class Examinable extends en.Interactive {
    public static var __eclids: Array<Int> = [6498, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Examinable);

    public var customId: String;
    public var tipLabel: String;
    public var loreMan: LoreManager;
    public var examineFrom: Int;
    public var icon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String) {
        super(lvl, x, y);
        this.customId = custId;
        Lang.t.get("Inspecter", null);
        this.tipLabel = "Inspecter";
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.detectsWater = false;
        super.disableAllPhysics();
        super.setAffectS(31, 99999.0, 0.0, null);
    }

    public function setTip(s: String): en.inter.Examinable {
        this.tipLabel = s;
        return this;
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (Std.is(by, en.Hero)) {
            this.onActivate((cast by : en.Hero), false);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "magnifier", var3, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.icon = hSprite;
        this._level.scroller.addChildAt(this.icon, Const.DP_CTX_UI);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: HSprite = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get(this.tipLabel, null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon2: HSprite = this.icon;
        icon2.posChanged = true;
        icon2.x = (this.cx + this.xr) * 24.0;
        icon2.posChanged = true;
        icon2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.icon.set_visible(this.visible && !this._level.game.hasCinematic());
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero.focused != null && this == gameHero.focused && !this.cd.fastCheck.exists(811597824) && !this.cd.fastCheck.exists(813694976)) {
            var icon3: HSprite = this.icon;
            var alpha2: Float = icon3.alpha;
            var var52: Float = (1.0 - this.icon.alpha) * 0.5;
            icon3.alpha = alpha2 + var52;
        } else {
            var icon4: HSprite = this.icon;
            var alpha3: Float = icon4.alpha;
            var var61: Float = (0.0 - this.icon.alpha) * 0.3;
            icon4.alpha = alpha3 + var61;
        }
        if (ui.Console.ME.flags.exists("lightTip")) {
            this.icon.alpha = 0.0;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var4: LevelMap;
        var var71: LevelMap;
        var byCx: Int;
        var var73: Int;
        var byYr: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var97: LevelMap;
        var var99: Int;
        var var100: Int;
        var var117: Bool;
        var var25: Null<Int>;
        var var26: Entity;
        var var30: Bool;
        var var120: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var197: LevelMap;
        var var230: LevelMap;
        var var43: Bool;
        var var284: LevelMap;
        var var286: Int;
        var var289: Int;
        var var46: Bool;
        var var47: SpotFlags;
        var var294: Int;
        var var300: LevelMap;
        var var21: LevelMap;
        var var49: Bool;
        var var391: LevelMap;
        var var393: Int;
        var var396: Int;
        var var50: Bool;
        var var401: SpotFlags;
        var var405: Int;
        var var410: Bool;
        var var420: Int;
        var var421: Int;
        var var57: Int;
        var var433: LevelMap;
        var wid2: Int;
        var var452: Bool;
        var wid3: Int;
        var var466: LevelMap;
        var var63: Bool;
        var var520: LevelMap;
        var var522: Int;
        var wid4: Int;
        var var525: Int;
        var var65: Bool;
        var var530: SpotFlags;
        var var534: Int;
        var var540: Int;
        var var546: Int;
        var var549: LevelMap;
        var wid5: Int;
        var var571: Bool;
        var wid6: Int;
        var var585: LevelMap;
        var var640: Bool;
        var var642: LevelMap;
        var var644: Int;
        var wid7: Int;
        var var647: Int;
        var var650: Bool;
        var var653: SpotFlags;
        var var657: Int;
        var var663: Int;
        var var66: ((Int, Int) -> Bool);
        var var675: Int;
        var var677: Int;
        var var702: Int;
        var var712: Int;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                if (by._level == null) {
                    var4 = null;
                } else {
                    var4 = by._level.map;
                }
                if (var4 != null) {
                    if (by._level == null) {
                        var71 = null;
                    } else {
                        var71 = by._level.map;
                    }
                    byCx = by.cx;
                    var73 = by.cy + 1;
                    if (byCx < 0 || byCx >= var71.wid || var73 < 0 || var73 >= var71.hei || var71.collisions[byCx + var73 * var71.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var9 = null;
                        } else {
                            var9 = by._level.map;
                        }
                        groundYr = var9.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var97 = null;
                                } else {
                                    var97 = by._level.map;
                                }
                                var99 = by.cx;
                                var100 = by.cy;
                                var19 = var99 >= 0 && var99 < var97.wid && var100 >= 0 && var100 < var97.hei && var97.collisions[var99 + var100 * var97.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var97 = null;
                            } else {
                                var97 = by._level.map;
                            }
                            var99 = by.cx;
                            var100 = by.cy;
                            var19 = var99 >= 0 && var99 < var97.wid && var100 >= 0 && var100 < var97.hei && var97.collisions[var99 + var100 * var97.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19 && !this.cd.fastCheck.exists(811597824)) {
            var117 = false;
            var25 = null;
            var26 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var30 = false;
            } else {
                if (by._level == null) {
                    var120 = null;
                } else {
                    var120 = by._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var30 = cx2 < 0 || cx2 >= var120.wid || cy2 < 0 || cy2 >= var120.hei || var120.collisions[cx2 + cy2 * var120.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var30) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var161: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var172: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var181: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var192: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var193: Int = var161;
            var var194: Int = var172;
            var var195: Int = var181;
            var var38: Int = var192;
            if (by._level == null) {
                var197 = null;
            } else {
                var197 = by._level.map;
            }
            if (var161 >= 0 && var161 < var197.wid && var172 >= 0 && var172 < var197.hei) {
                if (var161 < 0 || var161 >= var197.wid || var172 < 0 || var172 >= var197.hei || var197.collisions[var161 + var172 * var197.wid] & 1 != 0 && var197.collisions[var161 + var172 * var197.wid] & 4 == 0) {
                    if (var117) {
                        if (by._level == null) {
                            var230 = null;
                        } else {
                            var230 = by._level.map;
                        }
                        if (var161 >= 0 && var161 < var230.wid && var172 >= 0 && var172 < var230.hei) {
                            if (var230.collisions[var161 + var172 * var230.wid] & 8 != 0) {
                                if (var161 < 0 || var161 >= var230.wid || var172 + 1 < 0 || var172 + 1 >= var230.hei || var230.collisions[var161 + (var172 + 1) * var230.wid] & 1 != 0) {
                                    var43 = var161 >= 0 && var161 < var230.wid && var172 - 1 >= 0 && var172 - 1 < var230.hei && var230.collisions[var161 + (var172 - 1) * var230.wid] & 512 != 0;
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
                if (var117) {
                    if (by._level == null) {
                        var230 = null;
                    } else {
                        var230 = by._level.map;
                    }
                    if (var161 >= 0 && var161 < var230.wid && var172 >= 0 && var172 < var230.hei) {
                        if (var230.collisions[var161 + var172 * var230.wid] & 8 != 0) {
                            if (var161 < 0 || var161 >= var230.wid || var172 + 1 < 0 || var172 + 1 >= var230.hei || var230.collisions[var161 + (var172 + 1) * var230.wid] & 1 != 0) {
                                var43 = var161 >= 0 && var161 < var230.wid && var172 - 1 >= 0 && var172 - 1 < var230.hei && var230.collisions[var161 + (var172 - 1) * var230.wid] & 512 != 0;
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
                    var284 = null;
                } else {
                    var284 = by._level.map;
                }
                var286 = cast(var25, Int);
                var289 = var161 + var172 * var284.wid;
                if (var289 >= var284.fastSpots.length) {
                    var46 = false;
                } else {
                    var47 = var284.fastSpots[var289];
                    if (var47 != null) {
                        if (var286 > 31) {
                            var294 = var47.high;
                        } else {
                            var294 = var47.low;
                        }
                        var46 = var294 & 1 << var286 != 0;
                    } else {
                        var46 = false;
                    }
                }
            } else {
                var46 = true;
            }
            if (var46) {
                if (by._level == null) {
                    var300 = null;
                } else {
                    var300 = by._level.map;
                }
                if (var181 >= 0 && var181 < var300.wid && var192 >= 0 && var192 < var300.hei) {
                    if (var181 < 0 || var181 >= var300.wid || var192 < 0 || var192 >= var300.hei || var300.collisions[var181 + var192 * var300.wid] & 1 != 0 && var300.collisions[var181 + var192 * var300.wid] & 4 == 0) {
                        if (var117) {
                            if (by._level == null) {
                                var21 = null;
                            } else {
                                var21 = by._level.map;
                            }
                            if (var181 >= 0 && var181 < var21.wid && var192 >= 0 && var192 < var21.hei) {
                                if (var21.collisions[var181 + var192 * var21.wid] & 8 != 0) {
                                    if (var181 < 0 || var181 >= var21.wid || var192 + 1 < 0 || var192 + 1 >= var21.hei || var21.collisions[var181 + (var192 + 1) * var21.wid] & 1 != 0) {
                                        var49 = var181 >= 0 && var181 < var21.wid && var192 - 1 >= 0 && var192 - 1 < var21.hei && var21.collisions[var181 + (var192 - 1) * var21.wid] & 512 != 0;
                                    } else {
                                        var49 = true;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = false;
                        }
                    } else {
                        var49 = true;
                    }
                } else {
                    if (var117) {
                        if (by._level == null) {
                            var21 = null;
                        } else {
                            var21 = by._level.map;
                        }
                        if (var181 >= 0 && var181 < var21.wid && var192 >= 0 && var192 < var21.hei) {
                            if (var21.collisions[var181 + var192 * var21.wid] & 8 != 0) {
                                if (var181 < 0 || var181 >= var21.wid || var192 + 1 < 0 || var192 + 1 >= var21.hei || var21.collisions[var181 + (var192 + 1) * var21.wid] & 1 != 0) {
                                    var49 = var181 >= 0 && var181 < var21.wid && var192 - 1 >= 0 && var192 - 1 < var21.hei && var21.collisions[var181 + (var192 - 1) * var21.wid] & 512 != 0;
                                } else {
                                    var49 = true;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = false;
                        }
                    } else {
                        var49 = false;
                    }
                }
                if (!var49) {
                    if (by._level == null) {
                        var391 = null;
                    } else {
                        var391 = by._level.map;
                    }
                    var393 = cast(var25, Int);
                    var396 = var181 + var192 * var391.wid;
                    if (var396 >= var391.fastSpots.length) {
                        var50 = false;
                    } else {
                        var401 = var391.fastSpots[var396];
                        if (var401 != null) {
                            if (var393 > 31) {
                                var405 = var401.high;
                            } else {
                                var405 = var401.low;
                            }
                            var50 = var405 & 1 << var393 != 0;
                        } else {
                            var50 = false;
                        }
                    }
                } else {
                    var50 = true;
                }
                var410 = !var50;
            } else {
                var410 = true;
            }
            if (var410) {
                return false;
            }
            var var413: Int = var192 - var172;
            var var414: Int = var181 - var161;
            var var416: Int = (var413 < 0 ? -var413 : var413);
            var var418: Int = (var414 < 0 ? -var414 : var414);
            var var419: Bool = var416 > var418;
            if (var416 > var418) {
                var193 = var172;
                var194 = var161;
                var195 = var192;
                var38 = var181;
            }
            if (var195 < var193) {
                var420 = var193;
                var193 = var195;
                var195 = var420;
                var421 = var194;
                var194 = var38;
                var38 = var421;
            }
            var var422: Int = var195 - var193;
            var var423: Int = var38 - var194;
            var var425: Int = Math.floor((var38 - var194 < 0 ? -var423 : var423));
            var var429: Int = Math.floor(var422 / 2.0);
            var var54: Int = var194;
            var var55: Int = (var194 < var38 ? 1 : -1);
            var var430: Bool = true;
            if (var419) {
                var57 = var195 + 1;
                for (var431 in var193...var57) {
                    if (var26._level == null) {
                        var433 = null;
                    } else {
                        var433 = var26._level.map;
                    }
                    if (var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei) {
                        if (var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei) {
                            wid2 = var433.wid;
                            var452 = var433.collisions[var54 + var431 * var433.wid] & 1 != 0;
                        } else {
                            var452 = true;
                        }
                        if (var452) {
                            wid3 = var433.wid;
                            if (var433.collisions[var54 + var431 * var433.wid] & 4 == 0) {
                                if (var117) {
                                    if (var26._level == null) {
                                        var466 = null;
                                    } else {
                                        var466 = var26._level.map;
                                    }
                                    if (var54 >= 0 && var54 < var466.wid && var431 >= 0 && var431 < var466.hei) {
                                        if (var466.collisions[var54 + var431 * var466.wid] & 8 != 0) {
                                            if (var54 < 0 || var54 >= var466.wid || var431 + 1 < 0 || var431 + 1 >= var466.hei || var466.collisions[var54 + (var431 + 1) * var466.wid] & 1 != 0) {
                                                var63 = var54 >= 0 && var54 < var466.wid && var431 - 1 >= 0 && var431 - 1 < var466.hei && var466.collisions[var54 + (var431 - 1) * var466.wid] & 512 != 0;
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else {
                                    var63 = false;
                                }
                            } else {
                                var63 = true;
                            }
                        } else {
                            var63 = true;
                        }
                    } else {
                        if (var117) {
                            if (var26._level == null) {
                                var466 = null;
                            } else {
                                var466 = var26._level.map;
                            }
                            if (var54 >= 0 && var54 < var466.wid && var431 >= 0 && var431 < var466.hei) {
                                if (var466.collisions[var54 + var431 * var466.wid] & 8 != 0) {
                                    if (var54 < 0 || var54 >= var466.wid || var431 + 1 < 0 || var431 + 1 >= var466.hei || var466.collisions[var54 + (var431 + 1) * var466.wid] & 1 != 0) {
                                        var63 = var54 >= 0 && var54 < var466.wid && var431 - 1 >= 0 && var431 - 1 < var466.hei && var466.collisions[var54 + (var431 - 1) * var466.wid] & 512 != 0;
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    var63 = false;
                                }
                            } else {
                                var63 = false;
                            }
                        } else {
                            var63 = false;
                        }
                    }
                    if (!var63) {
                        if (var26._level == null) {
                            var520 = null;
                        } else {
                            var520 = var26._level.map;
                        }
                        var522 = cast(var25, Int);
                        wid4 = var520.wid;
                        var525 = var54 + var431 * var520.wid;
                        if (var525 >= var520.fastSpots.length) {
                            var65 = false;
                        } else {
                            var530 = var520.fastSpots[var525];
                            if (var530 != null) {
                                if (var522 > 31) {
                                    var534 = var530.high;
                                } else {
                                    var534 = var530.low;
                                }
                                var65 = var534 & 1 << var522 != 0;
                            } else {
                                var65 = false;
                            }
                        }
                    } else {
                        var65 = true;
                    }
                    if (!var65) {
                        var430 = false;
                        break;
                    }
                    var540 = var429 - var425;
                    var429 = var540;
                    if (var540 < 0) {
                        var54 += var55;
                        var429 += var422;
                    }
                }
            } else {
                var546 = var195 + 1;
                for (var547 in var193...var546) {
                    if (var26._level == null) {
                        var549 = null;
                    } else {
                        var549 = var26._level.map;
                    }
                    if (var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei) {
                        if (var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei) {
                            wid5 = var549.wid;
                            var571 = var549.collisions[var547 + var54 * var549.wid] & 1 != 0;
                        } else {
                            var571 = true;
                        }
                        if (var571) {
                            wid6 = var549.wid;
                            if (var549.collisions[var547 + var54 * var549.wid] & 4 == 0) {
                                if (var117) {
                                    if (var26._level == null) {
                                        var585 = null;
                                    } else {
                                        var585 = var26._level.map;
                                    }
                                    if (var547 >= 0 && var547 < var585.wid && var54 >= 0 && var54 < var585.hei) {
                                        if (var585.collisions[var547 + var54 * var585.wid] & 8 != 0) {
                                            if (var547 < 0 || var547 >= var585.wid || var54 + 1 < 0 || var54 + 1 >= var585.hei || var585.collisions[var547 + (var54 + 1) * var585.wid] & 1 != 0) {
                                                var640 = var547 >= 0 && var547 < var585.wid && var54 - 1 >= 0 && var54 - 1 < var585.hei && var585.collisions[var547 + (var54 - 1) * var585.wid] & 512 != 0;
                                            } else {
                                                var640 = true;
                                            }
                                        } else {
                                            var640 = false;
                                        }
                                    } else {
                                        var640 = false;
                                    }
                                } else {
                                    var640 = false;
                                }
                            } else {
                                var640 = true;
                            }
                        } else {
                            var640 = true;
                        }
                    } else {
                        if (var117) {
                            if (var26._level == null) {
                                var585 = null;
                            } else {
                                var585 = var26._level.map;
                            }
                            if (var547 >= 0 && var547 < var585.wid && var54 >= 0 && var54 < var585.hei) {
                                if (var585.collisions[var547 + var54 * var585.wid] & 8 != 0) {
                                    if (var547 < 0 || var547 >= var585.wid || var54 + 1 < 0 || var54 + 1 >= var585.hei || var585.collisions[var547 + (var54 + 1) * var585.wid] & 1 != 0) {
                                        var640 = var547 >= 0 && var547 < var585.wid && var54 - 1 >= 0 && var54 - 1 < var585.hei && var585.collisions[var547 + (var54 - 1) * var585.wid] & 512 != 0;
                                    } else {
                                        var640 = true;
                                    }
                                } else {
                                    var640 = false;
                                }
                            } else {
                                var640 = false;
                            }
                        } else {
                            var640 = false;
                        }
                    }
                    if (!var640) {
                        if (var26._level == null) {
                            var642 = null;
                        } else {
                            var642 = var26._level.map;
                        }
                        var644 = cast(var25, Int);
                        wid7 = var642.wid;
                        var647 = var547 + var54 * var642.wid;
                        if (var647 >= var642.fastSpots.length) {
                            var650 = false;
                        } else {
                            var653 = var642.fastSpots[var647];
                            if (var653 != null) {
                                if (var644 > 31) {
                                    var657 = var653.high;
                                } else {
                                    var657 = var653.low;
                                }
                                var650 = var657 & 1 << var644 != 0;
                            } else {
                                var650 = false;
                            }
                        }
                    } else {
                        var650 = true;
                    }
                    if (!var650) {
                        var430 = false;
                        break;
                    }
                    var663 = var429 - var425;
                    var429 = var663;
                    if (var663 < 0) {
                        var54 += var55;
                        var429 += var422;
                    }
                }
            }
            return var430;
        }
        var var667: Int = var161;
        var var668: Int = var172;
        var var669: Int = var181;
        var var670: Int = var192;
        if (var117) {
            var66 = by.isPositionEmptyWithoutOneWay;
        } else {
            var66 = by.isPositionEmpty;
        }
        if (var66(var161, var172) && var66(var181, var192)) {
            var var674: Int = var192 - var172;
            var675 = var181 - var161;
            var677 = (var674 < 0 ? -var674 : var674);
        } else {
            return false;
        }
        var var679: Int = (var675 < 0 ? -var675 : var675);
        var var680: Bool = var677 > var679;
        if (var677 > var679) {
            var667 = var172;
            var668 = var161;
            var669 = var192;
            var670 = var181;
        }
        if (var669 < var667) {
            var var681: Int = var667;
            var667 = var669;
            var669 = var681;
            var var682: Int = var668;
            var668 = var670;
            var670 = var682;
        }
        var var683: Int = var669 - var667;
        var var684: Int = var670 - var668;
        var var688: Int = Math.floor((var670 - var668 < 0 ? -var684 : var684));
        var var692: Int = Math.floor(var683 / 2.0);
        var var693: Int = var668;
        var var694: Int = (var668 < var670 ? 1 : -1);
        var var695: Bool = true;
        if (var680) {
            var var698: Int = var669 + 1;
            for (var699 in var667...var698) {
                if (!var66(var693, var699)) {
                    var695 = false;
                    break;
                }
                var702 = var692 - var688;
                var692 = var702;
                if (var702 < 0) {
                    var693 += var694;
                    var692 += var683;
                }
            }
        } else {
            var var708: Int = var669 + 1;
            for (var709 in var667...var708) {
                if (!var66(var709, var693)) {
                    var695 = false;
                    break;
                }
                var712 = var692 - var688;
                var692 = var712;
                if (var712 < 0) {
                    var693 += var694;
                    var692 += var683;
                }
            }
        }
        return var695;
    }

    public function closeAllTexts(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6498) : Array<en.inter.Examinable>)) {
            e.closeSay();
        }
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.lastSay.offset(0.0, -25.0);
    }

    public function narrate(by: Entity, str: String, c: Null<Int>): Void {
        this.closeAllTexts();
        this.lastSay = new Saying(by, str, c, null, null, null, null);
        this.lastSay.offset(0.0, -25.0);
    }

    public function enableAutoUse(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(811597824);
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
                    cdInst = new tool.Cooldown.CdInst(811597824, var18);
                    cd2.fastCheck.set(811597824, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function hideToolTip(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(813694976);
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
                    cdInst = new tool.Cooldown.CdInst(813694976, var18);
                    cd2.fastCheck.set(813694976, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, longPress);
        var cd2: tool.Cooldown = this.cd;
        var cdBaseFps: Float = this.cd.baseFps;
        if (cd2.fastCheck.exists(641728512)) {
            var10 = true;
        } else {
            var var26: Float = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(641728512);
            if (get2 == null || var26 >= get2.frames || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(641728512, var26);
                        cd2.fastCheck.set(641728512, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (var10) {
            return;
        }
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.triggerability = Triggerability.Never;
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(811597824);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(813694976);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        if (this.loreMan != null) {
            this.loreMan.onExaminableActivation(this.customId, this, by);
        }
    }

    public override function fixedUpdate(): Void {
        var var74: pr.Level;
        var var15: Float;
        var var76: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var79: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var83: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var87: Float;
        var hei2: Float;
        var var89: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var93: Float;
        var eHei: Float;
        var var96: Float;
        var var23: Bool;
        var var30: Bool;
        var var29: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var121: Int;
        var eCy4: Int;
        var var131: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var140: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var146: Float;
        var hei3: Float;
        var var153: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var162: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var168: Float;
        var eHei2: Float;
        var var175: Int;
        var var176: Int;
        var var40: Int;
        var var41: Int;
        var var42: Int;
        var var178: LevelMap;
        var wid3: Int;
        var var197: Bool;
        var wid5: Int;
        var var33: LevelMap;
        var var48: Bool;
        var var264: LevelMap;
        var var266: Int;
        var wid6: Int;
        var var269: Int;
        var var50: Bool;
        var var51: SpotFlags;
        var var276: Int;
        var var282: LevelMap;
        var wid7: Int;
        var var304: Bool;
        var wid8: Int;
        var var46: LevelMap;
        var var52: Bool;
        var var373: LevelMap;
        var var375: Int;
        var wid9: Int;
        var var378: Int;
        var var53: Bool;
        var var383: SpotFlags;
        var var387: Int;
        var var392: Bool;
        var var395: Int;
        var var396: Int;
        var var398: Int;
        var var400: Int;
        var var401: Bool;
        var var402: Int;
        var var403: Int;
        var var404: Int;
        var var405: Int;
        var var407: Int;
        var var411: Int;
        var var57: Int;
        var var58: Int;
        var var412: Bool;
        var var60: Int;
        var var415: LevelMap;
        var wid4: Int;
        var var434: Bool;
        var wid10: Int;
        var var448: LevelMap;
        var var66: Bool;
        var var502: LevelMap;
        var var504: Int;
        var wid11: Int;
        var var507: Int;
        var var68: Bool;
        var var512: SpotFlags;
        var var516: Int;
        var var522: Int;
        var var528: Int;
        var var531: LevelMap;
        var wid12: Int;
        var var553: Bool;
        var wid13: Int;
        var var567: LevelMap;
        var var622: Bool;
        var var624: LevelMap;
        var var626: Int;
        var wid14: Int;
        var var629: Int;
        var var632: Bool;
        var var635: SpotFlags;
        var var639: Int;
        var var645: Int;
        var var649: Int;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var69: ((Int, Int) -> Bool);
        var var656: Int;
        var var657: Int;
        var var659: Int;
        var var661: Int;
        var var662: Bool;
        var var663: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var670: Int;
        var var674: Int;
        var var675: Int;
        var var676: Int;
        var var677: Bool;
        var var680: Int;
        var var684: Int;
        var var690: Int;
        var var694: Int;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(811597824)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var74 = this._level;
                if (!this._level.game.hasCinematic()) {
                    if (e == null) {
                        var15 = 99999.0;
                    } else {
                        if (e == null) {
                            var76 = 99999.0;
                        } else {
                            cx3 = this.cx;
                            cx2 = this.cx;
                            xr2 = this.xr;
                            var79 = cx2 + this.xr;
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var83 = var79 - (eCx2 + e.xr);
                            cy2 = this.cy;
                            cy3 = this.cy;
                            yr2 = this.yr;
                            var87 = cy3 + this.yr;
                            hei2 = this.hei;
                            var89 = var87 - 0.020833333333333332 * this.hei;
                            eCy = e.cy;
                            eCy2 = e.cy;
                            eYr = e.yr;
                            var93 = eCy2 + e.yr;
                            eHei = e.hei;
                            var96 = var89 - (var93 - 0.020833333333333332 * e.hei);
                            var76 = var83 * var83 + var96 * var96;
                        }
                        var15 = Math.sqrt(var76);
                    }
                    var23 = var15 <= 2.0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var30 = false;
                    } else {
                        if (this._level == null) {
                            var29 = null;
                        } else {
                            var29 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var29.wid && eCy3 >= 0 && eCy3 < var29.hei) {
                            wid2 = var29.wid;
                            var30 = var29.collisions[eCx3 + eCy3 * var29.wid] & 1 != 0;
                        } else {
                            var30 = true;
                        }
                    }
                    if (var30) {
                        eCx4 = e.cx;
                        var121 = e.cx - 1;
                        eCy4 = e.cy;
                        var131 = super.sightCheckCase(var121, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var140 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var146 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var153 = Std.int((var146 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var162 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var168 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var175 = Std.int((var168 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var176 = var140;
                            var40 = var153;
                            var41 = var162;
                            var42 = var175;
                            if (this._level == null) {
                                var178 = null;
                            } else {
                                var178 = this._level.map;
                            }
                            if (var140 >= 0 && var140 < var178.wid && var153 >= 0 && var153 < var178.hei) {
                                if (var140 >= 0 && var140 < var178.wid && var153 >= 0 && var153 < var178.hei) {
                                    wid3 = var178.wid;
                                    var197 = var178.collisions[var140 + var153 * var178.wid] & 1 != 0;
                                } else {
                                    var197 = true;
                                }
                                if (var197) {
                                    wid5 = var178.wid;
                                    if (var178.collisions[var140 + var153 * var178.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var33 = null;
                                            } else {
                                                var33 = this._level.map;
                                            }
                                            if (var140 >= 0 && var140 < var33.wid && var153 >= 0 && var153 < var33.hei) {
                                                if (var33.collisions[var140 + var153 * var33.wid] & 8 != 0) {
                                                    if (var140 < 0 || var140 >= var33.wid || var153 + 1 < 0 || var153 + 1 >= var33.hei || var33.collisions[var140 + (var153 + 1) * var33.wid] & 1 != 0) {
                                                        var48 = var140 >= 0 && var140 < var33.wid && var153 - 1 >= 0 && var153 - 1 < var33.hei && var33.collisions[var140 + (var153 - 1) * var33.wid] & 512 != 0;
                                                    } else {
                                                        var48 = true;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var33 = null;
                                    } else {
                                        var33 = this._level.map;
                                    }
                                    if (var140 >= 0 && var140 < var33.wid && var153 >= 0 && var153 < var33.hei) {
                                        if (var33.collisions[var140 + var153 * var33.wid] & 8 != 0) {
                                            if (var140 < 0 || var140 >= var33.wid || var153 + 1 < 0 || var153 + 1 >= var33.hei || var33.collisions[var140 + (var153 + 1) * var33.wid] & 1 != 0) {
                                                var48 = var140 >= 0 && var140 < var33.wid && var153 - 1 >= 0 && var153 - 1 < var33.hei && var33.collisions[var140 + (var153 - 1) * var33.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            }
                            if (!var48) {
                                if (this._level == null) {
                                    var264 = null;
                                } else {
                                    var264 = this._level.map;
                                }
                                var266 = cast(null, Int);
                                wid6 = var264.wid;
                                var269 = var140 + var153 * var264.wid;
                                if (var269 >= var264.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var51 = var264.fastSpots[var269];
                                    if (var51 != null) {
                                        if (var266 > 31) {
                                            var276 = var51.high;
                                        } else {
                                            var276 = var51.low;
                                        }
                                        var50 = var276 & 1 << var266 != 0;
                                    } else {
                                        var50 = false;
                                    }
                                }
                            } else {
                                var50 = true;
                            }
                            if (var50) {
                                if (this._level == null) {
                                    var282 = null;
                                } else {
                                    var282 = this._level.map;
                                }
                                if (var162 >= 0 && var162 < var282.wid && var175 >= 0 && var175 < var282.hei) {
                                    if (var162 >= 0 && var162 < var282.wid && var175 >= 0 && var175 < var282.hei) {
                                        wid7 = var282.wid;
                                        var304 = var282.collisions[var162 + var175 * var282.wid] & 1 != 0;
                                    } else {
                                        var304 = true;
                                    }
                                    if (var304) {
                                        wid8 = var282.wid;
                                        if (var282.collisions[var162 + var175 * var282.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var46 = null;
                                                } else {
                                                    var46 = this._level.map;
                                                }
                                                if (var162 >= 0 && var162 < var46.wid && var175 >= 0 && var175 < var46.hei) {
                                                    if (var46.collisions[var162 + var175 * var46.wid] & 8 != 0) {
                                                        if (var162 < 0 || var162 >= var46.wid || var175 + 1 < 0 || var175 + 1 >= var46.hei || var46.collisions[var162 + (var175 + 1) * var46.wid] & 1 != 0) {
                                                            var52 = var162 >= 0 && var162 < var46.wid && var175 - 1 >= 0 && var175 - 1 < var46.hei && var46.collisions[var162 + (var175 - 1) * var46.wid] & 512 != 0;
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
                                        if (this._level == null) {
                                            var46 = null;
                                        } else {
                                            var46 = this._level.map;
                                        }
                                        if (var162 >= 0 && var162 < var46.wid && var175 >= 0 && var175 < var46.hei) {
                                            if (var46.collisions[var162 + var175 * var46.wid] & 8 != 0) {
                                                if (var162 < 0 || var162 >= var46.wid || var175 + 1 < 0 || var175 + 1 >= var46.hei || var46.collisions[var162 + (var175 + 1) * var46.wid] & 1 != 0) {
                                                    var52 = var162 >= 0 && var162 < var46.wid && var175 - 1 >= 0 && var175 - 1 < var46.hei && var46.collisions[var162 + (var175 - 1) * var46.wid] & 512 != 0;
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
                                    if (this._level == null) {
                                        var373 = null;
                                    } else {
                                        var373 = this._level.map;
                                    }
                                    var375 = cast(null, Int);
                                    wid9 = var373.wid;
                                    var378 = var162 + var175 * var373.wid;
                                    if (var378 >= var373.fastSpots.length) {
                                        var53 = false;
                                    } else {
                                        var383 = var373.fastSpots[var378];
                                        if (var383 != null) {
                                            if (var375 > 31) {
                                                var387 = var383.high;
                                            } else {
                                                var387 = var383.low;
                                            }
                                            var53 = var387 & 1 << var375 != 0;
                                        } else {
                                            var53 = false;
                                        }
                                    }
                                } else {
                                    var53 = true;
                                }
                                var392 = !var53;
                            } else {
                                var392 = true;
                            }
                            if (var392) {
                                var131 = false;
                            } else {
                                var395 = var175 - var153;
                                var396 = var162 - var140;
                                var398 = (var395 < 0 ? -var395 : var395);
                                var400 = (var396 < 0 ? -var396 : var396);
                                var401 = var398 > var400;
                                if (var398 > var400) {
                                    var176 = var153;
                                    var40 = var140;
                                    var41 = var175;
                                    var42 = var162;
                                }
                                if (var41 < var176) {
                                    var402 = var176;
                                    var176 = var41;
                                    var41 = var402;
                                    var403 = var40;
                                    var40 = var42;
                                    var42 = var403;
                                }
                                var404 = var41 - var176;
                                var405 = var42 - var40;
                                var407 = Math.floor((var42 - var40 < 0 ? -var405 : var405));
                                var411 = Math.floor(var404 / 2.0);
                                var57 = var40;
                                var58 = (var40 < var42 ? 1 : -1);
                                var412 = true;
                                if (var401) {
                                    var60 = var41 + 1;
                                    for (var413 in var176...var60) {
                                        if (this._level == null) {
                                            var415 = null;
                                        } else {
                                            var415 = this._level.map;
                                        }
                                        if (var57 >= 0 && var57 < var415.wid && var413 >= 0 && var413 < var415.hei) {
                                            if (var57 >= 0 && var57 < var415.wid && var413 >= 0 && var413 < var415.hei) {
                                                wid4 = var415.wid;
                                                var434 = var415.collisions[var57 + var413 * var415.wid] & 1 != 0;
                                            } else {
                                                var434 = true;
                                            }
                                            if (var434) {
                                                wid10 = var415.wid;
                                                if (var415.collisions[var57 + var413 * var415.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var448 = null;
                                                        } else {
                                                            var448 = this._level.map;
                                                        }
                                                        if (var57 >= 0 && var57 < var448.wid && var413 >= 0 && var413 < var448.hei) {
                                                            if (var448.collisions[var57 + var413 * var448.wid] & 8 != 0) {
                                                                if (var57 < 0 || var57 >= var448.wid || var413 + 1 < 0 || var413 + 1 >= var448.hei || var448.collisions[var57 + (var413 + 1) * var448.wid] & 1 != 0) {
                                                                    var66 = var57 >= 0 && var57 < var448.wid && var413 - 1 >= 0 && var413 - 1 < var448.hei && var448.collisions[var57 + (var413 - 1) * var448.wid] & 512 != 0;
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
                                                if (this._level == null) {
                                                    var448 = null;
                                                } else {
                                                    var448 = this._level.map;
                                                }
                                                if (var57 >= 0 && var57 < var448.wid && var413 >= 0 && var413 < var448.hei) {
                                                    if (var448.collisions[var57 + var413 * var448.wid] & 8 != 0) {
                                                        if (var57 < 0 || var57 >= var448.wid || var413 + 1 < 0 || var413 + 1 >= var448.hei || var448.collisions[var57 + (var413 + 1) * var448.wid] & 1 != 0) {
                                                            var66 = var57 >= 0 && var57 < var448.wid && var413 - 1 >= 0 && var413 - 1 < var448.hei && var448.collisions[var57 + (var413 - 1) * var448.wid] & 512 != 0;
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
                                            if (this._level == null) {
                                                var502 = null;
                                            } else {
                                                var502 = this._level.map;
                                            }
                                            var504 = cast(null, Int);
                                            wid11 = var502.wid;
                                            var507 = var57 + var413 * var502.wid;
                                            if (var507 >= var502.fastSpots.length) {
                                                var68 = false;
                                            } else {
                                                var512 = var502.fastSpots[var507];
                                                if (var512 != null) {
                                                    if (var504 > 31) {
                                                        var516 = var512.high;
                                                    } else {
                                                        var516 = var512.low;
                                                    }
                                                    var68 = var516 & 1 << var504 != 0;
                                                } else {
                                                    var68 = false;
                                                }
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                        if (!var68) {
                                            var412 = false;
                                            break;
                                        }
                                        var522 = var411 - var407;
                                        var411 = var522;
                                        if (var522 < 0) {
                                            var57 += var58;
                                            var411 += var404;
                                        }
                                    }
                                } else {
                                    var528 = var41 + 1;
                                    for (var529 in var176...var528) {
                                        if (this._level == null) {
                                            var531 = null;
                                        } else {
                                            var531 = this._level.map;
                                        }
                                        if (var529 >= 0 && var529 < var531.wid && var57 >= 0 && var57 < var531.hei) {
                                            if (var529 >= 0 && var529 < var531.wid && var57 >= 0 && var57 < var531.hei) {
                                                wid12 = var531.wid;
                                                var553 = var531.collisions[var529 + var57 * var531.wid] & 1 != 0;
                                            } else {
                                                var553 = true;
                                            }
                                            if (var553) {
                                                wid13 = var531.wid;
                                                if (var531.collisions[var529 + var57 * var531.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var567 = null;
                                                        } else {
                                                            var567 = this._level.map;
                                                        }
                                                        if (var529 >= 0 && var529 < var567.wid && var57 >= 0 && var57 < var567.hei) {
                                                            if (var567.collisions[var529 + var57 * var567.wid] & 8 != 0) {
                                                                if (var529 < 0 || var529 >= var567.wid || var57 + 1 < 0 || var57 + 1 >= var567.hei || var567.collisions[var529 + (var57 + 1) * var567.wid] & 1 != 0) {
                                                                    var622 = var529 >= 0 && var529 < var567.wid && var57 - 1 >= 0 && var57 - 1 < var567.hei && var567.collisions[var529 + (var57 - 1) * var567.wid] & 512 != 0;
                                                                } else {
                                                                    var622 = true;
                                                                }
                                                            } else {
                                                                var622 = false;
                                                            }
                                                        } else {
                                                            var622 = false;
                                                        }
                                                    } else {
                                                        var622 = false;
                                                    }
                                                } else {
                                                    var622 = true;
                                                }
                                            } else {
                                                var622 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var567 = null;
                                                } else {
                                                    var567 = this._level.map;
                                                }
                                                if (var529 >= 0 && var529 < var567.wid && var57 >= 0 && var57 < var567.hei) {
                                                    if (var567.collisions[var529 + var57 * var567.wid] & 8 != 0) {
                                                        if (var529 < 0 || var529 >= var567.wid || var57 + 1 < 0 || var57 + 1 >= var567.hei || var567.collisions[var529 + (var57 + 1) * var567.wid] & 1 != 0) {
                                                            var622 = var529 >= 0 && var529 < var567.wid && var57 - 1 >= 0 && var57 - 1 < var567.hei && var567.collisions[var529 + (var57 - 1) * var567.wid] & 512 != 0;
                                                        } else {
                                                            var622 = true;
                                                        }
                                                    } else {
                                                        var622 = false;
                                                    }
                                                } else {
                                                    var622 = false;
                                                }
                                            } else {
                                                var622 = false;
                                            }
                                        }
                                        if (!var622) {
                                            if (this._level == null) {
                                                var624 = null;
                                            } else {
                                                var624 = this._level.map;
                                            }
                                            var626 = cast(null, Int);
                                            wid14 = var624.wid;
                                            var629 = var529 + var57 * var624.wid;
                                            if (var629 >= var624.fastSpots.length) {
                                                var632 = false;
                                            } else {
                                                var635 = var624.fastSpots[var629];
                                                if (var635 != null) {
                                                    if (var626 > 31) {
                                                        var639 = var635.high;
                                                    } else {
                                                        var639 = var635.low;
                                                    }
                                                    var632 = var639 & 1 << var626 != 0;
                                                } else {
                                                    var632 = false;
                                                }
                                            }
                                        } else {
                                            var632 = true;
                                        }
                                        if (!var632) {
                                            var412 = false;
                                            break;
                                        }
                                        var645 = var411 - var407;
                                        var411 = var645;
                                        if (var645 < 0) {
                                            var57 += var58;
                                            var411 += var404;
                                        }
                                    }
                                }
                                var131 = var412;
                            }
                        } else {
                            var649 = var140;
                            var650 = var153;
                            var651 = var162;
                            var652 = var175;
                            if (false) {
                                var69 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var69 = this.isPositionEmpty;
                            }
                            if (var69(var140, var153) && var69(var162, var175)) {
                                var656 = var175 - var153;
                                var657 = var162 - var140;
                                var659 = (var656 < 0 ? -var656 : var656);
                                var661 = (var657 < 0 ? -var657 : var657);
                                var662 = var659 > var661;
                                if (var659 > var661) {
                                    var649 = var153;
                                    var650 = var140;
                                    var651 = var175;
                                    var652 = var162;
                                }
                                if (var651 < var649) {
                                    var663 = var649;
                                    var649 = var651;
                                    var651 = var663;
                                    var664 = var650;
                                    var650 = var652;
                                    var652 = var664;
                                }
                                var665 = var651 - var649;
                                var666 = var652 - var650;
                                var670 = Math.floor((var652 - var650 < 0 ? -var666 : var666));
                                var674 = Math.floor(var665 / 2.0);
                                var675 = var650;
                                var676 = (var650 < var652 ? 1 : -1);
                                var677 = true;
                                if (var662) {
                                    var680 = var651 + 1;
                                    for (var681 in var649...var680) {
                                        if (!var69(var675, var681)) {
                                            var677 = false;
                                            break;
                                        }
                                        var684 = var674 - var670;
                                        var674 = var684;
                                        if (var684 < 0) {
                                            var675 += var676;
                                            var674 += var665;
                                        }
                                    }
                                } else {
                                    var690 = var651 + 1;
                                    for (var691 in var649...var690) {
                                        if (!var69(var691, var675)) {
                                            var677 = false;
                                            break;
                                        }
                                        var694 = var674 - var670;
                                        var674 = var694;
                                        if (var694 < 0) {
                                            var675 += var676;
                                            var674 += var665;
                                        }
                                    }
                                }
                                var131 = var677;
                            } else {
                                var131 = false;
                            }
                        }
                    }
                } else {
                    var131 = false;
                }
                if (var131) {
                    this.onActivate(e, false);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Examinable.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Examinable.__clid;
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
        var customId2: String = this.customId;
        if (customId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(customId2, null);
            var var20: Int = ofString2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var tipLabel2: String = this.tipLabel;
        if (tipLabel2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(tipLabel2, null);
            var var68: Int = ofString3.length + 1;
            if (var68 >= 0 && var68 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var68;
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
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var68);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        __ctx.addKnownRef(this.loreMan);
        var examineFrom2: Int = this.examineFrom;
        if (examineFrom2 >= 0 && examineFrom2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = examineFrom2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), examineFrom2);
            @:privateAccess out12.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("customId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("tipLabel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("loreMan");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LoreManager"));
        schema.fieldsNames.push("examineFrom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Examinable.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
        var var10: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var19 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var19 - 1, null);
            __ctx.inPos += var19 - 1;
        }
        this.customId = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var34: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var36: Int = input3.get(inPos3);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var36 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var36 - 1, null);
            __ctx.inPos += var36 - 1;
        }
        this.tipLabel = var10;
        this.loreMan = (cast __ctx.getRef(LoreManager, LoreManager.__clid) : LoreManager);
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var53: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var v0: Int = input4.get(inPos4);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.examineFrom = v0;
    }
}
