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
        super.setAffectS(31, 99999.0);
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
        var var19: Bool;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                var var4: LevelMap;
                if (by._level == null) {
                    var4 = null;
                } else {
                    var4 = by._level.map;
                }
                if (var4 != null) {
                    var var71: LevelMap;
                    if (by._level == null) {
                        var71 = null;
                    } else {
                        var71 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var73: Int;
                    var73 = by.cy + 1;
                    var var97: LevelMap;
                    var var99: Int;
                    var var100: Int;
                    if (byCx < 0 || byCx >= var71.wid || var73 < 0 || var73 >= var71.hei || var71.collisions[byCx + var73 * var71.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var9: LevelMap;
                        if (by._level == null) {
                            var9 = null;
                        } else {
                            var9 = by._level.map;
                        }
                        var groundYr: Float;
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
        var var117: Bool;
        var var25: Null<Int>;
        var var26: Entity;
        var var30: Bool;
        if (var19 && !this.cd.fastCheck.exists(811597824)) {
            var117 = false;
            var25 = null;
            var26 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var30 = false;
            } else {
                var var120: LevelMap;
                if (by._level == null) {
                    var120 = null;
                } else {
                    var120 = by._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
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
            var var197: LevelMap;
            if (by._level == null) {
                var197 = null;
            } else {
                var197 = by._level.map;
            }
            var var230: LevelMap;
            var var43: Bool;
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
            var var46: Bool;
            if (!var43) {
                var var284: LevelMap;
                if (by._level == null) {
                    var284 = null;
                } else {
                    var284 = by._level.map;
                }
                var var286: Int;
                var286 = cast(var25, Int);
                var var289: Int;
                var289 = var161 + var172 * var284.wid;
                if (var289 >= var284.fastSpots.length) {
                    var46 = false;
                } else {
                    var var47: SpotFlags;
                    var47 = var284.fastSpots[var289];
                    if (var47 != null) {
                        var var294: Int;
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
            var var410: Bool;
            if (var46) {
                var var300: LevelMap;
                if (by._level == null) {
                    var300 = null;
                } else {
                    var300 = by._level.map;
                }
                var var21: LevelMap;
                var var49: Bool;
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
                var var50: Bool;
                if (!var49) {
                    var var391: LevelMap;
                    if (by._level == null) {
                        var391 = null;
                    } else {
                        var391 = by._level.map;
                    }
                    var var393: Int;
                    var393 = cast(var25, Int);
                    var var396: Int;
                    var396 = var181 + var192 * var391.wid;
                    if (var396 >= var391.fastSpots.length) {
                        var50 = false;
                    } else {
                        var var401: SpotFlags;
                        var401 = var391.fastSpots[var396];
                        if (var401 != null) {
                            var var405: Int;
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
                var var420: Int;
                var420 = var193;
                var193 = var195;
                var195 = var420;
                var var421: Int;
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
                var var57: Int;
                var57 = var195 + 1;
                for (var431 in var193...var57) {
                    var var433: LevelMap;
                    if (var26._level == null) {
                        var433 = null;
                    } else {
                        var433 = var26._level.map;
                    }
                    var var466: LevelMap;
                    var var63: Bool;
                    if (var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei) {
                        var var452: Bool;
                        if (var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei) {
                            var wid2: Int;
                            wid2 = var433.wid;
                            var452 = var433.collisions[var54 + var431 * var433.wid] & 1 != 0;
                        } else {
                            var452 = true;
                        }
                        if (var452) {
                            var wid3: Int;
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
                    var var65: Bool;
                    if (!var63) {
                        var var520: LevelMap;
                        if (var26._level == null) {
                            var520 = null;
                        } else {
                            var520 = var26._level.map;
                        }
                        var var522: Int;
                        var522 = cast(var25, Int);
                        var wid4: Int;
                        wid4 = var520.wid;
                        var var525: Int;
                        var525 = var54 + var431 * var520.wid;
                        if (var525 >= var520.fastSpots.length) {
                            var65 = false;
                        } else {
                            var var530: SpotFlags;
                            var530 = var520.fastSpots[var525];
                            if (var530 != null) {
                                var var534: Int;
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
                    var var540: Int;
                    var540 = var429 - var425;
                    var429 = var540;
                    if (var540 < 0) {
                        var54 += var55;
                        var429 += var422;
                    }
                }
            } else {
                var var546: Int;
                var546 = var195 + 1;
                for (var547 in var193...var546) {
                    var var549: LevelMap;
                    if (var26._level == null) {
                        var549 = null;
                    } else {
                        var549 = var26._level.map;
                    }
                    var var585: LevelMap;
                    var var640: Bool;
                    if (var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei) {
                        var var571: Bool;
                        if (var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei) {
                            var wid5: Int;
                            wid5 = var549.wid;
                            var571 = var549.collisions[var547 + var54 * var549.wid] & 1 != 0;
                        } else {
                            var571 = true;
                        }
                        if (var571) {
                            var wid6: Int;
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
                    var var650: Bool;
                    if (!var640) {
                        var var642: LevelMap;
                        if (var26._level == null) {
                            var642 = null;
                        } else {
                            var642 = var26._level.map;
                        }
                        var var644: Int;
                        var644 = cast(var25, Int);
                        var wid7: Int;
                        wid7 = var642.wid;
                        var var647: Int;
                        var647 = var547 + var54 * var642.wid;
                        if (var647 >= var642.fastSpots.length) {
                            var650 = false;
                        } else {
                            var var653: SpotFlags;
                            var653 = var642.fastSpots[var647];
                            if (var653 != null) {
                                var var657: Int;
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
                    var var663: Int;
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
        var var66: ((Int, Int) -> Bool);
        if (var117) {
            var66 = by.isPositionEmptyWithoutOneWay;
        } else {
            var66 = by.isPositionEmpty;
        }
        var var675: Int;
        var var677: Int;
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
                var var702: Int;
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
                var var712: Int;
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
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(811597824, 99999.0 * this.cd.baseFps, false);
    }

    public function hideToolTip(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(813694976, 99999.0 * this.cd.baseFps, false);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.cd._hasSetF(641728512, this.cd.baseFps, false)) {
            return;
        }
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.triggerability = Triggerability.Never;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(811597824);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(813694976);
        if (this.loreMan != null) {
            this.loreMan.onExaminableActivation(this.customId, this, by);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(811597824)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var74: pr.Level;
                var74 = this._level;
                var var23: Bool;
                if (!this._level.game.hasCinematic()) {
                    var var15: Float;
                    if (e == null) {
                        var15 = 99999.0;
                    } else {
                        var var76: Float;
                        if (e == null) {
                            var76 = 99999.0;
                        } else {
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx2: Float;
                            cx2 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var var79: Float;
                            var79 = cx2 + this.xr;
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var83: Float;
                            var83 = var79 - (eCx2 + e.xr);
                            var cy2: Int;
                            cy2 = this.cy;
                            var cy3: Float;
                            cy3 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var var87: Float;
                            var87 = cy3 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var89: Float;
                            var89 = var87 - 0.020833333333333332 * this.hei;
                            var eCy: Int;
                            eCy = e.cy;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var var93: Float;
                            var93 = eCy2 + e.yr;
                            var eHei: Float;
                            eHei = e.hei;
                            var var96: Float;
                            var96 = var89 - (var93 - 0.020833333333333332 * e.hei);
                            var76 = var83 * var83 + var96 * var96;
                        }
                        var15 = Math.sqrt(var76);
                    }
                    var23 = var15 <= 2.0;
                } else {
                    var23 = false;
                }
                var var131: Bool;
                if (var23) {
                    var var30: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var30 = false;
                    } else {
                        var var29: LevelMap;
                        if (this._level == null) {
                            var29 = null;
                        } else {
                            var29 = this._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var29.wid && eCy3 >= 0 && eCy3 < var29.hei) {
                            var wid2: Int;
                            wid2 = var29.wid;
                            var30 = var29.collisions[eCx3 + eCy3 * var29.wid] & 1 != 0;
                        } else {
                            var30 = true;
                        }
                    }
                    if (var30) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var121: Int;
                        var121 = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var131 = super.sightCheckCase(var121, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var140: Int;
                        var140 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var146: Float;
                        var146 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var var153: Int;
                        var153 = Std.int((var146 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var162: Int;
                        var162 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var168: Float;
                        var168 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var175: Int;
                        var175 = Std.int((var168 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var176: Int;
                            var176 = var140;
                            var var40: Int;
                            var40 = var153;
                            var var41: Int;
                            var41 = var162;
                            var var42: Int;
                            var42 = var175;
                            var var178: LevelMap;
                            if (this._level == null) {
                                var178 = null;
                            } else {
                                var178 = this._level.map;
                            }
                            var var33: LevelMap;
                            var var48: Bool;
                            if (var140 >= 0 && var140 < var178.wid && var153 >= 0 && var153 < var178.hei) {
                                var var197: Bool;
                                if (var140 >= 0 && var140 < var178.wid && var153 >= 0 && var153 < var178.hei) {
                                    var wid3: Int;
                                    wid3 = var178.wid;
                                    var197 = var178.collisions[var140 + var153 * var178.wid] & 1 != 0;
                                } else {
                                    var197 = true;
                                }
                                if (var197) {
                                    var wid5: Int;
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
                            var var50: Bool;
                            if (!var48) {
                                var var264: LevelMap;
                                if (this._level == null) {
                                    var264 = null;
                                } else {
                                    var264 = this._level.map;
                                }
                                var var266: Int;
                                var266 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var264.wid;
                                var var269: Int;
                                var269 = var140 + var153 * var264.wid;
                                if (var269 >= var264.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var var51: SpotFlags;
                                    var51 = var264.fastSpots[var269];
                                    if (var51 != null) {
                                        var var276: Int;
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
                            var var392: Bool;
                            if (var50) {
                                var var282: LevelMap;
                                if (this._level == null) {
                                    var282 = null;
                                } else {
                                    var282 = this._level.map;
                                }
                                var var46: LevelMap;
                                var var52: Bool;
                                if (var162 >= 0 && var162 < var282.wid && var175 >= 0 && var175 < var282.hei) {
                                    var var304: Bool;
                                    if (var162 >= 0 && var162 < var282.wid && var175 >= 0 && var175 < var282.hei) {
                                        var wid7: Int;
                                        wid7 = var282.wid;
                                        var304 = var282.collisions[var162 + var175 * var282.wid] & 1 != 0;
                                    } else {
                                        var304 = true;
                                    }
                                    if (var304) {
                                        var wid8: Int;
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
                                var var53: Bool;
                                if (!var52) {
                                    var var373: LevelMap;
                                    if (this._level == null) {
                                        var373 = null;
                                    } else {
                                        var373 = this._level.map;
                                    }
                                    var var375: Int;
                                    var375 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var373.wid;
                                    var var378: Int;
                                    var378 = var162 + var175 * var373.wid;
                                    if (var378 >= var373.fastSpots.length) {
                                        var53 = false;
                                    } else {
                                        var var383: SpotFlags;
                                        var383 = var373.fastSpots[var378];
                                        if (var383 != null) {
                                            var var387: Int;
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
                                var var395: Int;
                                var395 = var175 - var153;
                                var var396: Int;
                                var396 = var162 - var140;
                                var var398: Int;
                                var398 = (var395 < 0 ? -var395 : var395);
                                var var400: Int;
                                var400 = (var396 < 0 ? -var396 : var396);
                                var var401: Bool;
                                var401 = var398 > var400;
                                if (var398 > var400) {
                                    var176 = var153;
                                    var40 = var140;
                                    var41 = var175;
                                    var42 = var162;
                                }
                                if (var41 < var176) {
                                    var var402: Int;
                                    var402 = var176;
                                    var176 = var41;
                                    var41 = var402;
                                    var var403: Int;
                                    var403 = var40;
                                    var40 = var42;
                                    var42 = var403;
                                }
                                var var404: Int;
                                var404 = var41 - var176;
                                var var405: Int;
                                var405 = var42 - var40;
                                var var407: Int;
                                var407 = Math.floor((var42 - var40 < 0 ? -var405 : var405));
                                var var411: Int;
                                var411 = Math.floor(var404 / 2.0);
                                var var57: Int;
                                var57 = var40;
                                var var58: Int;
                                var58 = (var40 < var42 ? 1 : -1);
                                var var412: Bool;
                                var412 = true;
                                if (var401) {
                                    var var60: Int;
                                    var60 = var41 + 1;
                                    for (var413 in var176...var60) {
                                        var var415: LevelMap;
                                        if (this._level == null) {
                                            var415 = null;
                                        } else {
                                            var415 = this._level.map;
                                        }
                                        var var448: LevelMap;
                                        var var66: Bool;
                                        if (var57 >= 0 && var57 < var415.wid && var413 >= 0 && var413 < var415.hei) {
                                            var var434: Bool;
                                            if (var57 >= 0 && var57 < var415.wid && var413 >= 0 && var413 < var415.hei) {
                                                var wid4: Int;
                                                wid4 = var415.wid;
                                                var434 = var415.collisions[var57 + var413 * var415.wid] & 1 != 0;
                                            } else {
                                                var434 = true;
                                            }
                                            if (var434) {
                                                var wid10: Int;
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
                                        var var68: Bool;
                                        if (!var66) {
                                            var var502: LevelMap;
                                            if (this._level == null) {
                                                var502 = null;
                                            } else {
                                                var502 = this._level.map;
                                            }
                                            var var504: Int;
                                            var504 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var502.wid;
                                            var var507: Int;
                                            var507 = var57 + var413 * var502.wid;
                                            if (var507 >= var502.fastSpots.length) {
                                                var68 = false;
                                            } else {
                                                var var512: SpotFlags;
                                                var512 = var502.fastSpots[var507];
                                                if (var512 != null) {
                                                    var var516: Int;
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
                                        var var522: Int;
                                        var522 = var411 - var407;
                                        var411 = var522;
                                        if (var522 < 0) {
                                            var57 += var58;
                                            var411 += var404;
                                        }
                                    }
                                } else {
                                    var var528: Int;
                                    var528 = var41 + 1;
                                    for (var529 in var176...var528) {
                                        var var531: LevelMap;
                                        if (this._level == null) {
                                            var531 = null;
                                        } else {
                                            var531 = this._level.map;
                                        }
                                        var var567: LevelMap;
                                        var var622: Bool;
                                        if (var529 >= 0 && var529 < var531.wid && var57 >= 0 && var57 < var531.hei) {
                                            var var553: Bool;
                                            if (var529 >= 0 && var529 < var531.wid && var57 >= 0 && var57 < var531.hei) {
                                                var wid12: Int;
                                                wid12 = var531.wid;
                                                var553 = var531.collisions[var529 + var57 * var531.wid] & 1 != 0;
                                            } else {
                                                var553 = true;
                                            }
                                            if (var553) {
                                                var wid13: Int;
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
                                        var var632: Bool;
                                        if (!var622) {
                                            var var624: LevelMap;
                                            if (this._level == null) {
                                                var624 = null;
                                            } else {
                                                var624 = this._level.map;
                                            }
                                            var var626: Int;
                                            var626 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var624.wid;
                                            var var629: Int;
                                            var629 = var529 + var57 * var624.wid;
                                            if (var629 >= var624.fastSpots.length) {
                                                var632 = false;
                                            } else {
                                                var var635: SpotFlags;
                                                var635 = var624.fastSpots[var629];
                                                if (var635 != null) {
                                                    var var639: Int;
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
                                        var var645: Int;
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
                            var var649: Int;
                            var649 = var140;
                            var var650: Int;
                            var650 = var153;
                            var var651: Int;
                            var651 = var162;
                            var var652: Int;
                            var652 = var175;
                            var var69: ((Int, Int) -> Bool);
                            if (false) {
                                var69 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var69 = this.isPositionEmpty;
                            }
                            if (var69(var140, var153) && var69(var162, var175)) {
                                var var656: Int;
                                var656 = var175 - var153;
                                var var657: Int;
                                var657 = var162 - var140;
                                var var659: Int;
                                var659 = (var656 < 0 ? -var656 : var656);
                                var var661: Int;
                                var661 = (var657 < 0 ? -var657 : var657);
                                var var662: Bool;
                                var662 = var659 > var661;
                                if (var659 > var661) {
                                    var649 = var153;
                                    var650 = var140;
                                    var651 = var175;
                                    var652 = var162;
                                }
                                if (var651 < var649) {
                                    var var663: Int;
                                    var663 = var649;
                                    var649 = var651;
                                    var651 = var663;
                                    var var664: Int;
                                    var664 = var650;
                                    var650 = var652;
                                    var652 = var664;
                                }
                                var var665: Int;
                                var665 = var651 - var649;
                                var var666: Int;
                                var666 = var652 - var650;
                                var var670: Int;
                                var670 = Math.floor((var652 - var650 < 0 ? -var666 : var666));
                                var var674: Int;
                                var674 = Math.floor(var665 / 2.0);
                                var var675: Int;
                                var675 = var650;
                                var var676: Int;
                                var676 = (var650 < var652 ? 1 : -1);
                                var var677: Bool;
                                var677 = true;
                                if (var662) {
                                    var var680: Int;
                                    var680 = var651 + 1;
                                    for (var681 in var649...var680) {
                                        if (!var69(var675, var681)) {
                                            var677 = false;
                                            break;
                                        }
                                        var var684: Int;
                                        var684 = var674 - var670;
                                        var674 = var684;
                                        if (var684 < 0) {
                                            var675 += var676;
                                            var674 += var665;
                                        }
                                    }
                                } else {
                                    var var690: Int;
                                    var690 = var651 + 1;
                                    for (var691 in var649...var690) {
                                        if (!var69(var691, var675)) {
                                            var677 = false;
                                            break;
                                        }
                                        var var694: Int;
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
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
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
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var68;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var19: Int = __ctx.input.get(__ctx.inPos++);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: String;
        if (var19 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var19 - 1, null);
            __ctx.inPos += var19 - 1;
        }
        this.customId = var8;
        var var36: Int = __ctx.input.get(__ctx.inPos++);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var10: String;
        if (var36 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var36 - 1, null);
            __ctx.inPos += var36 - 1;
        }
        this.tipLabel = var10;
        this.loreMan = (cast __ctx.getRef(LoreManager, LoreManager.__clid) : LoreManager);
        var v0: Int = __ctx.input.get(__ctx.inPos++);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.examineFrom = v0;
    }
}
