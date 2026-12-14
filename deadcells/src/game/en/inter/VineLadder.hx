// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.NormalMap;
class VineLadder extends en.Interactive {
    public static var __eclids: Array<Int> = [35400, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.VineLadder);

    public var used: Bool;
    public var parts: Array<HSprite>;
    public var ladderHei: Int;
    public var distort: Float;
    public var color: Int;
    public var goingUp: Bool;
    public var triggerSpot: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, goUp: Bool) {
        this.color = 10800485;
        this.distort = 0.0;
        this.ladderHei = 0;
        this.used = false;
        super(lvl, x, y);
        this.xr = 0.5;
        this.goingUp = goUp;
        this.radius = 16.799999999999997;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.setAffectS(31, 99999.0, 0.0, null);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "wormEgg", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.sprScaleX = this.sprScaleY = 0.75;
        this.parts = ([] : Array<HSprite>);
        if (this.used) {
            this.renderLadder();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.parts != null) {
            for (s in this.parts) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function _isOutOfGame(): Bool {
        var viewport2: Viewport;
        var var4: Int;
        var var21: Float;
        var var11: Bool;
        if (this._level.viewport != null && this.triggerSpot != null) {
            viewport2 = this._level.viewport;
            var4 = 100;
            var var20: Float = (this.triggerSpot.cx + 0.5) * 24.0 - viewport2.x;
            var21 = (var20 < 0.0 ? -var20 : var20);
        } else {
            return super._isOutOfGame();
        }
        if ((viewport2.wid >> 1) + var4 >= var21) {
            var var34: Float = (this.triggerSpot.cy + 0.5) * 24.0 - viewport2.y;
            var11 = (var34 < 0.0 ? -var34 : var34) <= ((viewport2.hei >> 1) + var4 : Float);
        } else {
            var11 = false;
        }
        if (!var11) {
            return super._isOutOfGame();
        }
        return false;
    }

    public override function minimapTracking(): Void {
        var var7: User;
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        if (var7.itemMeta.hasPermanentItem("LadderKey")) {
            HUD.ME.minimap.track(this, 61719, "minimapVine", null, null, null, null, null);
        }
    }

    public override function init(): Void {
        if (this.used) {
            this.buildLadder();
        }
        super.init();
        if (!this.used) {
            this.triggerSpot = new tool.CPoint(this.cx, this._level.map.getCeilY(this.cx, this.cy, null, null) - 2);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.parts) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.parts = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var61: Bool;
        var var3: Null<Int>;
        var var4: Entity;
        var var12: Bool;
        var var8: LevelMap;
        var byCx: Int;
        var byCy: Int;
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
        var var42: Bool;
        var var321: LevelMap;
        var var323: Int;
        var var326: Int;
        var var43: Bool;
        var var331: SpotFlags;
        var var335: Int;
        var var340: Bool;
        var var350: Int;
        var var351: Int;
        var var50: Int;
        var var363: LevelMap;
        var wid2: Int;
        var var382: Bool;
        var wid3: Int;
        var var396: LevelMap;
        var var56: Bool;
        var var450: LevelMap;
        var var452: Int;
        var wid4: Int;
        var var455: Int;
        var var58: Bool;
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
        var var59: ((Int, Int) -> Bool);
        var var605: Int;
        var var607: Int;
        var var632: Int;
        var var642: Int;
        if (!this.used && super.canBeActivated(by)) {
            var61 = false;
            var3 = null;
            var4 = this;
            if (!Std.is(by, en.inter.Door) && !Std.is(by, en.active.EtheralDoorSocle)) {
                var12 = false;
            } else {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                byCx = by.cx;
                byCy = by.cy;
                var12 = byCx < 0 || byCx >= var8.wid || byCy < 0 || byCy >= var8.hei || var8.collisions[byCx + byCy * var8.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var12) {
            if (!super.sightCheckCase(by.cx - 1, by.cy, false, null)) {
                return super.sightCheckCase(by.cx + 1, by.cy, false, null);
            }
            return true;
        }
        var var94: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var105: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var114: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var125: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        if (var3 != null) {
            var var126: Int = var94;
            var var28: Int = var105;
            var var29: Int = var114;
            var var30: Int = var125;
            if (this._level == null) {
                var128 = null;
            } else {
                var128 = this._level.map;
            }
            if (var94 >= 0 && var94 < var128.wid && var105 >= 0 && var105 < var128.hei) {
                if (var94 < 0 || var94 >= var128.wid || var105 < 0 || var105 >= var128.hei || var128.collisions[var94 + var105 * var128.wid] & 1 != 0 && var128.collisions[var94 + var105 * var128.wid] & 4 == 0) {
                    if (var61) {
                        if (this._level == null) {
                            var15 = null;
                        } else {
                            var15 = this._level.map;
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
                if (var61) {
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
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
                if (this._level == null) {
                    var214 = null;
                } else {
                    var214 = this._level.map;
                }
                var216 = cast(var3, Int);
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
                if (this._level == null) {
                    var230 = null;
                } else {
                    var230 = this._level.map;
                }
                if (var114 >= 0 && var114 < var230.wid && var125 >= 0 && var125 < var230.hei) {
                    if (var114 < 0 || var114 >= var230.wid || var125 < 0 || var125 >= var230.hei || var230.collisions[var114 + var125 * var230.wid] & 1 != 0 && var230.collisions[var114 + var125 * var230.wid] & 4 == 0) {
                        if (var61) {
                            if (this._level == null) {
                                var34 = null;
                            } else {
                                var34 = this._level.map;
                            }
                            if (var114 >= 0 && var114 < var34.wid && var125 >= 0 && var125 < var34.hei) {
                                if (var34.collisions[var114 + var125 * var34.wid] & 8 != 0) {
                                    if (var114 < 0 || var114 >= var34.wid || var125 + 1 < 0 || var125 + 1 >= var34.hei || var34.collisions[var114 + (var125 + 1) * var34.wid] & 1 != 0) {
                                        var42 = var114 >= 0 && var114 < var34.wid && var125 - 1 >= 0 && var125 - 1 < var34.hei && var34.collisions[var114 + (var125 - 1) * var34.wid] & 512 != 0;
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
                    if (var61) {
                        if (this._level == null) {
                            var34 = null;
                        } else {
                            var34 = this._level.map;
                        }
                        if (var114 >= 0 && var114 < var34.wid && var125 >= 0 && var125 < var34.hei) {
                            if (var34.collisions[var114 + var125 * var34.wid] & 8 != 0) {
                                if (var114 < 0 || var114 >= var34.wid || var125 + 1 < 0 || var125 + 1 >= var34.hei || var34.collisions[var114 + (var125 + 1) * var34.wid] & 1 != 0) {
                                    var42 = var114 >= 0 && var114 < var34.wid && var125 - 1 >= 0 && var125 - 1 < var34.hei && var34.collisions[var114 + (var125 - 1) * var34.wid] & 512 != 0;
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
                    if (this._level == null) {
                        var321 = null;
                    } else {
                        var321 = this._level.map;
                    }
                    var323 = cast(var3, Int);
                    var326 = var114 + var125 * var321.wid;
                    if (var326 >= var321.fastSpots.length) {
                        var43 = false;
                    } else {
                        var331 = var321.fastSpots[var326];
                        if (var331 != null) {
                            if (var323 > 31) {
                                var335 = var331.high;
                            } else {
                                var335 = var331.low;
                            }
                            var43 = var335 & 1 << var323 != 0;
                        } else {
                            var43 = false;
                        }
                    }
                } else {
                    var43 = true;
                }
                var340 = !var43;
            } else {
                var340 = true;
            }
            if (var340) {
                return false;
            }
            var var343: Int = var125 - var105;
            var var344: Int = var114 - var94;
            var var346: Int = (var343 < 0 ? -var343 : var343);
            var var348: Int = (var344 < 0 ? -var344 : var344);
            var var349: Bool = var346 > var348;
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
            var var352: Int = var29 - var126;
            var var353: Int = var30 - var28;
            var var355: Int = Math.floor((var30 - var28 < 0 ? -var353 : var353));
            var var359: Int = Math.floor(var352 / 2.0);
            var var47: Int = var28;
            var var48: Int = (var28 < var30 ? 1 : -1);
            var var360: Bool = true;
            if (var349) {
                var50 = var29 + 1;
                for (var361 in var126...var50) {
                    if (var4._level == null) {
                        var363 = null;
                    } else {
                        var363 = var4._level.map;
                    }
                    if (var47 >= 0 && var47 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                        if (var47 >= 0 && var47 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                            wid2 = var363.wid;
                            var382 = var363.collisions[var47 + var361 * var363.wid] & 1 != 0;
                        } else {
                            var382 = true;
                        }
                        if (var382) {
                            wid3 = var363.wid;
                            if (var363.collisions[var47 + var361 * var363.wid] & 4 == 0) {
                                if (var61) {
                                    if (var4._level == null) {
                                        var396 = null;
                                    } else {
                                        var396 = var4._level.map;
                                    }
                                    if (var47 >= 0 && var47 < var396.wid && var361 >= 0 && var361 < var396.hei) {
                                        if (var396.collisions[var47 + var361 * var396.wid] & 8 != 0) {
                                            if (var47 < 0 || var47 >= var396.wid || var361 + 1 < 0 || var361 + 1 >= var396.hei || var396.collisions[var47 + (var361 + 1) * var396.wid] & 1 != 0) {
                                                var56 = var47 >= 0 && var47 < var396.wid && var361 - 1 >= 0 && var361 - 1 < var396.hei && var396.collisions[var47 + (var361 - 1) * var396.wid] & 512 != 0;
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
                        if (var61) {
                            if (var4._level == null) {
                                var396 = null;
                            } else {
                                var396 = var4._level.map;
                            }
                            if (var47 >= 0 && var47 < var396.wid && var361 >= 0 && var361 < var396.hei) {
                                if (var396.collisions[var47 + var361 * var396.wid] & 8 != 0) {
                                    if (var47 < 0 || var47 >= var396.wid || var361 + 1 < 0 || var361 + 1 >= var396.hei || var396.collisions[var47 + (var361 + 1) * var396.wid] & 1 != 0) {
                                        var56 = var47 >= 0 && var47 < var396.wid && var361 - 1 >= 0 && var361 - 1 < var396.hei && var396.collisions[var47 + (var361 - 1) * var396.wid] & 512 != 0;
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
                            var450 = null;
                        } else {
                            var450 = var4._level.map;
                        }
                        var452 = cast(var3, Int);
                        wid4 = var450.wid;
                        var455 = var47 + var361 * var450.wid;
                        if (var455 >= var450.fastSpots.length) {
                            var58 = false;
                        } else {
                            var460 = var450.fastSpots[var455];
                            if (var460 != null) {
                                if (var452 > 31) {
                                    var464 = var460.high;
                                } else {
                                    var464 = var460.low;
                                }
                                var58 = var464 & 1 << var452 != 0;
                            } else {
                                var58 = false;
                            }
                        }
                    } else {
                        var58 = true;
                    }
                    if (!var58) {
                        var360 = false;
                        break;
                    }
                    var470 = var359 - var355;
                    var359 = var470;
                    if (var470 < 0) {
                        var47 += var48;
                        var359 += var352;
                    }
                }
            } else {
                var476 = var29 + 1;
                for (var477 in var126...var476) {
                    if (var4._level == null) {
                        var479 = null;
                    } else {
                        var479 = var4._level.map;
                    }
                    if (var477 >= 0 && var477 < var479.wid && var47 >= 0 && var47 < var479.hei) {
                        if (var477 >= 0 && var477 < var479.wid && var47 >= 0 && var47 < var479.hei) {
                            wid5 = var479.wid;
                            var501 = var479.collisions[var477 + var47 * var479.wid] & 1 != 0;
                        } else {
                            var501 = true;
                        }
                        if (var501) {
                            wid6 = var479.wid;
                            if (var479.collisions[var477 + var47 * var479.wid] & 4 == 0) {
                                if (var61) {
                                    if (var4._level == null) {
                                        var515 = null;
                                    } else {
                                        var515 = var4._level.map;
                                    }
                                    if (var477 >= 0 && var477 < var515.wid && var47 >= 0 && var47 < var515.hei) {
                                        if (var515.collisions[var477 + var47 * var515.wid] & 8 != 0) {
                                            if (var477 < 0 || var477 >= var515.wid || var47 + 1 < 0 || var47 + 1 >= var515.hei || var515.collisions[var477 + (var47 + 1) * var515.wid] & 1 != 0) {
                                                var570 = var477 >= 0 && var477 < var515.wid && var47 - 1 >= 0 && var47 - 1 < var515.hei && var515.collisions[var477 + (var47 - 1) * var515.wid] & 512 != 0;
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
                        if (var61) {
                            if (var4._level == null) {
                                var515 = null;
                            } else {
                                var515 = var4._level.map;
                            }
                            if (var477 >= 0 && var477 < var515.wid && var47 >= 0 && var47 < var515.hei) {
                                if (var515.collisions[var477 + var47 * var515.wid] & 8 != 0) {
                                    if (var477 < 0 || var477 >= var515.wid || var47 + 1 < 0 || var47 + 1 >= var515.hei || var515.collisions[var477 + (var47 + 1) * var515.wid] & 1 != 0) {
                                        var570 = var477 >= 0 && var477 < var515.wid && var47 - 1 >= 0 && var47 - 1 < var515.hei && var515.collisions[var477 + (var47 - 1) * var515.wid] & 512 != 0;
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
                        if (var4._level == null) {
                            var572 = null;
                        } else {
                            var572 = var4._level.map;
                        }
                        var574 = cast(var3, Int);
                        wid7 = var572.wid;
                        var577 = var477 + var47 * var572.wid;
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
                        var47 += var48;
                        var359 += var352;
                    }
                }
            }
            return var360;
        }
        var var597: Int = var94;
        var var598: Int = var105;
        var var599: Int = var114;
        var var600: Int = var125;
        if (var61) {
            var59 = this.isPositionEmptyWithoutOneWay;
        } else {
            var59 = this.isPositionEmpty;
        }
        if (var59(var94, var105) && var59(var114, var125)) {
            var var604: Int = var125 - var105;
            var605 = var114 - var94;
            var607 = (var604 < 0 ? -var604 : var604);
        } else {
            return false;
        }
        var var609: Int = (var605 < 0 ? -var605 : var605);
        var var610: Bool = var607 > var609;
        if (var607 > var609) {
            var597 = var105;
            var598 = var94;
            var599 = var125;
            var600 = var114;
        }
        if (var599 < var597) {
            var var611: Int = var597;
            var597 = var599;
            var599 = var611;
            var var612: Int = var598;
            var598 = var600;
            var600 = var612;
        }
        var var613: Int = var599 - var597;
        var var614: Int = var600 - var598;
        var var618: Int = Math.floor((var600 - var598 < 0 ? -var614 : var614));
        var var622: Int = Math.floor(var613 / 2.0);
        var var623: Int = var598;
        var var624: Int = (var598 < var600 ? 1 : -1);
        var var625: Bool = true;
        if (var610) {
            var var628: Int = var599 + 1;
            for (var629 in var597...var628) {
                if (!var59(var623, var629)) {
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
            var var638: Int = var599 + 1;
            for (var639 in var597...var638) {
                if (!var59(var639, var623)) {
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
        return var625;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            var cd2: tool.Cooldown = this.cd;
            var var35: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
            if (get2 == null || var35 >= get2.frames || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(413138944, var35);
                        cd2.fastCheck.set(413138944, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            this.activate();
            return;
        }
        this._level.fx.vineLadderReact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 3047732);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }

    public function activate(): Void {
        this.used = true;
        this.buildLadder();
        this.renderLadder();
        var ladderHei2: Int = this.ladderHei;
        for (d in 0...ladderHei2) {
            if (this.goingUp) {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy - (d + 0.5)) * 24.0, 3710533);
            } else {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy + 1 + (d + 0.5)) * 24.0, 3710533);
            }
        }
        this._level.fx.groundExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 3710533, null);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/rune_grow.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public function buildLadder(): Void {
        var y: Int;
        var var4: LevelMap;
        var cx2: Int;
        var var9: LevelMap;
        var var37: LevelMap;
        var cx3: Float;
        var var42: Float;
        var var44: LevelMap;
        var cx4: Float;
        var var49: Float;
        var var53: LevelMap;
        var var62: LevelMap;
        var var71: LevelMap;
        var var81: LevelMap;
        var cx5: Int;
        var var100: Bool;
        var var102: LevelMap;
        var cx6: Int;
        var var124: LevelMap;
        var cx7: Float;
        var var129: Float;
        var var131: LevelMap;
        var cx8: Float;
        var var136: Float;
        var var140: LevelMap;
        var var147: LevelMap;
        var var157: Int;
        this.ladderHei = 1;
        if (this.goingUp) {
            y = this.cy;
            while (true) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                cx2 = this.cx;
                if (cx2 < 0 || cx2 >= var4.wid || y < 0 || y >= var4.hei || var4.collisions[cx2 + y * var4.wid] & 1 != 0) {
                    break;
                }
                if (y == this.cy) {
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var9.addSpot(2, this.cx, y);
                }
                if (this._level == null) {
                    var37 = null;
                } else {
                    var37 = this._level.map;
                }
                cx3 = this.cx;
                var42 = y;
                var37.addSpot(0, cx3, var42);
                if (this._level == null) {
                    var44 = null;
                } else {
                    var44 = this._level.map;
                }
                cx4 = this.cx;
                var49 = y;
                var44.addSpot(18, cx4, var49);
                y--;
                this.ladderHei++;
            }
            if (this._level == null) {
                var53 = null;
            } else {
                var53 = this._level.map;
            }
            var53.addSpot(1, this.cx, y - 1);
            if (this._level == null) {
                var62 = null;
            } else {
                var62 = this._level.map;
            }
            var62.addSpot(18, this.cx, y - 1);
        } else {
            var foundHole: Bool = false;
            if (this._level == null) {
                var71 = null;
            } else {
                var71 = this._level.map;
            }
            var71.addSpot(1, this.cx, this.cy);
            y = this.cy + 1;
            while (true) {
                if (foundHole) {
                    if (this._level == null) {
                        var81 = null;
                    } else {
                        var81 = this._level.map;
                    }
                    cx5 = this.cx;
                    var100 = !(cx5 < 0 || cx5 >= var81.wid || y < 0 || y >= var81.hei || var81.collisions[cx5 + y * var81.wid] & 1 != 0);
                } else {
                    var100 = true;
                }
                if (!var100) {
                    break;
                }
                if (this._level == null) {
                    var102 = null;
                } else {
                    var102 = this._level.map;
                }
                cx6 = this.cx;
                if (cx6 < 0 || cx6 >= var102.wid || y < 0 || y >= var102.hei || var102.collisions[cx6 + y * var102.wid] & 1 != 0) {
                    foundHole = true;
                }
                if (this._level == null) {
                    var124 = null;
                } else {
                    var124 = this._level.map;
                }
                cx7 = this.cx;
                var129 = y;
                var124.addSpot(0, cx7, var129);
                if (this._level == null) {
                    var131 = null;
                } else {
                    var131 = this._level.map;
                }
                cx8 = this.cx;
                var136 = y;
                var131.addSpot(18, cx8, var136);
                y++;
                this.ladderHei++;
            }
            if (this._level == null) {
                var140 = null;
            } else {
                var140 = this._level.map;
            }
            var140.addSpot(2, this.cx, y);
            if (this._level == null) {
                var147 = null;
            } else {
                var147 = this._level.map;
            }
            var147.addSpot(18, this.cx, y);
        }
        var onScreenPadding2: Int = this.onScreenPadding;
        var var156: Int = this.ladderHei * 24;
        if (onScreenPadding2 < var156) {
            var157 = var156;
        } else {
            var157 = onScreenPadding2;
        }
        this.onScreenPadding = var157;
    }

    public function renderLadder(): Void {
        var y: Int;
        var var21: LevelMap;
        var var70: Int;
        var var26: Int;
        var var28: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var29: SpotFlags;
        var var73: Int;
        var var27: LevelMap;
        var var31: Int;
        var isLast: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var81: SpotFlags;
        var var84: Int;
        var assetsGameElements: SpriteLib;
        var var86: String;
        var var92: LibGroup;
        var var41: ((Int) -> Int);
        var var96: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var addShader2: hxsl.Shader;
        var addShader3: hxsl.Shader;
        var ePivot2: SpritePivot;
        var var126: LevelMap;
        var var132: Int;
        var var134: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var136: SpotFlags;
        var var139: Int;
        var assetsGameElements2: SpriteLib;
        var var143: String;
        var var156: LibGroup;
        var var159: ((Int) -> Int);
        var var161: Null<Int>;
        var ePivot3: SpritePivot;
        var addShader4: hxsl.Shader;
        var addShader5: hxsl.Shader;
        var ePivot4: SpritePivot;
        var nrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var var11: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var11[0] = cast { inner: 13496691, outer: 7972425, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var11);
        var glowShader: GlowKey = new GlowKey(colorsData);
        if (this.goingUp) {
            y = this.cy;
            while (true) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var70 = this.cx + y * var21.wid;
                var26 = var21.fastSpots.length;
                if (var70 >= var26) {
                    var28 = false;
                } else {
                    fastSpots2 = cast var21.fastSpots;
                    var26 = fastSpots2.length;
                    var29 = fastSpots2[var70];
                    if (var29 != null) {
                        if (31 < 1) {
                            var73 = var29.high;
                        } else {
                            var73 = var29.low;
                        }
                        var28 = var73 & 1 << 1 != 0;
                    } else {
                        var28 = false;
                    }
                }
                if (var28) {
                    break;
                }
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                var26 = this.cx;
                var26 = this.cx + (y - 1) * var27.wid;
                var31 = var27.fastSpots.length;
                if (var26 >= var31) {
                    isLast = false;
                } else {
                    fastSpots3 = cast var27.fastSpots;
                    var31 = fastSpots3.length;
                    var81 = fastSpots3[var26];
                    if (var81 != null) {
                        if (31 < 1) {
                            var84 = var81.high;
                        } else {
                            var84 = var81.low;
                        }
                        isLast = var84 & 1 << 1 != 0;
                    } else {
                        isLast = false;
                    }
                }
                assetsGameElements = Assets.gameElements;
                var86 = (isLast ? "vineTopOn" : "vine");
                if (var86 == null || 0 < 0 || !assetsGameElements.groups.exists(var86) || (assetsGameElements.groups.get(var86) : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + var86;
                }
                if (var86 == null) {
                    var92 = assetsGameElements.currentGroup;
                } else {
                    var92 = assetsGameElements.groups.get(var86);
                }
                var41 = (null == null ? Std.random : null);
                var31 = var92.frames.length;
                var31 = var41(var92.frames.length);
                var96 = var31;
                if (var96 == null) {
                    var96 = 0;
                }
                e = new HSprite(assetsGameElements, var86, var96, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                addShader2 = e.addShader(nrmShader);
                (cast addShader2 : NormalMap);
                addShader3 = e.addShader(glowShader);
                (cast addShader3 : GlowKey);
                ePivot2 = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 0.5;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.posChanged = true;
                e.x = (this.cx + this.xr) * 24.0;
                e.posChanged = true;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y--;
            }
        } else {
            y = this.cy;
            var first: Bool = true;
            while (true) {
                if (this._level == null) {
                    var126 = null;
                } else {
                    var126 = this._level.map;
                }
                var132 = this.cx + y * var126.wid;
                var26 = var126.fastSpots.length;
                if (var132 >= var26) {
                    var134 = false;
                } else {
                    fastSpots4 = cast var126.fastSpots;
                    var26 = fastSpots4.length;
                    var136 = fastSpots4[var132];
                    if (var136 != null) {
                        if (31 < 2) {
                            var139 = var136.high;
                        } else {
                            var139 = var136.low;
                        }
                        var134 = var139 & 1 << 2 != 0;
                    } else {
                        var134 = false;
                    }
                }
                if (var134) {
                    break;
                }
                assetsGameElements2 = Assets.gameElements;
                var143 = (first ? "vineTopOn" : "vine");
                if (var143 == null || 0 < 0 || !assetsGameElements2.groups.exists(var143) || (assetsGameElements2.groups.get(var143) : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + var143;
                }
                if (var143 == null) {
                    var156 = assetsGameElements2.currentGroup;
                } else {
                    var156 = assetsGameElements2.groups.get(var143);
                }
                var159 = (null == null ? Std.random : null);
                var26 = var156.frames.length;
                var26 = var159(var156.frames.length);
                var161 = var26;
                if (var161 == null) {
                    var161 = 0;
                }
                e = new HSprite(assetsGameElements2, var143, var161, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot3 = e.pivot;
                ePivot3.centerFactorX = 0.0;
                ePivot3.centerFactorY = 0.0;
                ePivot3.usingFactor = true;
                ePivot3.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                first = false;
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                addShader4 = e.addShader(nrmShader);
                (cast addShader4 : NormalMap);
                addShader5 = e.addShader(glowShader);
                (cast addShader5 : GlowKey);
                ePivot4 = e.pivot;
                ePivot4.centerFactorX = 0.5;
                ePivot4.centerFactorY = 0.5;
                ePivot4.usingFactor = true;
                ePivot4.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.posChanged = true;
                e.x = (this.cx + this.xr) * 24.0;
                e.posChanged = true;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y++;
            }
        }
    }

    public override function postUpdate(): Void {
        var var36: Float;
        var d: Float;
        var var40: Float;
        var var15: pr.Game;
        var ftime2: Float;
        var var48: Float;
        var var25: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var i: Int = 0;
        for (e in this.parts) {
            var36 = Math.sin(1.57 * i / (this.ladderHei * 0.5 - 1.0));
            d = 2.0 * var36;
            var40 = this.cx + this.xr;
            var15 = pr.Game.ME;
            ftime2 = var15.ftime;
            var48 = Math.cos(var15.ftime * 0.1 + i * 0.3);
            e.posChanged = true;
            e.x = var40 * 24.0 + d * var48;
            i++;
        }
        this.distort += super.get_tmod() * 0.1 * (this.cd.fastCheck.exists(413138944) ? 3 : 1) * (this.cd.fastCheck.exists(415236096) ? 2 : 1);
        var spr2: HSprite = this.spr;
        var var75: Float = spr2.scaleX * (0.92 + 0.08 * Math.cos(this.distort));
        spr2.posChanged = true;
        spr2.scaleX = var75;
        var spr3: HSprite = this.spr;
        var var85: Float = spr3.scaleY * (0.92 + 0.08 * Math.sin(this.distort));
        spr3.posChanged = true;
        spr3.scaleY = var85;
        if (this.used) {
            var p: HSprite = this.parts[Std.random(this.parts.length)];
            this._level.fx.vineLadderPart(p.x, p.y, 3234098);
        }
        var cd2: tool.Cooldown = this.cd;
        var var100: Float = 0.07 * this.cd.baseFps;
        if (cd2.fastCheck.exists(417333248)) {
            var25 = true;
        } else {
            var var108: Float = Math.ffloor(var100 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(417333248);
            if (get2 == null || var108 >= get2.frames || !false) {
                if (var108 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var108;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(417333248, var108);
                        cd2.fastCheck.set(417333248, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var25 = false;
        }
        if (!var25) {
            this._level.fx.smellSmoke(this, this.color, null);
        }
    }

    public override function onFocus(): Void {
        var e: LightTip;
        super.onFocus();
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            e = super.createLightTip(null);
            e.setDelayS(1.0);
            e.addActivate(GetText.inlineL113(Lang.t, "Chatouiller", null), null, 16767232);
        } else {
            e = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var5: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var22: Bool;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var29: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var var42: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            var5 = var29 * var29 + var42 * var42;
        }
        if (var5 <= 9.0) {
            var cd2: tool.Cooldown = this.cd;
            var var52: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(415236096);
            if (get2 == null || var52 >= get2.frames || !false) {
                if (var52 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var52;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(415236096, var52);
                        cd2.fastCheck.set(415236096, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (!this.used) {
            var heroCx: Float = this._level.game.hero.cx;
            var heroCy: Float = this._level.game.hero.cy;
            var triggerSpotCx: Float = this.triggerSpot.cx;
            var triggerSpotCy: Float = this.triggerSpot.cy;
            var22 = Math.sqrt((heroCx - triggerSpotCx) * (heroCx - triggerSpotCx) + (heroCy - triggerSpotCy) * (heroCy - triggerSpotCy)) <= 1.0;
        } else {
            var22 = false;
        }
        if (var22) {
            this.activate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.VineLadder.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.VineLadder.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var ladderHei2: Int = this.ladderHei;
        if (ladderHei2 >= 0 && ladderHei2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = ladderHei2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), ladderHei2);
            @:privateAccess out5.pos += 4;
        }
        var distort2: Float = this.distort;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), distort2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, distort2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var var72: Int = (this.goingUp ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out7.b);
        var pos5: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos5 + 1;
        b5[pos5] = var72;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ladderHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("distort");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("goingUp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.VineLadder.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.used = false;
        this.ladderHei = 0;
        this.distort = 0.0;
        this.color = 10800485;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.used = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var14: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var16: Int = input3.get(inPos3);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ladderHei = var16;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distort = float;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.goingUp = input4.get(inPos4) != 0;
    }
}
