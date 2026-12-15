// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import ui.Position;
import ui.Text;
import ui.Tooltip;
class ShopReroll extends en.Interactive {
    public static var __eclids: Array<Int> = [32699, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ShopReroll);

    public var cat: String;
    public var oldCat: Null<Int>;
    public var boothX: Int;
    public var icon: h2d.Bitmap;
    public var remainUses: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, bx: Int) {
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.boothX = bx;
        this.xr = 0.5;
        super.disableAllPhysics();
        this.hei = 38.400000000000006;
        this.needsLongPress = true;
        super.setAffectS(31, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(622854144);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(622854144, var28);
                    cd2.fastCheck.set(622854144, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.remainUses = Std.int(cast 4);
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shopCatStele", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.setGlowColor(16416773, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        this.icon = new h2d.Bitmap(Assets.gameElements.getTile("shopCatReroll", 0, (null : libs.heaps.slib.TileFlipMode)), null);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(0.5 * iconTile.height);
        super.setPermanentLightTip(Lang.t.untranslated(Std.int(cast 0) + "{iconCoin@img}"), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var12: Bool;
        var var8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var90: Bool;
        var var97: Int;
        var var108: Int;
        var var117: Int;
        var var128: Int;
        var var129: Int;
        var var28: Int;
        var var29: Int;
        var var30: Int;
        var var131: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var217: LevelMap;
        var var219: Int;
        var var222: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var227: Int;
        var var233: LevelMap;
        var var34: LevelMap;
        var var43: Bool;
        var var324: LevelMap;
        var var326: Int;
        var var329: Int;
        var var44: Bool;
        var var334: SpotFlags;
        var var338: Int;
        var var343: Bool;
        var var346: Int;
        var var347: Int;
        var var349: Int;
        var var351: Int;
        var var352: Bool;
        var var353: Int;
        var var354: Int;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var362: Int;
        var var48: Int;
        var var49: Int;
        var var363: Bool;
        var var51: Int;
        var var366: LevelMap;
        var wid2: Int;
        var var385: Bool;
        var wid3: Int;
        var var399: LevelMap;
        var var57: Bool;
        var var453: LevelMap;
        var var455: Int;
        var wid4: Int;
        var var458: Int;
        var var59: Bool;
        var var463: SpotFlags;
        var var467: Int;
        var var473: Int;
        var var479: Int;
        var var482: LevelMap;
        var wid5: Int;
        var var504: Bool;
        var wid6: Int;
        var var518: LevelMap;
        var var573: Bool;
        var var575: LevelMap;
        var var577: Int;
        var wid7: Int;
        var var580: Int;
        var var583: Bool;
        var var586: SpotFlags;
        var var590: Int;
        var var596: Int;
        var var600: Int;
        var var601: Int;
        var var602: Int;
        var var603: Int;
        var var60: ((Int, Int) -> Bool);
        var var607: Int;
        var var608: Int;
        var var610: Int;
        var var612: Int;
        var var613: Bool;
        var var614: Int;
        var var615: Int;
        var var616: Int;
        var var617: Int;
        var var621: Int;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Bool;
        var var631: Int;
        var var635: Int;
        var var641: Int;
        var var645: Int;
        if (super.canBeActivated(by) && this.visible) {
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
                var90 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
            } else {
                var97 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var108 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var117 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var128 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (null != null) {
                    var129 = var97;
                    var28 = var108;
                    var29 = var117;
                    var30 = var128;
                    if (by._level == null) {
                        var131 = null;
                    } else {
                        var131 = by._level.map;
                    }
                    if (var97 >= 0 && var97 < var131.wid && var108 >= 0 && var108 < var131.hei) {
                        if (var97 < 0 || var97 >= var131.wid || var108 < 0 || var108 >= var131.hei || var131.collisions[var97 + var108 * var131.wid] & 1 != 0 && var131.collisions[var97 + var108 * var131.wid] & 4 == 0) {
                            if (false) {
                                if (by._level == null) {
                                    var15 = null;
                                } else {
                                    var15 = by._level.map;
                                }
                                if (var97 >= 0 && var97 < var15.wid && var108 >= 0 && var108 < var15.hei) {
                                    if (var15.collisions[var97 + var108 * var15.wid] & 8 != 0) {
                                        if (var97 < 0 || var97 >= var15.wid || var108 + 1 < 0 || var108 + 1 >= var15.hei || var15.collisions[var97 + (var108 + 1) * var15.wid] & 1 != 0) {
                                            var36 = var97 >= 0 && var97 < var15.wid && var108 - 1 >= 0 && var108 - 1 < var15.hei && var15.collisions[var97 + (var108 - 1) * var15.wid] & 512 != 0;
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
                            if (var97 >= 0 && var97 < var15.wid && var108 >= 0 && var108 < var15.hei) {
                                if (var15.collisions[var97 + var108 * var15.wid] & 8 != 0) {
                                    if (var97 < 0 || var97 >= var15.wid || var108 + 1 < 0 || var108 + 1 >= var15.hei || var15.collisions[var97 + (var108 + 1) * var15.wid] & 1 != 0) {
                                        var36 = var97 >= 0 && var97 < var15.wid && var108 - 1 >= 0 && var108 - 1 < var15.hei && var15.collisions[var97 + (var108 - 1) * var15.wid] & 512 != 0;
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
                            var217 = null;
                        } else {
                            var217 = by._level.map;
                        }
                        var219 = cast(null, Int);
                        var222 = var97 + var108 * var217.wid;
                        if (var222 >= var217.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var217.fastSpots[var222];
                            if (var40 != null) {
                                if (var219 > 31) {
                                    var227 = var40.high;
                                } else {
                                    var227 = var40.low;
                                }
                                var39 = var227 & 1 << var219 != 0;
                            } else {
                                var39 = false;
                            }
                        }
                    } else {
                        var39 = true;
                    }
                    if (var39) {
                        if (by._level == null) {
                            var233 = null;
                        } else {
                            var233 = by._level.map;
                        }
                        if (var117 >= 0 && var117 < var233.wid && var128 >= 0 && var128 < var233.hei) {
                            if (var117 < 0 || var117 >= var233.wid || var128 < 0 || var128 >= var233.hei || var233.collisions[var117 + var128 * var233.wid] & 1 != 0 && var233.collisions[var117 + var128 * var233.wid] & 4 == 0) {
                                if (false) {
                                    if (by._level == null) {
                                        var34 = null;
                                    } else {
                                        var34 = by._level.map;
                                    }
                                    if (var117 >= 0 && var117 < var34.wid && var128 >= 0 && var128 < var34.hei) {
                                        if (var34.collisions[var117 + var128 * var34.wid] & 8 != 0) {
                                            if (var117 < 0 || var117 >= var34.wid || var128 + 1 < 0 || var128 + 1 >= var34.hei || var34.collisions[var117 + (var128 + 1) * var34.wid] & 1 != 0) {
                                                var43 = var117 >= 0 && var117 < var34.wid && var128 - 1 >= 0 && var128 - 1 < var34.hei && var34.collisions[var117 + (var128 - 1) * var34.wid] & 512 != 0;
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
                                if (var117 >= 0 && var117 < var34.wid && var128 >= 0 && var128 < var34.hei) {
                                    if (var34.collisions[var117 + var128 * var34.wid] & 8 != 0) {
                                        if (var117 < 0 || var117 >= var34.wid || var128 + 1 < 0 || var128 + 1 >= var34.hei || var34.collisions[var117 + (var128 + 1) * var34.wid] & 1 != 0) {
                                            var43 = var117 >= 0 && var117 < var34.wid && var128 - 1 >= 0 && var128 - 1 < var34.hei && var34.collisions[var117 + (var128 - 1) * var34.wid] & 512 != 0;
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
                                var324 = null;
                            } else {
                                var324 = by._level.map;
                            }
                            var326 = cast(null, Int);
                            var329 = var117 + var128 * var324.wid;
                            if (var329 >= var324.fastSpots.length) {
                                var44 = false;
                            } else {
                                var334 = var324.fastSpots[var329];
                                if (var334 != null) {
                                    if (var326 > 31) {
                                        var338 = var334.high;
                                    } else {
                                        var338 = var334.low;
                                    }
                                    var44 = var338 & 1 << var326 != 0;
                                } else {
                                    var44 = false;
                                }
                            }
                        } else {
                            var44 = true;
                        }
                        var343 = !var44;
                    } else {
                        var343 = true;
                    }
                    if (var343) {
                        var90 = false;
                    } else {
                        var346 = var128 - var108;
                        var347 = var117 - var97;
                        var349 = (var346 < 0 ? -var346 : var346);
                        var351 = (var347 < 0 ? -var347 : var347);
                        var352 = var349 > var351;
                        if (var349 > var351) {
                            var129 = var108;
                            var28 = var97;
                            var29 = var128;
                            var30 = var117;
                        }
                        if (var29 < var129) {
                            var353 = var129;
                            var129 = var29;
                            var29 = var353;
                            var354 = var28;
                            var28 = var30;
                            var30 = var354;
                        }
                        var355 = var29 - var129;
                        var356 = var30 - var28;
                        var358 = Math.floor((var30 - var28 < 0 ? -var356 : var356));
                        var362 = Math.floor(var355 / 2.0);
                        var48 = var28;
                        var49 = (var28 < var30 ? 1 : -1);
                        var363 = true;
                        if (var352) {
                            var51 = var29 + 1;
                            for (var364 in var129...var51) {
                                if (by._level == null) {
                                    var366 = null;
                                } else {
                                    var366 = by._level.map;
                                }
                                if (var48 >= 0 && var48 < var366.wid && var364 >= 0 && var364 < var366.hei) {
                                    if (var48 >= 0 && var48 < var366.wid && var364 >= 0 && var364 < var366.hei) {
                                        wid2 = var366.wid;
                                        var385 = var366.collisions[var48 + var364 * var366.wid] & 1 != 0;
                                    } else {
                                        var385 = true;
                                    }
                                    if (var385) {
                                        wid3 = var366.wid;
                                        if (var366.collisions[var48 + var364 * var366.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var399 = null;
                                                } else {
                                                    var399 = by._level.map;
                                                }
                                                if (var48 >= 0 && var48 < var399.wid && var364 >= 0 && var364 < var399.hei) {
                                                    if (var399.collisions[var48 + var364 * var399.wid] & 8 != 0) {
                                                        if (var48 < 0 || var48 >= var399.wid || var364 + 1 < 0 || var364 + 1 >= var399.hei || var399.collisions[var48 + (var364 + 1) * var399.wid] & 1 != 0) {
                                                            var57 = var48 >= 0 && var48 < var399.wid && var364 - 1 >= 0 && var364 - 1 < var399.hei && var399.collisions[var48 + (var364 - 1) * var399.wid] & 512 != 0;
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
                                            var399 = null;
                                        } else {
                                            var399 = by._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var399.wid && var364 >= 0 && var364 < var399.hei) {
                                            if (var399.collisions[var48 + var364 * var399.wid] & 8 != 0) {
                                                if (var48 < 0 || var48 >= var399.wid || var364 + 1 < 0 || var364 + 1 >= var399.hei || var399.collisions[var48 + (var364 + 1) * var399.wid] & 1 != 0) {
                                                    var57 = var48 >= 0 && var48 < var399.wid && var364 - 1 >= 0 && var364 - 1 < var399.hei && var399.collisions[var48 + (var364 - 1) * var399.wid] & 512 != 0;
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
                                        var453 = null;
                                    } else {
                                        var453 = by._level.map;
                                    }
                                    var455 = cast(null, Int);
                                    wid4 = var453.wid;
                                    var458 = var48 + var364 * var453.wid;
                                    if (var458 >= var453.fastSpots.length) {
                                        var59 = false;
                                    } else {
                                        var463 = var453.fastSpots[var458];
                                        if (var463 != null) {
                                            if (var455 > 31) {
                                                var467 = var463.high;
                                            } else {
                                                var467 = var463.low;
                                            }
                                            var59 = var467 & 1 << var455 != 0;
                                        } else {
                                            var59 = false;
                                        }
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var363 = false;
                                    break;
                                }
                                var473 = var362 - var358;
                                var362 = var473;
                                if (var473 < 0) {
                                    var48 += var49;
                                    var362 += var355;
                                }
                            }
                        } else {
                            var479 = var29 + 1;
                            for (var480 in var129...var479) {
                                if (by._level == null) {
                                    var482 = null;
                                } else {
                                    var482 = by._level.map;
                                }
                                if (var480 >= 0 && var480 < var482.wid && var48 >= 0 && var48 < var482.hei) {
                                    if (var480 >= 0 && var480 < var482.wid && var48 >= 0 && var48 < var482.hei) {
                                        wid5 = var482.wid;
                                        var504 = var482.collisions[var480 + var48 * var482.wid] & 1 != 0;
                                    } else {
                                        var504 = true;
                                    }
                                    if (var504) {
                                        wid6 = var482.wid;
                                        if (var482.collisions[var480 + var48 * var482.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var518 = null;
                                                } else {
                                                    var518 = by._level.map;
                                                }
                                                if (var480 >= 0 && var480 < var518.wid && var48 >= 0 && var48 < var518.hei) {
                                                    if (var518.collisions[var480 + var48 * var518.wid] & 8 != 0) {
                                                        if (var480 < 0 || var480 >= var518.wid || var48 + 1 < 0 || var48 + 1 >= var518.hei || var518.collisions[var480 + (var48 + 1) * var518.wid] & 1 != 0) {
                                                            var573 = var480 >= 0 && var480 < var518.wid && var48 - 1 >= 0 && var48 - 1 < var518.hei && var518.collisions[var480 + (var48 - 1) * var518.wid] & 512 != 0;
                                                        } else {
                                                            var573 = true;
                                                        }
                                                    } else {
                                                        var573 = false;
                                                    }
                                                } else {
                                                    var573 = false;
                                                }
                                            } else {
                                                var573 = false;
                                            }
                                        } else {
                                            var573 = true;
                                        }
                                    } else {
                                        var573 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (by._level == null) {
                                            var518 = null;
                                        } else {
                                            var518 = by._level.map;
                                        }
                                        if (var480 >= 0 && var480 < var518.wid && var48 >= 0 && var48 < var518.hei) {
                                            if (var518.collisions[var480 + var48 * var518.wid] & 8 != 0) {
                                                if (var480 < 0 || var480 >= var518.wid || var48 + 1 < 0 || var48 + 1 >= var518.hei || var518.collisions[var480 + (var48 + 1) * var518.wid] & 1 != 0) {
                                                    var573 = var480 >= 0 && var480 < var518.wid && var48 - 1 >= 0 && var48 - 1 < var518.hei && var518.collisions[var480 + (var48 - 1) * var518.wid] & 512 != 0;
                                                } else {
                                                    var573 = true;
                                                }
                                            } else {
                                                var573 = false;
                                            }
                                        } else {
                                            var573 = false;
                                        }
                                    } else {
                                        var573 = false;
                                    }
                                }
                                if (!var573) {
                                    if (by._level == null) {
                                        var575 = null;
                                    } else {
                                        var575 = by._level.map;
                                    }
                                    var577 = cast(null, Int);
                                    wid7 = var575.wid;
                                    var580 = var480 + var48 * var575.wid;
                                    if (var580 >= var575.fastSpots.length) {
                                        var583 = false;
                                    } else {
                                        var586 = var575.fastSpots[var580];
                                        if (var586 != null) {
                                            if (var577 > 31) {
                                                var590 = var586.high;
                                            } else {
                                                var590 = var586.low;
                                            }
                                            var583 = var590 & 1 << var577 != 0;
                                        } else {
                                            var583 = false;
                                        }
                                    }
                                } else {
                                    var583 = true;
                                }
                                if (!var583) {
                                    var363 = false;
                                    break;
                                }
                                var596 = var362 - var358;
                                var362 = var596;
                                if (var596 < 0) {
                                    var48 += var49;
                                    var362 += var355;
                                }
                            }
                        }
                        var90 = var363;
                    }
                } else {
                    var600 = var97;
                    var601 = var108;
                    var602 = var117;
                    var603 = var128;
                    if (false) {
                        var60 = by.isPositionEmptyWithoutOneWay;
                    } else {
                        var60 = by.isPositionEmpty;
                    }
                    if (var60(var97, var108) && var60(var117, var128)) {
                        var607 = var128 - var108;
                        var608 = var117 - var97;
                        var610 = (var607 < 0 ? -var607 : var607);
                        var612 = (var608 < 0 ? -var608 : var608);
                        var613 = var610 > var612;
                        if (var610 > var612) {
                            var600 = var108;
                            var601 = var97;
                            var602 = var128;
                            var603 = var117;
                        }
                        if (var602 < var600) {
                            var614 = var600;
                            var600 = var602;
                            var602 = var614;
                            var615 = var601;
                            var601 = var603;
                            var603 = var615;
                        }
                        var616 = var602 - var600;
                        var617 = var603 - var601;
                        var621 = Math.floor((var603 - var601 < 0 ? -var617 : var617));
                        var625 = Math.floor(var616 / 2.0);
                        var626 = var601;
                        var627 = (var601 < var603 ? 1 : -1);
                        var628 = true;
                        if (var613) {
                            var631 = var602 + 1;
                            for (var632 in var600...var631) {
                                if (!var60(var626, var632)) {
                                    var628 = false;
                                    break;
                                }
                                var635 = var625 - var621;
                                var625 = var635;
                                if (var635 < 0) {
                                    var626 += var627;
                                    var625 += var616;
                                }
                            }
                        } else {
                            var641 = var602 + 1;
                            for (var642 in var600...var641) {
                                if (!var60(var642, var626)) {
                                    var628 = false;
                                    break;
                                }
                                var645 = var625 - var621;
                                var625 = var645;
                                if (var645 < 0) {
                                    var626 += var627;
                                    var625 += var616;
                                }
                            }
                        }
                        var90 = var628;
                    } else {
                        var90 = false;
                    }
                }
            }
        } else {
            var90 = false;
        }
        if (var90) {
            return !this.cd.fastCheck.exists(622854144);
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 30;
        e.pos = Position.Top;
        e.activate(GetText.inlineL113(Lang.t, "Renouveler la boutique", null), null, true);
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var84: Int;
        super.postUpdate();
        var icon2: h2d.Bitmap = this.icon;
        icon2.posChanged = true;
        icon2.x = (this.cx + this.xr) * 24.0;
        icon2.posChanged = true;
        icon2.y = (this.cy + this.yr) * 24.0 - 55.0;
        this.icon.set_visible(this.visible);
        if (this.visible && Std.int(cast 0) > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if ((!this.visible || Std.int(cast 0) <= 0) && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var58: Float = 0.5 * this.cd.baseFps;
        if (cd2.fastCheck.exists(624951296)) {
            var12 = true;
        } else {
            var var63: Float = Math.ffloor(var58 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(624951296);
            if (get2 == null || var63 >= get2.frames || !false) {
                if (var63 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var63;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(624951296, var63);
                        cd2.fastCheck.set(624951296, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            var pText2: Text = this.pText;
            if (this._level.game.data.money >= Std.int(cast 0)) {
                var84 = cast(Text.COLORS.get("GO"), Int);
            } else {
                var84 = cast(Text.COLORS.get("LO"), Int);
            }
            pText2.set_textColor(var84);
        }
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
        this.icon.set_visible(this.visible && !this.isOutOfGame);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var e: en.inter.ShopBooth;
        var var106: Int;
        var var36: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var115: Int;
        var var120: Int;
        var var122: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var134: Int;
        var var45: Room;
        var var149: LevelMap;
        var var156: Room;
        var var158: LevelMap;
        var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        var var208: Room;
        var var210: LevelMap;
        var var222: Room;
        var var224: LevelMap;
        super.onActivate(by, lp);
        if (!lp) {
            super.popError(GetText.inlineL113(Lang.t, "Maintenez pour renouveler la boutique", null), null);
            return;
        }
        if (this._level.game.data.money < Std.int(cast 0)) {
            super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
            return;
        }
        if (Std.int(cast 0) > 0) {
            by.substractMoney(Std.int(cast 0));
            var var86: Int = Std.int(cast 0);
            by.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: var86 }), 16744448);
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        var e: en.inter.ShopBooth = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 65409) : Array<en.inter.ShopBooth>)) {
            e = e_it;
            if (e._level == null) {
                var106 = -1;
            } else {
                if (e._level == null) {
                    var36 = null;
                } else {
                    var36 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var36.wid && eCy >= 0 && eCy < var36.hei) {
                    var115 = var36.cellToRoom[eCx + eCy * var36.wid];
                } else {
                    var115 = -1;
                }
                var106 = var115;
            }
            if (this._level == null) {
                var120 = -1;
            } else {
                if (this._level == null) {
                    var122 = null;
                } else {
                    var122 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var122.wid && cy2 >= 0 && cy2 < var122.hei) {
                    var134 = var122.cellToRoom[cx2 + cy2 * var122.wid];
                } else {
                    var134 = -1;
                }
                var120 = var134;
            }
            if (var106 == var120) {
                e.destroy();
            }
        }
        var x: Int = this.boothX;
        var n: Int = Std.int(cast 3);
        var i: Int = 0;
        var rerollAffixCount: Int = Std.int(cast 4) + 1 - this.remainUses;
        while (n > 0) {
            if (this._level == null) {
                var45 = null;
            } else {
                if (this._level == null) {
                    var149 = null;
                } else {
                    var149 = this._level.map;
                }
                var45 = var149.getRoomAt(this.cx, this.cy);
            }
            if (i >= var45.merchant.items.length) {
                break;
            }
            if (this._level == null) {
                var156 = null;
            } else {
                if (this._level == null) {
                    var158 = null;
                } else {
                    var158 = this._level.map;
                }
                var156 = var158.getRoomAt(this.cx, this.cy);
            }
            mi = var156.merchant.items[i];
            if (this.isValidItem(mi)) {
                var j: Int = 0;
                while (j < rerollAffixCount) {
                    j++;
                    mi.i.addAffix("ShopRerolled", mi.i.isGroup(8));
                }
                var newPrice: Int = mi.i.getDefaultPriceWithAffixes();
                var priceDiff: Int = newPrice - mi.p;
                mi.p = newPrice;
                e = new en.inter.ShopBooth(this._level, x, this.cy, mi.i, mi.p);
                e.init();
                var var181: String = GetText.inlineL113(Lang.t, "+::n:: {iconCoin@img}", { _n: priceDiff });
                e.popText(var181, 16711680);
                var fx2: Fx = this._level.fx;
                var eCx2: Int = e.cx;
                var eCx3: Float = e.cx;
                var eXr: Float = e.xr;
                var var189: Float = eCx3 + e.xr;
                var eCy2: Int = e.cy;
                var eCy3: Float = e.cy;
                var eYr: Float = e.yr;
                var var195: Float = eCy3 + e.yr;
                var eHei: Float = e.hei;
                fx2.shopReroll(var189 * 24.0, var195 * 24.0 - e.hei * 0.5, 16754176);
                x += Std.int(cast 3);
                n--;
                if (this._level == null) {
                    var208 = null;
                } else {
                    if (this._level == null) {
                        var210 = null;
                    } else {
                        var210 = this._level.map;
                    }
                    var208 = var210.getRoomAt(this.cx, this.cy);
                }
                var208.merchant.items.splice(i, 1);
            } else {
                i++;
            }
        }
        this.remainUses--;
        var hasNext: Bool = false;
        if (this._level == null) {
            var222 = null;
        } else {
            if (this._level == null) {
                var224 = null;
            } else {
                var224 = this._level.map;
            }
            var222 = var224.getRoomAt(this.cx, this.cy);
        }
        for (mi in var222.merchant.items) {
            if (this.isValidItem(mi)) {
                hasNext = true;
                break;
            }
        }
        if (!hasNext || this.remainUses <= 0) {
            this.destroyWithFx();
        }
    }

    public function isValidItem(mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }): Bool {
        if (this.cat == null && this.oldCat == null || this.cat != null && mi.cat == this.cat) {
            return true;
        }
        return this.oldCat != null && mi.oldCat == this.oldCat;
    }

    public function destroyWithFx(): Void {
        this._level.fx.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8625594, 12428917, null);
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShopReroll.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ShopReroll.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out10: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var cat2: String = this.cat;
        if (cat2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(cat2, null);
            var var19: Int = ofString2.length + 1;
            if (var19 >= 0 && var19 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var19;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var19);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        if (this.oldCat == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 1;
            var oldCat2: Int = cast(this.oldCat, Int);
            if (oldCat2 >= 0 && oldCat2 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = oldCat2;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b8 = (@:privateAccess out9.b);
                pos8 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos8 + 1;
                b8[pos8] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), oldCat2);
                @:privateAccess out10.pos += 4;
            }
        }
        var boothX2: Int = this.boothX;
        if (boothX2 >= 0 && boothX2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = boothX2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out12.b);
            var pos10: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos10 + 1;
            b10[pos10] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), boothX2);
            @:privateAccess out13.pos += 4;
        }
        var remainUses2: Int = this.remainUses;
        if (remainUses2 >= 0 && remainUses2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = remainUses2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out15.b);
            var pos12: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos12 + 1;
            b12[pos12] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), remainUses2);
            @:privateAccess out16.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("oldCat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("boothX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("remainUses");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ShopReroll.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var12 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var12 - 1, null);
            __ctx.inPos += var12 - 1;
        }
        this.cat = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var27: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var get2: Int = input3.get(inPos3);
        if (get2 == 0) {
            this.oldCat = null;
        } else {
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            var var33: Int = inPos4;
            __ctx.inPos = inPos4 + 1;
            var v01: Int = input4.get(inPos4);
            if (v01 == 128) {
                v01 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.oldCat = v01;
        }
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var45: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var47: Int = input5.get(inPos5);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.boothX = var47;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var57: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var59: Int = input6.get(inPos6);
        if (var59 == 128) {
            var59 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.remainUses = var59;
    }
}
