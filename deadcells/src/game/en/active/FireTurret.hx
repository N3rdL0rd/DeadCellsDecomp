// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FireTurret extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.FireTurret);
    public static var __eclids: Array<Int> = [64149, 41031, 30318, 38538];

    public var rangeCase: Int;
    public var leftMax: Int;
    public var rightMax: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.FireTurret {
        var e: en.active.FireTurret = new en.active.FireTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretFlame", 0.5, 0.5, null, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int((cast 11) * 0.5);
        super.clearActiveCells();
        var var12: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var12) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        var var8: tool.Team.TeamMobIterator;
        var e: en.Mob;
        var exists2: Bool;
        var var20: Bool;
        var var18: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var wid2: Int;
        var eCx2: Int;
        var var123: Int;
        var eCy2: Int;
        var var133: Bool;
        var cx4: Int;
        var cx2: Float;
        var xr2: Float;
        var var140: Int;
        var cy3: Int;
        var cy4: Float;
        var yr2: Float;
        var var145: Float;
        var hei2: Float;
        var var151: Int;
        var eCx3: Int;
        var eCx4: Float;
        var eXr: Float;
        var var160: Int;
        var eCy3: Int;
        var eCy4: Float;
        var eYr: Float;
        var var165: Float;
        var eHei: Float;
        var var171: Int;
        var var172: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var174: LevelMap;
        var wid3: Int;
        var var193: Bool;
        var wid5: Int;
        var var22: LevelMap;
        var var43: Bool;
        var var260: LevelMap;
        var var262: Int;
        var wid6: Int;
        var var265: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var273: Int;
        var var279: LevelMap;
        var wid7: Int;
        var var301: Bool;
        var wid8: Int;
        var var41: LevelMap;
        var var47: Bool;
        var var370: LevelMap;
        var var372: Int;
        var wid9: Int;
        var var375: Int;
        var var48: Bool;
        var var380: SpotFlags;
        var var384: Int;
        var var389: Bool;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var397: Int;
        var var398: Bool;
        var var399: Int;
        var var400: Int;
        var var401: Int;
        var var402: Int;
        var var404: Int;
        var var408: Int;
        var var52: Int;
        var var53: Int;
        var var409: Bool;
        var var55: Int;
        var var412: LevelMap;
        var wid4: Int;
        var var431: Bool;
        var wid10: Int;
        var var445: LevelMap;
        var var61: Bool;
        var var499: LevelMap;
        var var501: Int;
        var wid11: Int;
        var var504: Int;
        var var63: Bool;
        var var509: SpotFlags;
        var var513: Int;
        var var519: Int;
        var var525: Int;
        var var528: LevelMap;
        var wid12: Int;
        var var550: Bool;
        var wid13: Int;
        var var564: LevelMap;
        var var619: Bool;
        var var621: LevelMap;
        var var623: Int;
        var wid14: Int;
        var var626: Int;
        var var629: Bool;
        var var632: SpotFlags;
        var var636: Int;
        var var642: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var649: Int;
        var var64: ((Int, Int) -> Bool);
        var var653: Int;
        var var654: Int;
        var var656: Int;
        var var658: Int;
        var var659: Bool;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var667: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Bool;
        var var677: Int;
        var var681: Int;
        var var687: Int;
        var var691: Int;
        if (this.affects[37].length > 0) {
            return null;
        }
        if (this._team == null) {
            var8 = null;
        } else {
            var var68: tool.Team = this._team;
            var8 = var68.opponentMobsIterator.reset(var68);
        }
        while (true) {
            var team2: tool.Team = var8.team;
            if (var8.team.opposingTeams == null) {
                break;
            }
            var team3: tool.Team = var8.team;
            if (var8.teamIdx >= var8.team.opposingTeams.length) {
                break;
            }
            var team4: tool.Team = var8.team;
            if (var8.team.opposingTeams[var8.teamIdx] == null) {
                break;
            }
            var team5: tool.Team = var8.team;
            if (var8.memberIdx >= var8.team.opposingTeams[var8.teamIdx].asMobs.length) {
                break;
            }
            e = var8.next();
            var cx3: Int = this.cx;
            var var95: Int = e.cx - this.cx;
            var cy2: Int = this.cy;
            exists2 = this.activeCells.exists(Const.coordId(var95, e.cy - this.cy));
            if (exists2 && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var20 = false;
                } else {
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        var18 = this._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var18.wid && eCy >= 0 && eCy < var18.hei) {
                        wid2 = var18.wid;
                        var20 = var18.collisions[eCx + eCy * var18.wid] & 1 != 0;
                    } else {
                        var20 = true;
                    }
                }
                if (var20) {
                    eCx2 = e.cx;
                    var123 = e.cx - 1;
                    eCy2 = e.cy;
                    var133 = super.sightCheckCase(var123, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    cx4 = this.cx;
                    cx2 = this.cx;
                    xr2 = this.xr;
                    var140 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    cy3 = this.cy;
                    cy4 = this.cy;
                    yr2 = this.yr;
                    var145 = (cy4 + this.yr) * 24.0;
                    hei2 = this.hei;
                    var151 = Std.int((var145 - this.hei * 0.5) / 24.0);
                    eCx3 = e.cx;
                    eCx4 = e.cx;
                    eXr = e.xr;
                    var160 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    eCy3 = e.cy;
                    eCy4 = e.cy;
                    eYr = e.yr;
                    var165 = (eCy4 + e.yr) * 24.0;
                    eHei = e.hei;
                    var171 = Std.int((var165 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var172 = var140;
                        var35 = var151;
                        var36 = var160;
                        var37 = var171;
                        if (this._level == null) {
                            var174 = null;
                        } else {
                            var174 = this._level.map;
                        }
                        if (var140 >= 0 && var140 < var174.wid && var151 >= 0 && var151 < var174.hei) {
                            if (var140 >= 0 && var140 < var174.wid && var151 >= 0 && var151 < var174.hei) {
                                wid3 = var174.wid;
                                var193 = var174.collisions[var140 + var151 * var174.wid] & 1 != 0;
                            } else {
                                var193 = true;
                            }
                            if (var193) {
                                wid5 = var174.wid;
                                if (var174.collisions[var140 + var151 * var174.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var22 = null;
                                        } else {
                                            var22 = this._level.map;
                                        }
                                        if (var140 >= 0 && var140 < var22.wid && var151 >= 0 && var151 < var22.hei) {
                                            if (var22.collisions[var140 + var151 * var22.wid] & 8 != 0) {
                                                if (var140 < 0 || var140 >= var22.wid || var151 + 1 < 0 || var151 + 1 >= var22.hei || var22.collisions[var140 + (var151 + 1) * var22.wid] & 1 != 0) {
                                                    var43 = var140 >= 0 && var140 < var22.wid && var151 - 1 >= 0 && var151 - 1 < var22.hei && var22.collisions[var140 + (var151 - 1) * var22.wid] & 512 != 0;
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
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = this._level.map;
                                }
                                if (var140 >= 0 && var140 < var22.wid && var151 >= 0 && var151 < var22.hei) {
                                    if (var22.collisions[var140 + var151 * var22.wid] & 8 != 0) {
                                        if (var140 < 0 || var140 >= var22.wid || var151 + 1 < 0 || var151 + 1 >= var22.hei || var22.collisions[var140 + (var151 + 1) * var22.wid] & 1 != 0) {
                                            var43 = var140 >= 0 && var140 < var22.wid && var151 - 1 >= 0 && var151 - 1 < var22.hei && var22.collisions[var140 + (var151 - 1) * var22.wid] & 512 != 0;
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
                            if (this._level == null) {
                                var260 = null;
                            } else {
                                var260 = this._level.map;
                            }
                            var262 = cast(null, Int);
                            wid6 = var260.wid;
                            var265 = var140 + var151 * var260.wid;
                            if (var265 >= var260.fastSpots.length) {
                                var45 = false;
                            } else {
                                var46 = var260.fastSpots[var265];
                                if (var46 != null) {
                                    if (var262 > 31) {
                                        var273 = var46.high;
                                    } else {
                                        var273 = var46.low;
                                    }
                                    var45 = var273 & 1 << var262 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        if (var45) {
                            if (this._level == null) {
                                var279 = null;
                            } else {
                                var279 = this._level.map;
                            }
                            if (var160 >= 0 && var160 < var279.wid && var171 >= 0 && var171 < var279.hei) {
                                if (var160 >= 0 && var160 < var279.wid && var171 >= 0 && var171 < var279.hei) {
                                    wid7 = var279.wid;
                                    var301 = var279.collisions[var160 + var171 * var279.wid] & 1 != 0;
                                } else {
                                    var301 = true;
                                }
                                if (var301) {
                                    wid8 = var279.wid;
                                    if (var279.collisions[var160 + var171 * var279.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var41 = null;
                                            } else {
                                                var41 = this._level.map;
                                            }
                                            if (var160 >= 0 && var160 < var41.wid && var171 >= 0 && var171 < var41.hei) {
                                                if (var41.collisions[var160 + var171 * var41.wid] & 8 != 0) {
                                                    if (var160 < 0 || var160 >= var41.wid || var171 + 1 < 0 || var171 + 1 >= var41.hei || var41.collisions[var160 + (var171 + 1) * var41.wid] & 1 != 0) {
                                                        var47 = var160 >= 0 && var160 < var41.wid && var171 - 1 >= 0 && var171 - 1 < var41.hei && var41.collisions[var160 + (var171 - 1) * var41.wid] & 512 != 0;
                                                    } else {
                                                        var47 = true;
                                                    }
                                                } else {
                                                    var47 = false;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var160 >= 0 && var160 < var41.wid && var171 >= 0 && var171 < var41.hei) {
                                        if (var41.collisions[var160 + var171 * var41.wid] & 8 != 0) {
                                            if (var160 < 0 || var160 >= var41.wid || var171 + 1 < 0 || var171 + 1 >= var41.hei || var41.collisions[var160 + (var171 + 1) * var41.wid] & 1 != 0) {
                                                var47 = var160 >= 0 && var160 < var41.wid && var171 - 1 >= 0 && var171 - 1 < var41.hei && var41.collisions[var160 + (var171 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            if (!var47) {
                                if (this._level == null) {
                                    var370 = null;
                                } else {
                                    var370 = this._level.map;
                                }
                                var372 = cast(null, Int);
                                wid9 = var370.wid;
                                var375 = var160 + var171 * var370.wid;
                                if (var375 >= var370.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var380 = var370.fastSpots[var375];
                                    if (var380 != null) {
                                        if (var372 > 31) {
                                            var384 = var380.high;
                                        } else {
                                            var384 = var380.low;
                                        }
                                        var48 = var384 & 1 << var372 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            var389 = !var48;
                        } else {
                            var389 = true;
                        }
                        if (var389) {
                            var133 = false;
                        } else {
                            var392 = var171 - var151;
                            var393 = var160 - var140;
                            var395 = (var392 < 0 ? -var392 : var392);
                            var397 = (var393 < 0 ? -var393 : var393);
                            var398 = var395 > var397;
                            if (var395 > var397) {
                                var172 = var151;
                                var35 = var140;
                                var36 = var171;
                                var37 = var160;
                            }
                            if (var36 < var172) {
                                var399 = var172;
                                var172 = var36;
                                var36 = var399;
                                var400 = var35;
                                var35 = var37;
                                var37 = var400;
                            }
                            var401 = var36 - var172;
                            var402 = var37 - var35;
                            var404 = Math.floor((var37 - var35 < 0 ? -var402 : var402));
                            var408 = Math.floor(var401 / 2.0);
                            var52 = var35;
                            var53 = (var35 < var37 ? 1 : -1);
                            var409 = true;
                            if (var398) {
                                var55 = var36 + 1;
                                for (var410 in var172...var55) {
                                    if (this._level == null) {
                                        var412 = null;
                                    } else {
                                        var412 = this._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                        if (var52 >= 0 && var52 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                            wid4 = var412.wid;
                                            var431 = var412.collisions[var52 + var410 * var412.wid] & 1 != 0;
                                        } else {
                                            var431 = true;
                                        }
                                        if (var431) {
                                            wid10 = var412.wid;
                                            if (var412.collisions[var52 + var410 * var412.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var445 = null;
                                                    } else {
                                                        var445 = this._level.map;
                                                    }
                                                    if (var52 >= 0 && var52 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                        if (var445.collisions[var52 + var410 * var445.wid] & 8 != 0) {
                                                            if (var52 < 0 || var52 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var52 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                                var61 = var52 >= 0 && var52 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var52 + (var410 - 1) * var445.wid] & 512 != 0;
                                                            } else {
                                                                var61 = true;
                                                            }
                                                        } else {
                                                            var61 = false;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var445 = null;
                                            } else {
                                                var445 = this._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                if (var445.collisions[var52 + var410 * var445.wid] & 8 != 0) {
                                                    if (var52 < 0 || var52 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var52 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                        var61 = var52 >= 0 && var52 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var52 + (var410 - 1) * var445.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                    if (!var61) {
                                        if (this._level == null) {
                                            var499 = null;
                                        } else {
                                            var499 = this._level.map;
                                        }
                                        var501 = cast(null, Int);
                                        wid11 = var499.wid;
                                        var504 = var52 + var410 * var499.wid;
                                        if (var504 >= var499.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            var509 = var499.fastSpots[var504];
                                            if (var509 != null) {
                                                if (var501 > 31) {
                                                    var513 = var509.high;
                                                } else {
                                                    var513 = var509.low;
                                                }
                                                var63 = var513 & 1 << var501 != 0;
                                            } else {
                                                var63 = false;
                                            }
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                    if (!var63) {
                                        var409 = false;
                                        break;
                                    }
                                    var519 = var408 - var404;
                                    var408 = var519;
                                    if (var519 < 0) {
                                        var52 += var53;
                                        var408 += var401;
                                    }
                                }
                            } else {
                                var525 = var36 + 1;
                                for (var526 in var172...var525) {
                                    if (this._level == null) {
                                        var528 = null;
                                    } else {
                                        var528 = this._level.map;
                                    }
                                    if (var526 >= 0 && var526 < var528.wid && var52 >= 0 && var52 < var528.hei) {
                                        if (var526 >= 0 && var526 < var528.wid && var52 >= 0 && var52 < var528.hei) {
                                            wid12 = var528.wid;
                                            var550 = var528.collisions[var526 + var52 * var528.wid] & 1 != 0;
                                        } else {
                                            var550 = true;
                                        }
                                        if (var550) {
                                            wid13 = var528.wid;
                                            if (var528.collisions[var526 + var52 * var528.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var564 = null;
                                                    } else {
                                                        var564 = this._level.map;
                                                    }
                                                    if (var526 >= 0 && var526 < var564.wid && var52 >= 0 && var52 < var564.hei) {
                                                        if (var564.collisions[var526 + var52 * var564.wid] & 8 != 0) {
                                                            if (var526 < 0 || var526 >= var564.wid || var52 + 1 < 0 || var52 + 1 >= var564.hei || var564.collisions[var526 + (var52 + 1) * var564.wid] & 1 != 0) {
                                                                var619 = var526 >= 0 && var526 < var564.wid && var52 - 1 >= 0 && var52 - 1 < var564.hei && var564.collisions[var526 + (var52 - 1) * var564.wid] & 512 != 0;
                                                            } else {
                                                                var619 = true;
                                                            }
                                                        } else {
                                                            var619 = false;
                                                        }
                                                    } else {
                                                        var619 = false;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = true;
                                            }
                                        } else {
                                            var619 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var564 = null;
                                            } else {
                                                var564 = this._level.map;
                                            }
                                            if (var526 >= 0 && var526 < var564.wid && var52 >= 0 && var52 < var564.hei) {
                                                if (var564.collisions[var526 + var52 * var564.wid] & 8 != 0) {
                                                    if (var526 < 0 || var526 >= var564.wid || var52 + 1 < 0 || var52 + 1 >= var564.hei || var564.collisions[var526 + (var52 + 1) * var564.wid] & 1 != 0) {
                                                        var619 = var526 >= 0 && var526 < var564.wid && var52 - 1 >= 0 && var52 - 1 < var564.hei && var564.collisions[var526 + (var52 - 1) * var564.wid] & 512 != 0;
                                                    } else {
                                                        var619 = true;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = false;
                                        }
                                    }
                                    if (!var619) {
                                        if (this._level == null) {
                                            var621 = null;
                                        } else {
                                            var621 = this._level.map;
                                        }
                                        var623 = cast(null, Int);
                                        wid14 = var621.wid;
                                        var626 = var526 + var52 * var621.wid;
                                        if (var626 >= var621.fastSpots.length) {
                                            var629 = false;
                                        } else {
                                            var632 = var621.fastSpots[var626];
                                            if (var632 != null) {
                                                if (var623 > 31) {
                                                    var636 = var632.high;
                                                } else {
                                                    var636 = var632.low;
                                                }
                                                var629 = var636 & 1 << var623 != 0;
                                            } else {
                                                var629 = false;
                                            }
                                        }
                                    } else {
                                        var629 = true;
                                    }
                                    if (!var629) {
                                        var409 = false;
                                        break;
                                    }
                                    var642 = var408 - var404;
                                    var408 = var642;
                                    if (var642 < 0) {
                                        var52 += var53;
                                        var408 += var401;
                                    }
                                }
                            }
                            var133 = var409;
                        }
                    } else {
                        var646 = var140;
                        var647 = var151;
                        var648 = var160;
                        var649 = var171;
                        if (false) {
                            var64 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var64 = this.isPositionEmpty;
                        }
                        if (var64(var140, var151) && var64(var160, var171)) {
                            var653 = var171 - var151;
                            var654 = var160 - var140;
                            var656 = (var653 < 0 ? -var653 : var653);
                            var658 = (var654 < 0 ? -var654 : var654);
                            var659 = var656 > var658;
                            if (var656 > var658) {
                                var646 = var151;
                                var647 = var140;
                                var648 = var171;
                                var649 = var160;
                            }
                            if (var648 < var646) {
                                var660 = var646;
                                var646 = var648;
                                var648 = var660;
                                var661 = var647;
                                var647 = var649;
                                var649 = var661;
                            }
                            var662 = var648 - var646;
                            var663 = var649 - var647;
                            var667 = Math.floor((var649 - var647 < 0 ? -var663 : var663));
                            var671 = Math.floor(var662 / 2.0);
                            var672 = var647;
                            var673 = (var647 < var649 ? 1 : -1);
                            var674 = true;
                            if (var659) {
                                var677 = var648 + 1;
                                for (var678 in var646...var677) {
                                    if (!var64(var672, var678)) {
                                        var674 = false;
                                        break;
                                    }
                                    var681 = var671 - var667;
                                    var671 = var681;
                                    if (var681 < 0) {
                                        var672 += var673;
                                        var671 += var662;
                                    }
                                }
                            } else {
                                var687 = var648 + 1;
                                for (var688 in var646...var687) {
                                    if (!var64(var688, var672)) {
                                        var674 = false;
                                        break;
                                    }
                                    var691 = var671 - var667;
                                    var671 = var691;
                                    if (var691 < 0) {
                                        var672 += var673;
                                        var671 += var662;
                                    }
                                }
                            }
                            var133 = var674;
                        } else {
                            var133 = false;
                        }
                    }
                }
            } else {
                var133 = false;
            }
            if (var133) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, false, null);
        t.filterGlobalShieldeds();
        var var8: Array<Entity> = ([] : Array<Entity>);
        for (var15 in t.currents) {
            if (!var15.out) {
                var8.push(var15.e);
            }
        }
        return var8;
    }

    public function isFiring(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.fastCheck.exists(-1900019712);
        }
        return false;
    }

    public override function shoot(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.shoot(e);
        if (!this.isFiring()) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_turret_fire.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
            var e1: Event = this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/fire_spell2_loop.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
            e1.holdWhile(this.isFiring, true, 0.2, null);
        }
        var cd2: tool.Cooldown = this.cd;
        var var48: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1900019712);
        if (get2 == null || var48 >= get2.frames || !false) {
            if (var48 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var48;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1900019712, var48);
                    cd2.fastCheck.set(-1900019712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var spr2: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var19: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var73: LibGroup;
        var var24: FrameData;
        var spr4: HSprite;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var158: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var163: LibGroup;
        var var166: FrameData;
        var var35: Bool;
        var var224: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var242: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1900019712)) {
            if (this.spr.groupName == "turretFlame") {
                spr2 = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = null;
                    if (spr2.allocated) {
                        spr2.lib.addChild(spr2);
                    }
                    if (spr2.pivot.isUndefined) {
                        pivot2 = spr2.pivot;
                        pivot2.centerFactorX = spr2.lib.defaultCenterX;
                        pivot2.centerFactorY = spr2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (spr2.groupName != "turretFlameOn") {
                    spr2.groupName = "turretFlameOn";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    lib3 = spr2.lib;
                    groupName2 = spr2.groupName;
                    if (groupName2 == null) {
                        var19 = lib3.currentGroup;
                    } else {
                        var19 = lib3.groups.get(groupName2);
                    }
                    spr2.group = var19;
                    lib2 = spr2.lib;
                    groupName3 = spr2.groupName;
                    if (groupName3 == null) {
                        var73 = lib2.currentGroup;
                    } else {
                        var73 = lib2.groups.get(groupName3);
                    }
                    if (var73 == null) {
                        var24 = null;
                    } else {
                        var24 = var73.frames[0];
                    }
                    spr2.frameData = var24;
                    if (spr2.frameData == null) {
                        throw 'Unknown frame: ${spr2.groupName}(${0})';
                    }
                    if (spr2.rawTile == null) {
                        spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                    } else {
                        spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                    }
                    if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                        spr2.onPageChange();
                    }
                    spr2.lastPage = spr2.frameData.page;
                    spr2.setFrame(0);
                } else {
                    spr2.setEmptyTexture();
                }
            }
            var spr3: HSprite = this.spr;
            var var121: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.posChanged = true;
            spr3.x = var121;
        } else {
            if (this.spr.groupName == "turretFlameOn") {
                spr4 = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr4.allocated && spr4.lib != null) {
                        spr4.lib.removeChild(spr4);
                    }
                    spr4.lib = null;
                    if (spr4.allocated) {
                        spr4.lib.addChild(spr4);
                    }
                    if (spr4.pivot.isUndefined) {
                        pivot3 = spr4.pivot;
                        pivot3.centerFactorX = spr4.lib.defaultCenterX;
                        pivot3.centerFactorY = spr4.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (spr4.groupName != "turretFlame") {
                    spr4.groupName = "turretFlame";
                }
                if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null) {
                    lib4 = spr4.lib;
                    groupName4 = spr4.groupName;
                    if (groupName4 == null) {
                        var158 = lib4.currentGroup;
                    } else {
                        var158 = lib4.groups.get(groupName4);
                    }
                    spr4.group = var158;
                    lib5 = spr4.lib;
                    groupName5 = spr4.groupName;
                    if (groupName5 == null) {
                        var163 = lib5.currentGroup;
                    } else {
                        var163 = lib5.groups.get(groupName5);
                    }
                    if (var163 == null) {
                        var166 = null;
                    } else {
                        var166 = var163.frames[0];
                    }
                    spr4.frameData = var166;
                    if (spr4.frameData == null) {
                        throw 'Unknown frame: ${spr4.groupName}(${0})';
                    }
                    if (spr4.rawTile == null) {
                        spr4.rawTile = spr4.lib.pages[spr4.frameData.page].clone();
                    } else {
                        spr4.rawTile.setTexture(spr4.lib.pages[spr4.frameData.page].innerTex);
                    }
                    if (spr4.lastPage != spr4.frameData.page && spr4.onPageChange != null) {
                        spr4.onPageChange();
                    }
                    spr4.lastPage = spr4.frameData.page;
                    spr4.setFrame(0);
                } else {
                    spr4.setEmptyTexture();
                }
            }
        }
        if (this.cd.fastCheck.exists(-1900019712)) {
            var cd2: tool.Cooldown = this.cd;
            var var218: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1885339648)) {
                var35 = true;
            } else {
                var224 = Math.ffloor(var218 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1885339648);
                if (get2 == null || var224 >= get2.frames || !false) {
                    if (var224 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var224;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1885339648, var224);
                            cd2.fastCheck.set(-1885339648, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var35 = false;
            }
            var242 = !var35;
        } else {
            var242 = false;
        }
        if (var242) {
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY2: Float = this.get_shootY();
            var var249: Float = this.leftMax - this.cx;
            fx2.fireThrow(shootX, shootY2, -1, (var249 < 0.0 ? -var249 : var249) * 24.0, this);
            var fx3: Fx = this._level.fx;
            var shootX2: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var var258: Float = this.rightMax - this.cx;
            fx3.fireThrow(shootX2, shootY, 1, (var258 < 0.0 ? -var258 : var258) * 24.0, this);
        }
    }

    public function updateBounds(): Void {
        var var8: LevelMap;
        var var36: Bool;
        var var50: LevelMap;
        var var73: Bool;
        this.rightMax = this.cx;
        while (true) {
            var var5: Float = this.cx - this.rightMax;
            if ((this.rangeCase : Float) >= (var5 < 0.0 ? -var5 : var5)) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                var var23: Int = this.rightMax + 1;
                var cy2: Int = this.cy;
                var36 = !(var23 < 0 || var23 >= var8.wid || cy2 < 0 || cy2 >= var8.hei || var8.collisions[var23 + cy2 * var8.wid] & 1 != 0);
            } else {
                var36 = false;
            }
            if (!var36) {
                break;
            }
            this.rightMax++;
        }
        this.leftMax = this.cx;
        while (true) {
            var var44: Float = this.cx - this.leftMax;
            if ((this.rangeCase : Float) >= (var44 < 0.0 ? -var44 : var44)) {
                if (this._level == null) {
                    var50 = null;
                } else {
                    var50 = this._level.map;
                }
                var var54: Int = this.leftMax - 1;
                var cy3: Int = this.cy;
                var73 = !(var54 < 0 || var54 >= var50.wid || cy3 < 0 || cy3 >= var50.hei || var50.collisions[var54 + cy3 * var50.wid] & 1 != 0);
            } else {
                var73 = false;
            }
            if (!var73) {
                break;
            }
            this.leftMax--;
        }
    }

    public override function deploy(): Void {
        super.deploy();
        this.updateBounds();
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var var10: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var71: Bool;
        var var83: Int;
        var var21: pr.Level;
        var var84: Int;
        var cy2: Int;
        var var87: Float;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var31: String = "";
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var propsDuration: Null<Float>;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var parent2: en.Hero;
        var item6: tool.InventItem;
        var var173: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dotDmg: Float;
        var var199: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var235: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1900019712)) {
            var cd2: tool.Cooldown = this.cd;
            var var52: Float = 0.3 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1463812096)) {
                var9 = true;
            } else {
                var10 = Math.ffloor(var52 * 1000.0);
                var10 /= 1000.0;
                get2 = cd2.fastCheck.get(1463812096);
                if (get2 == null || var10 >= get2.frames || !false) {
                    if (var10 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var10;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1463812096, var10);
                            cd2.fastCheck.set(1463812096, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var71 = !var9;
        } else {
            var71 = false;
        }
        if (var71) {
            if (this.affects[37].length <= 0) {
                var83 = Std.int(this.rangeCase + 1);
                for (d in 2...var83) {
                    var21 = this._level;
                    var84 = this.cx - d;
                    cy2 = this.cy;
                    var10 = Math.random();
                    var10 *= 0.30000000000000004;
                    var87 = 0.8 + var10;
                    if (this.item == null) {
                        var24 = null;
                    } else {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam263):
                                    var31 = enumParam263;
                                case Active(enumParam264):
                                    var31 = enumParam264;
                                case Talisman(enumParam265):
                                    var31 = enumParam265;
                                case BagItem(enumParam266):
                                    var31 = enumParam266;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam267):
                                    var31 = enumParam267;
                                case PreciousLoot(enumParam268):
                                    var31 = enumParam268;
                                case Meta(enumParam269):
                                    var31 = enumParam269;
                                case Perk(enumParam270):
                                    var31 = enumParam270;
                                case Skin(enumParam271):
                                    var31 = enumParam271;
                                case Head(enumParam272):
                                    var31 = enumParam272;
                                case Aspect(enumParam273):
                                    var31 = enumParam273;
                                case BossRushStatueUnlock(enumParam274):
                                    var31 = enumParam274;
                            }
                            item3._itemData = dataItem.byId.get(var31);
                        }
                        var24 = item3._itemData;
                    }
                    var10 = var87 * cast(var24.props.aoeDuration, Float);
                    if (this.item == null) {
                        var35 = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam275):
                                    var31 = enumParam275;
                                case Active(enumParam276):
                                    var31 = enumParam276;
                                case Talisman(enumParam277):
                                    var31 = enumParam277;
                                case BagItem(enumParam278):
                                    var31 = enumParam278;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam279):
                                    var31 = enumParam279;
                                case PreciousLoot(enumParam280):
                                    var31 = enumParam280;
                                case Meta(enumParam281):
                                    var31 = enumParam281;
                                case Perk(enumParam282):
                                    var31 = enumParam282;
                                case Skin(enumParam283):
                                    var31 = enumParam283;
                                case Head(enumParam284):
                                    var31 = enumParam284;
                                case Aspect(enumParam285):
                                    var31 = enumParam285;
                                case BossRushStatueUnlock(enumParam286):
                                    var31 = enumParam286;
                            }
                            item4._itemData = dataItem2.byId.get(var31);
                        }
                        var35 = item4._itemData;
                    }
                    propsDuration = var35.props.duration;
                    if (this.item == null) {
                        var36 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam287):
                                    var31 = enumParam287;
                                case Active(enumParam288):
                                    var31 = enumParam288;
                                case Talisman(enumParam289):
                                    var31 = enumParam289;
                                case BagItem(enumParam290):
                                    var31 = enumParam290;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam291):
                                    var31 = enumParam291;
                                case PreciousLoot(enumParam292):
                                    var31 = enumParam292;
                                case Meta(enumParam293):
                                    var31 = enumParam293;
                                case Perk(enumParam294):
                                    var31 = enumParam294;
                                case Skin(enumParam295):
                                    var31 = enumParam295;
                                case Head(enumParam296):
                                    var31 = enumParam296;
                                case Aspect(enumParam297):
                                    var31 = enumParam297;
                                case BossRushStatueUnlock(enumParam298):
                                    var31 = enumParam298;
                            }
                            item5._itemData = dataItem3.byId.get(var31);
                        }
                        var36 = item5._itemData;
                    }
                    var21.addAreaAffectS(var84, cy2, var10, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(var36.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), null);
                }
                for (e in this.getVictims()) {
                    e.addAllAffixesFrom(this.item);
                    parent2 = (cast this.parent : en.Hero);
                    item6 = this.item;
                    if (this.item == null) {
                        var173 = null;
                    } else {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam299):
                                    var31 = enumParam299;
                                case Active(enumParam300):
                                    var31 = enumParam300;
                                case Talisman(enumParam301):
                                    var31 = enumParam301;
                                case BagItem(enumParam302):
                                    var31 = enumParam302;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam303):
                                    var31 = enumParam303;
                                case PreciousLoot(enumParam304):
                                    var31 = enumParam304;
                                case Meta(enumParam305):
                                    var31 = enumParam305;
                                case Perk(enumParam306):
                                    var31 = enumParam306;
                                case Skin(enumParam307):
                                    var31 = enumParam307;
                                case Head(enumParam308):
                                    var31 = enumParam308;
                                case Aspect(enumParam309):
                                    var31 = enumParam309;
                                case BossRushStatueUnlock(enumParam310):
                                    var31 = enumParam310;
                            }
                            item7._itemData = dataItem4.byId.get(var31);
                        }
                        var173 = item7._itemData;
                    }
                    dotDmg = parent2.getDoTValue(item6, var173.props.dps, e, null);
                    if (this.item == null) {
                        var199 = null;
                    } else {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam311):
                                    var31 = enumParam311;
                                case Active(enumParam312):
                                    var31 = enumParam312;
                                case Talisman(enumParam313):
                                    var31 = enumParam313;
                                case BagItem(enumParam314):
                                    var31 = enumParam314;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam315):
                                    var31 = enumParam315;
                                case PreciousLoot(enumParam316):
                                    var31 = enumParam316;
                                case Meta(enumParam317):
                                    var31 = enumParam317;
                                case Perk(enumParam318):
                                    var31 = enumParam318;
                                case Skin(enumParam319):
                                    var31 = enumParam319;
                                case Head(enumParam320):
                                    var31 = enumParam320;
                                case Aspect(enumParam321):
                                    var31 = enumParam321;
                                case BossRushStatueUnlock(enumParam322):
                                    var31 = enumParam322;
                            }
                            item8._itemData = dataItem5.byId.get(var31);
                        }
                        var199 = item8._itemData;
                    }
                    e.setAffectS(88, cast(var199.props.duration, Float), dotDmg, null);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var231: Float = 0.33 * this.cd.baseFps;
        if (cd3.fastCheck.exists(-1883242496)) {
            var235 = true;
        } else {
            var var240: Float = Math.ffloor(var231 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1883242496);
            if (get3 == null || var240 >= get3.frames || !false) {
                if (var240 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var240;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1883242496, var240);
                        cd3.fastCheck.set(-1883242496, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var235 = false;
        }
        if (!var235) {
            this.updateBounds();
        }
    }

    public override function getCLID(): Int {
        return en.active.FireTurret.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rangeCase2: Int = this.rangeCase;
        if (rangeCase2 >= 0 && rangeCase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rangeCase2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rangeCase2);
            @:privateAccess out4.pos += 4;
        }
        var leftMax2: Int = this.leftMax;
        if (leftMax2 >= 0 && leftMax2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = leftMax2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), leftMax2);
            @:privateAccess out7.pos += 4;
        }
        var rightMax2: Int = this.rightMax;
        if (rightMax2 >= 0 && rightMax2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = rightMax2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), rightMax2);
            @:privateAccess out10.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("leftMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rightMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.FireTurret.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeCase = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.leftMax = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var30: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var32: Int = input4.get(inPos4);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rightMax = var32;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.FireTurret.__eclids;
    }
}
