// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import ui.Position;
import ui.Tooltip;

class OldShopCategory extends en.Interactive {
    public static var __eclids: Array<Int> = [56343, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.OldShopCategory);

    public var icon: h2d.Bitmap;
    public var oldCat: Null<Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, g: Null<Int>) {
        super(lvl, x, y);
        this.oldCat = g;
        this.xr = 0.5;
        this.frict = 0.7;
        this.hei = 38.400000000000006;
        this.baseWeight = 0.0;
        super.setAffectS(31, 99999.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shopCatStele", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.setGlowColor(16416773, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        var t: h2d.Tile;
        if (this.oldCat == null) {
            t = Assets.gameElements.getTile("shopCatReroll", 0, (null : libs.heaps.slib.TileFlipMode));
        } else {
            var oldCat2: Null<Int> = this.oldCat;
            var var24: String;
            if (oldCat2 == null) {
                var24 = "todoRed";
            } else {
                var var48: Int;
                var48 = cast(oldCat2, Int);
                var24 = switch (var48) {
                    case 0: "shopCatDeploy";
                    case 1: "shopCatGrenade";
                    case 3: "shopCatMisc";
                    case 4: "shopCatMelee";
                    case 5: "shopCatRanged";
                    case 6: "shopCatShield";
                    default: "todoRed";
                }
            }
            t = Assets.gameElements.getTile(var24, 0, (null : libs.heaps.slib.TileFlipMode));
        }
        this.icon = new h2d.Bitmap(t, null);
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(0.5 * iconTile.height);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
        super.setPermanentLightTip(this.getCategoryName(), null, null);
        this.pText.set_textAlign(h2d.Align.MultilineCenter);
        var permanentLT2: LightTip = this.permanentLT;
        permanentLT2.uWidText = 70;
        permanentLT2.onResize();
    }

    public function getCategoryName(): String {
        var var40: Null<Int>;
        var var46: Int;
        if (this.oldCat == null) {
            var var3: Room;
            if (this._level == null) {
                var3 = null;
            } else {
                var var5: LevelMap;
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                var3 = var5.getRoomAt(this.cx, this.cy);
            }
            if (var3.merchant == null) {
                return GetText.inlineL113(Lang.t, "Aléatoire", null);
            }
            var var17: Room;
            if (this._level == null) {
                var17 = null;
            } else {
                var var19: LevelMap;
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                var17 = var19.getRoomAt(this.cx, this.cy);
            }
            var var24: Int = Type.enumIndex(var17.merchant.type);
            switch (var24) {
                case 0, 2, 4:
                    return GetText.inlineL113(Lang.t, "Aléatoire", null);
                case 1:
                    return GetText.inlineL113(Lang.t, "Capacités aléatoires", null);
                case 3:
                    return GetText.inlineL113(Lang.t, "Armes aléatoires", null);
                default:
                    var40 = this.oldCat;
                    if (var40 == null) {
                        return GetText.inlineL113(Lang.t, "???", null);
                    }
                    var46 = cast(var40, Int);
                    switch (var46) {
                        case 0:
                            return GetText.inlineL113(Lang.t, "Pièges déployés", null);
                        case 1:
                            return GetText.inlineL113(Lang.t, "Grenades", null);
                        case 3:
                            return GetText.inlineL113(Lang.t, "Capacités diverses", null);
                        case 4:
                            return GetText.inlineL113(Lang.t, "Mêlée", null);
                        case 5:
                            return GetText.inlineL113(Lang.t, "Distance", null);
                        case 6:
                            return GetText.inlineL113(Lang.t, "Boucliers", null);
                        default:
                            return GetText.inlineL113(Lang.t, "???", null);
                    }
            }
        }
        var40 = this.oldCat;
        if (var40 == null) {
            return GetText.inlineL113(Lang.t, "???", null);
        }
        var46 = cast(var40, Int);
        switch (var46) {
            case 0:
                return GetText.inlineL113(Lang.t, "Pièges déployés", null);
            case 1:
                return GetText.inlineL113(Lang.t, "Grenades", null);
            case 3:
                return GetText.inlineL113(Lang.t, "Capacités diverses", null);
            case 4:
                return GetText.inlineL113(Lang.t, "Mêlée", null);
            case 5:
                return GetText.inlineL113(Lang.t, "Distance", null);
            case 6:
                return GetText.inlineL113(Lang.t, "Boucliers", null);
            default:
                return GetText.inlineL113(Lang.t, "???", null);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var60: Bool;
        var var3: Null<Int>;
        var var4: Entity;
        var var12: Bool;
        if (super.canBeActivated(by)) {
            var60 = false;
            var3 = null;
            var4 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var12 = false;
            } else {
                var var8: LevelMap;
                if (by._level == null) {
                    var8 = null;
                } else {
                    var8 = by._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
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
            var var127: LevelMap;
            if (by._level == null) {
                var127 = null;
            } else {
                var127 = by._level.map;
            }
            var var15: LevelMap;
            var var36: Bool;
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
            var var39: Bool;
            if (!var36) {
                var var213: LevelMap;
                if (by._level == null) {
                    var213 = null;
                } else {
                    var213 = by._level.map;
                }
                var var215: Int;
                var215 = cast(var3, Int);
                var var218: Int;
                var218 = var93 + var104 * var213.wid;
                if (var218 >= var213.fastSpots.length) {
                    var39 = false;
                } else {
                    var var40: SpotFlags;
                    var40 = var213.fastSpots[var218];
                    if (var40 != null) {
                        var var223: Int;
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
            var var339: Bool;
            if (var39) {
                var var229: LevelMap;
                if (by._level == null) {
                    var229 = null;
                } else {
                    var229 = by._level.map;
                }
                var var34: LevelMap;
                var var42: Bool;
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
                var var43: Bool;
                if (!var42) {
                    var var320: LevelMap;
                    if (by._level == null) {
                        var320 = null;
                    } else {
                        var320 = by._level.map;
                    }
                    var var322: Int;
                    var322 = cast(var3, Int);
                    var var325: Int;
                    var325 = var113 + var124 * var320.wid;
                    if (var325 >= var320.fastSpots.length) {
                        var43 = false;
                    } else {
                        var var330: SpotFlags;
                        var330 = var320.fastSpots[var325];
                        if (var330 != null) {
                            var var334: Int;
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
                var var349: Int;
                var349 = var125;
                var125 = var29;
                var29 = var349;
                var var350: Int;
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
                var var50: Int;
                var50 = var29 + 1;
                for (var360 in var125...var50) {
                    var var362: LevelMap;
                    if (var4._level == null) {
                        var362 = null;
                    } else {
                        var362 = var4._level.map;
                    }
                    var var395: LevelMap;
                    var var56: Bool;
                    if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                        var var381: Bool;
                        if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                            var wid2: Int;
                            wid2 = var362.wid;
                            var381 = var362.collisions[var47 + var360 * var362.wid] & 1 != 0;
                        } else {
                            var381 = true;
                        }
                        if (var381) {
                            var wid3: Int;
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
                    var var58: Bool;
                    if (!var56) {
                        var var449: LevelMap;
                        if (var4._level == null) {
                            var449 = null;
                        } else {
                            var449 = var4._level.map;
                        }
                        var var451: Int;
                        var451 = cast(var3, Int);
                        var wid4: Int;
                        wid4 = var449.wid;
                        var var454: Int;
                        var454 = var47 + var360 * var449.wid;
                        if (var454 >= var449.fastSpots.length) {
                            var58 = false;
                        } else {
                            var var459: SpotFlags;
                            var459 = var449.fastSpots[var454];
                            if (var459 != null) {
                                var var463: Int;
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
                    var var469: Int;
                    var469 = var358 - var354;
                    var358 = var469;
                    if (var469 < 0) {
                        var47 += var48;
                        var358 += var351;
                    }
                }
            } else {
                var var475: Int;
                var475 = var29 + 1;
                for (var476 in var125...var475) {
                    var var478: LevelMap;
                    if (var4._level == null) {
                        var478 = null;
                    } else {
                        var478 = var4._level.map;
                    }
                    var var514: LevelMap;
                    var var569: Bool;
                    if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                        var var500: Bool;
                        if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                            var wid5: Int;
                            wid5 = var478.wid;
                            var500 = var478.collisions[var476 + var47 * var478.wid] & 1 != 0;
                        } else {
                            var500 = true;
                        }
                        if (var500) {
                            var wid6: Int;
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
                    var var579: Bool;
                    if (!var569) {
                        var var571: LevelMap;
                        if (var4._level == null) {
                            var571 = null;
                        } else {
                            var571 = var4._level.map;
                        }
                        var var573: Int;
                        var573 = cast(var3, Int);
                        var wid7: Int;
                        wid7 = var571.wid;
                        var var576: Int;
                        var576 = var476 + var47 * var571.wid;
                        if (var576 >= var571.fastSpots.length) {
                            var579 = false;
                        } else {
                            var var582: SpotFlags;
                            var582 = var571.fastSpots[var576];
                            if (var582 != null) {
                                var var586: Int;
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
                    var var592: Int;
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
        var var59: ((Int, Int) -> Bool);
        if (var60) {
            var59 = by.isPositionEmptyWithoutOneWay;
        } else {
            var59 = by.isPositionEmpty;
        }
        var var604: Int;
        var var606: Int;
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
                var var631: Int;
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
                var var641: Int;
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

    public override function onFocus(): Void {
        var var12: String = "";
        var var27: Room;
        var var29: LevelMap;
        var var34: Int;
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 20;
        e.pos = Position.Top;
        if (this.oldCat == null) {
            var var8: Room;
            if (this._level == null) {
                var8 = null;
            } else {
                var var10: LevelMap;
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                var8 = var10.getRoomAt(this.cx, this.cy);
            }
            if (var8.merchant == null) {
                var12 = GetText.inlineL113(Lang.t, "Obtenir des équipements aléatoires (Choix définitif).", null);
            } else {
                if (this._level == null) {
                    var27 = null;
                } else {
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    var27 = var29.getRoomAt(this.cx, this.cy);
                }
                var34 = Type.enumIndex(var27.merchant.type);
                switch (var34) {
                    case 0, 2, 4:
                        var12 = GetText.inlineL113(Lang.t, "Obtenir des équipements aléatoires (Choix définitif).", null);
                    case 1:
                        var12 = GetText.inlineL113(Lang.t, "Obtenir des Capacités aléatoires (Choix définitif).", null);
                    case 3:
                        var12 = GetText.inlineL113(Lang.t, "Obtenir des Armes aléatoires (Choix définitif)", null);
                }
            }
            e.text(var12, null, null);
        } else {
            e.text(GetText.inlineL113(Lang.t, "Obtenir des objets de la catégorie ::c:: (Choix définitif).", { _c: this.getCategoryName() }), null, null);
        }
        e.activate(GetText.inlineL113(Lang.t, "Sélectionner", null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon2: h2d.Bitmap = this.icon;
        var var12: Float = this.cx + this.xr;
        var var29: Float = (this.cy + this.yr) * 24.0 - 55.0 + 2.0 * Math.cos(pr.Game.ME.ftime * 0.06 + this.__uid);
        icon2.posChanged = true;
        icon2.x = var12 * 24.0;
        icon2.posChanged = true;
        icon2.y = var29;
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: h2d.Bitmap = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(!this.isOutOfGame);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/mechanism2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        var left: Int = this.cx;
        var e: en.inter.OldShopCategory = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56343) : Array<en.inter.OldShopCategory>)) {
            e = e_it;
            var var55: Int;
            if (e._level == null) {
                var55 = -1;
            } else {
                var var25: LevelMap;
                if (e._level == null) {
                    var25 = null;
                } else {
                    var25 = e._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var64: Int;
                if (eCx >= 0 && eCx < var25.wid && eCy >= 0 && eCy < var25.hei) {
                    var64 = var25.cellToRoom[eCx + eCy * var25.wid];
                } else {
                    var64 = -1;
                }
                var55 = var64;
            }
            var var69: Int;
            if (this._level == null) {
                var69 = -1;
            } else {
                var var71: LevelMap;
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var var83: Int;
                if (cx2 >= 0 && cx2 < var71.wid && cy2 >= 0 && cy2 < var71.hei) {
                    var83 = var71.cellToRoom[cx2 + cy2 * var71.wid];
                } else {
                    var83 = -1;
                }
                var69 = var83;
            }
            if (var55 == var69) {
                var eCx2: Int;
                eCx2 = e.cx;
                var var88: Int;
                if (eCx2 < left) {
                    var88 = eCx2;
                } else {
                    var88 = left;
                }
                left = var88;
            }
        }
        var x: Int = left;
        var n: Int = Std.int(cast 3);
        var i: Int = 0;
        while (n > 0) {
            var var34: Room;
            if (this._level == null) {
                var34 = null;
            } else {
                var var94: LevelMap;
                if (this._level == null) {
                    var94 = null;
                } else {
                    var94 = this._level.map;
                }
                var34 = var94.getRoomAt(this.cx, this.cy);
            }
            if (i >= var34.merchant.items.length) {
                break;
            }
            var var101: Room;
            if (this._level == null) {
                var101 = null;
            } else {
                var var103: LevelMap;
                if (this._level == null) {
                    var103 = null;
                } else {
                    var103 = this._level.map;
                }
                var101 = var103.getRoomAt(this.cx, this.cy);
            }
            var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
            mi = var101.merchant.items[i];
            if (this.oldCat != null && mi.oldCat != this.oldCat) {
                i++;
            } else {
                var e1: en.inter.ShopBooth = new en.inter.ShopBooth(this._level, x, this.cy, mi.i, mi.p);
                e1.init();
                var fx2: Fx = this._level.fx;
                var e1Cx: Int = e1.cx;
                var e1Cx2: Float = e1.cx;
                var e1Xr: Float = e1.xr;
                var var119: Float = e1Cx2 + e1.xr;
                var e1Cy: Int = e1.cy;
                var e1Cy2: Float = e1.cy;
                var e1Yr: Float = e1.yr;
                var var124: Float = e1Cy2 + e1.yr;
                var e1Hei: Float = e1.hei;
                fx2.shopReroll(var119 * 24.0, var124 * 24.0 - e1.hei * 0.5, 16754176);
                n--;
                x += Std.int(cast 3);
                var var136: Room;
                if (this._level == null) {
                    var136 = null;
                } else {
                    var var138: LevelMap;
                    if (this._level == null) {
                        var138 = null;
                    } else {
                        var138 = this._level.map;
                    }
                    var136 = var138.getRoomAt(this.cx, this.cy);
                }
                var136.merchant.items.splice(i, 1);
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32699) : Array<en.inter.ShopReroll>)) {
            var var158: Int;
            if (e2._level == null) {
                var158 = -1;
            } else {
                var var160: LevelMap;
                if (e2._level == null) {
                    var160 = null;
                } else {
                    var160 = e2._level.map;
                }
                var e2Cx: Int;
                e2Cx = e2.cx;
                var e2Cy: Int;
                e2Cy = e2.cy;
                var var171: Int;
                if (e2Cx >= 0 && e2Cx < var160.wid && e2Cy >= 0 && e2Cy < var160.hei) {
                    var171 = var160.cellToRoom[e2Cx + e2Cy * var160.wid];
                } else {
                    var171 = -1;
                }
                var158 = var171;
            }
            var var177: Int;
            if (this._level == null) {
                var177 = -1;
            } else {
                var var179: LevelMap;
                if (this._level == null) {
                    var179 = null;
                } else {
                    var179 = this._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var var191: Int;
                if (cx3 >= 0 && cx3 < var179.wid && cy3 >= 0 && cy3 < var179.hei) {
                    var191 = var179.cellToRoom[cx3 + cy3 * var179.wid];
                } else {
                    var191 = -1;
                }
                var177 = var191;
            }
            if (var158 == var177) {
                e2.visible = true;
                e2.oldCat = this.oldCat;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56343) : Array<en.inter.OldShopCategory>)) {
            var var208: Int;
            if (e._level == null) {
                var208 = -1;
            } else {
                var var210: LevelMap;
                if (e._level == null) {
                    var210 = null;
                } else {
                    var210 = e._level.map;
                }
                var eCx3: Int;
                eCx3 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var var223: Int;
                if (eCx3 >= 0 && eCx3 < var210.wid && eCy2 >= 0 && eCy2 < var210.hei) {
                    var223 = var210.cellToRoom[eCx3 + eCy2 * var210.wid];
                } else {
                    var223 = -1;
                }
                var208 = var223;
            }
            var var229: Int;
            if (this._level == null) {
                var229 = -1;
            } else {
                var var231: LevelMap;
                if (this._level == null) {
                    var231 = null;
                } else {
                    var231 = this._level.map;
                }
                var cx4: Int;
                cx4 = this.cx;
                var cy4: Int;
                cy4 = this.cy;
                var var244: Int;
                if (cx4 >= 0 && cx4 < var231.wid && cy4 >= 0 && cy4 < var231.hei) {
                    var244 = var231.cellToRoom[cx4 + cy4 * var231.wid];
                } else {
                    var244 = -1;
                }
                var229 = var244;
            }
            if (var208 == var229) {
                e.destroy();
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.OldShopCategory.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.OldShopCategory.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        if (this.oldCat == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 1;
            var oldCat2: Int = cast(this.oldCat, Int);
            if (oldCat2 >= 0 && oldCat2 < 128) {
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
                b4[pos4] = oldCat2;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), oldCat2);
                @:privateAccess out6.pos += 4;
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("oldCat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.OldShopCategory.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var get2: Int = __ctx.input.get(__ctx.inPos++);
        if (get2 == 0) {
            this.oldCat = null;
        } else {
            var v0: Int = __ctx.input.get(__ctx.inPos++);
            if (v0 == 128) {
                v0 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.oldCat = v0;
        }
    }
}
