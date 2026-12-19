// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import ui.Text;
import ui.Tooltip;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;
class ShopBooth extends en.Interactive {
    public static var __eclids: Array<Int> = [65409, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ShopBooth);

    public var item: tool.InventItem;
    public var price: Int;
    public var mimicManager: en.ShopMimicManager;
    public var icon: Icon;
    public var oldMoney: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, price: Int) {
        this.oldMoney = -1;
        this.item = i;
        this.price = price;
        super(lvl, x, y);
        this.xr = 0.5;
        this.frict = 0.7;
        this.hei = 38.400000000000006;
        this.baseWeight = 0.0;
        super.setAffectS(31, 99999.0);
        this.checkForMimic();
    }

    public function get_isMimic(): Bool {
        return this.mimicManager != null;
    }

    public override function initGfx(): Void {
        var var16: String = "";
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam56):
                var16 = enumParam56;
            case Active(enumParam57):
                var16 = enumParam57;
            case Talisman(enumParam58):
                var16 = enumParam58;
            case BagItem(enumParam59):
                var16 = enumParam59;
            case __D_Passive:
                var16 = null;
            case Consumable(enumParam60):
                var16 = enumParam60;
            case PreciousLoot(enumParam61):
                var16 = enumParam61;
            case Meta(enumParam62):
                var16 = enumParam62;
            case Perk(enumParam63):
                var16 = enumParam63;
            case Skin(enumParam64):
                var16 = enumParam64;
            case Head(enumParam65):
                var16 = enumParam65;
            case Aspect(enumParam66):
                var16 = enumParam66;
            case BossRushStatueUnlock(enumParam67):
                var16 = enumParam67;
        }
        this.icon = Icon.createItemIcon(var16, null);
        this.icon.setCenterRatio(0.5, 0.5);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_FRONT);
        super.setPermanentLightTip(Lang.t.untranslated(this.price + "{iconCoin@img}"), null, null);
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var61: Bool;
        var var4: Null<Int>;
        var var5: Entity;
        var var13: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            var61 = false;
            var4 = null;
            var5 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var13 = false;
            } else {
                var var9: LevelMap;
                if (by._level == null) {
                    var9 = null;
                } else {
                    var9 = by._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var13 = cx2 < 0 || cx2 >= var9.wid || cy2 < 0 || cy2 >= var9.hei || var9.collisions[cx2 + cy2 * var9.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var13) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var94: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var105: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var114: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var125: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var4 != null) {
            var var126: Int = var94;
            var var29: Int = var105;
            var var30: Int = var114;
            var var31: Int = var125;
            var var128: LevelMap;
            if (by._level == null) {
                var128 = null;
            } else {
                var128 = by._level.map;
            }
            var var16: LevelMap;
            var var37: Bool;
            if (var94 >= 0 && var94 < var128.wid && var105 >= 0 && var105 < var128.hei) {
                if (var94 < 0 || var94 >= var128.wid || var105 < 0 || var105 >= var128.hei || var128.collisions[var94 + var105 * var128.wid] & 1 != 0 && var128.collisions[var94 + var105 * var128.wid] & 4 == 0) {
                    if (var61) {
                        if (by._level == null) {
                            var16 = null;
                        } else {
                            var16 = by._level.map;
                        }
                        if (var94 >= 0 && var94 < var16.wid && var105 >= 0 && var105 < var16.hei) {
                            if (var16.collisions[var94 + var105 * var16.wid] & 8 != 0) {
                                if (var94 < 0 || var94 >= var16.wid || var105 + 1 < 0 || var105 + 1 >= var16.hei || var16.collisions[var94 + (var105 + 1) * var16.wid] & 1 != 0) {
                                    var37 = var94 >= 0 && var94 < var16.wid && var105 - 1 >= 0 && var105 - 1 < var16.hei && var16.collisions[var94 + (var105 - 1) * var16.wid] & 512 != 0;
                                } else {
                                    var37 = true;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = true;
                }
            } else {
                if (var61) {
                    if (by._level == null) {
                        var16 = null;
                    } else {
                        var16 = by._level.map;
                    }
                    if (var94 >= 0 && var94 < var16.wid && var105 >= 0 && var105 < var16.hei) {
                        if (var16.collisions[var94 + var105 * var16.wid] & 8 != 0) {
                            if (var94 < 0 || var94 >= var16.wid || var105 + 1 < 0 || var105 + 1 >= var16.hei || var16.collisions[var94 + (var105 + 1) * var16.wid] & 1 != 0) {
                                var37 = var94 >= 0 && var94 < var16.wid && var105 - 1 >= 0 && var105 - 1 < var16.hei && var16.collisions[var94 + (var105 - 1) * var16.wid] & 512 != 0;
                            } else {
                                var37 = true;
                            }
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = false;
                }
            }
            var var40: Bool;
            if (!var37) {
                var var214: LevelMap;
                if (by._level == null) {
                    var214 = null;
                } else {
                    var214 = by._level.map;
                }
                var var216: Int;
                var216 = cast(var4, Int);
                var var219: Int;
                var219 = var94 + var105 * var214.wid;
                if (var219 >= var214.fastSpots.length) {
                    var40 = false;
                } else {
                    var var41: SpotFlags;
                    var41 = var214.fastSpots[var219];
                    if (var41 != null) {
                        var var224: Int;
                        if (var216 > 31) {
                            var224 = var41.high;
                        } else {
                            var224 = var41.low;
                        }
                        var40 = var224 & 1 << var216 != 0;
                    } else {
                        var40 = false;
                    }
                }
            } else {
                var40 = true;
            }
            var var340: Bool;
            if (var40) {
                var var230: LevelMap;
                if (by._level == null) {
                    var230 = null;
                } else {
                    var230 = by._level.map;
                }
                var var35: LevelMap;
                var var43: Bool;
                if (var114 >= 0 && var114 < var230.wid && var125 >= 0 && var125 < var230.hei) {
                    if (var114 < 0 || var114 >= var230.wid || var125 < 0 || var125 >= var230.hei || var230.collisions[var114 + var125 * var230.wid] & 1 != 0 && var230.collisions[var114 + var125 * var230.wid] & 4 == 0) {
                        if (var61) {
                            if (by._level == null) {
                                var35 = null;
                            } else {
                                var35 = by._level.map;
                            }
                            if (var114 >= 0 && var114 < var35.wid && var125 >= 0 && var125 < var35.hei) {
                                if (var35.collisions[var114 + var125 * var35.wid] & 8 != 0) {
                                    if (var114 < 0 || var114 >= var35.wid || var125 + 1 < 0 || var125 + 1 >= var35.hei || var35.collisions[var114 + (var125 + 1) * var35.wid] & 1 != 0) {
                                        var43 = var114 >= 0 && var114 < var35.wid && var125 - 1 >= 0 && var125 - 1 < var35.hei && var35.collisions[var114 + (var125 - 1) * var35.wid] & 512 != 0;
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
                    if (var61) {
                        if (by._level == null) {
                            var35 = null;
                        } else {
                            var35 = by._level.map;
                        }
                        if (var114 >= 0 && var114 < var35.wid && var125 >= 0 && var125 < var35.hei) {
                            if (var35.collisions[var114 + var125 * var35.wid] & 8 != 0) {
                                if (var114 < 0 || var114 >= var35.wid || var125 + 1 < 0 || var125 + 1 >= var35.hei || var35.collisions[var114 + (var125 + 1) * var35.wid] & 1 != 0) {
                                    var43 = var114 >= 0 && var114 < var35.wid && var125 - 1 >= 0 && var125 - 1 < var35.hei && var35.collisions[var114 + (var125 - 1) * var35.wid] & 512 != 0;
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
                var var44: Bool;
                if (!var43) {
                    var var321: LevelMap;
                    if (by._level == null) {
                        var321 = null;
                    } else {
                        var321 = by._level.map;
                    }
                    var var323: Int;
                    var323 = cast(var4, Int);
                    var var326: Int;
                    var326 = var114 + var125 * var321.wid;
                    if (var326 >= var321.fastSpots.length) {
                        var44 = false;
                    } else {
                        var var331: SpotFlags;
                        var331 = var321.fastSpots[var326];
                        if (var331 != null) {
                            var var335: Int;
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
                return false;
            }
            var var343: Int = var125 - var105;
            var var344: Int = var114 - var94;
            var var346: Int = (var343 < 0 ? -var343 : var343);
            var var348: Int = (var344 < 0 ? -var344 : var344);
            var var349: Bool = var346 > var348;
            if (var346 > var348) {
                var126 = var105;
                var29 = var94;
                var30 = var125;
                var31 = var114;
            }
            if (var30 < var126) {
                var var350: Int;
                var350 = var126;
                var126 = var30;
                var30 = var350;
                var var351: Int;
                var351 = var29;
                var29 = var31;
                var31 = var351;
            }
            var var352: Int = var30 - var126;
            var var353: Int = var31 - var29;
            var var355: Int = Math.floor((var31 - var29 < 0 ? -var353 : var353));
            var var359: Int = Math.floor(var352 / 2.0);
            var var48: Int = var29;
            var var49: Int = (var29 < var31 ? 1 : -1);
            var var360: Bool = true;
            if (var349) {
                var var51: Int;
                var51 = var30 + 1;
                for (var361 in var126...var51) {
                    var var363: LevelMap;
                    if (var5._level == null) {
                        var363 = null;
                    } else {
                        var363 = var5._level.map;
                    }
                    var var396: LevelMap;
                    var var57: Bool;
                    if (var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                        var var382: Bool;
                        if (var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei) {
                            var wid2: Int;
                            wid2 = var363.wid;
                            var382 = var363.collisions[var48 + var361 * var363.wid] & 1 != 0;
                        } else {
                            var382 = true;
                        }
                        if (var382) {
                            var wid3: Int;
                            wid3 = var363.wid;
                            if (var363.collisions[var48 + var361 * var363.wid] & 4 == 0) {
                                if (var61) {
                                    if (var5._level == null) {
                                        var396 = null;
                                    } else {
                                        var396 = var5._level.map;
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
                        if (var61) {
                            if (var5._level == null) {
                                var396 = null;
                            } else {
                                var396 = var5._level.map;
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
                    var var59: Bool;
                    if (!var57) {
                        var var450: LevelMap;
                        if (var5._level == null) {
                            var450 = null;
                        } else {
                            var450 = var5._level.map;
                        }
                        var var452: Int;
                        var452 = cast(var4, Int);
                        var wid4: Int;
                        wid4 = var450.wid;
                        var var455: Int;
                        var455 = var48 + var361 * var450.wid;
                        if (var455 >= var450.fastSpots.length) {
                            var59 = false;
                        } else {
                            var var460: SpotFlags;
                            var460 = var450.fastSpots[var455];
                            if (var460 != null) {
                                var var464: Int;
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
                    var var470: Int;
                    var470 = var359 - var355;
                    var359 = var470;
                    if (var470 < 0) {
                        var48 += var49;
                        var359 += var352;
                    }
                }
            } else {
                var var476: Int;
                var476 = var30 + 1;
                for (var477 in var126...var476) {
                    var var479: LevelMap;
                    if (var5._level == null) {
                        var479 = null;
                    } else {
                        var479 = var5._level.map;
                    }
                    var var515: LevelMap;
                    var var570: Bool;
                    if (var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei) {
                        var var501: Bool;
                        if (var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei) {
                            var wid5: Int;
                            wid5 = var479.wid;
                            var501 = var479.collisions[var477 + var48 * var479.wid] & 1 != 0;
                        } else {
                            var501 = true;
                        }
                        if (var501) {
                            var wid6: Int;
                            wid6 = var479.wid;
                            if (var479.collisions[var477 + var48 * var479.wid] & 4 == 0) {
                                if (var61) {
                                    if (var5._level == null) {
                                        var515 = null;
                                    } else {
                                        var515 = var5._level.map;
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
                        if (var61) {
                            if (var5._level == null) {
                                var515 = null;
                            } else {
                                var515 = var5._level.map;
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
                    var var580: Bool;
                    if (!var570) {
                        var var572: LevelMap;
                        if (var5._level == null) {
                            var572 = null;
                        } else {
                            var572 = var5._level.map;
                        }
                        var var574: Int;
                        var574 = cast(var4, Int);
                        var wid7: Int;
                        wid7 = var572.wid;
                        var var577: Int;
                        var577 = var477 + var48 * var572.wid;
                        if (var577 >= var572.fastSpots.length) {
                            var580 = false;
                        } else {
                            var var583: SpotFlags;
                            var583 = var572.fastSpots[var577];
                            if (var583 != null) {
                                var var587: Int;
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
                    var var593: Int;
                    var593 = var359 - var355;
                    var359 = var593;
                    if (var593 < 0) {
                        var48 += var49;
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
        var var60: ((Int, Int) -> Bool);
        if (var61) {
            var60 = by.isPositionEmptyWithoutOneWay;
        } else {
            var60 = by.isPositionEmpty;
        }
        var var605: Int;
        var var607: Int;
        if (var60(var94, var105) && var60(var114, var125)) {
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
                if (!var60(var623, var629)) {
                    var625 = false;
                    break;
                }
                var var632: Int;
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
                if (!var60(var639, var623)) {
                    var625 = false;
                    break;
                }
                var var642: Int;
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

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.set_uMaxWid(200.0);
        e.clampInScreen = true;
        var item2: tool.InventItem = this.item;
        var var7: Null<Int>;
        if (this.price > 0) {
            var7 = this.price;
        } else {
            var7 = null;
        }
        e.newItem(item2, var7, null);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var45: Float = spr2.y + (Math.sin(this.__uid + pr.Game.ME.ftime * 0.05) * 3.0 - 4.0);
        spr2.posChanged = true;
        spr2.y = var45;
        if (this.largeTip != null && this.largeTip.visible) {
            this._level.viewport.vertical = -50.0;
        }
        if (this.item != null) {
            var icon2: Icon = this.icon;
            icon2.posChanged = true;
            icon2.x = this.spr.x;
            icon2.posChanged = true;
            icon2.y = this.spr.y - this.hei * 0.5;
            if (this.oldMoney != this._level.game.data.money) {
                this.oldMoney = this._level.game.data.money;
                var pText2: Text;
                pText2 = this.pText;
                var var71: Int;
                if (this._level.game.data.money >= this.price) {
                    var71 = cast(Text.COLORS.get("GO"), Int);
                } else {
                    var71 = cast(Text.COLORS.get("LO"), Int);
                }
                pText2.set_textColor(var71);
            }
            if (!this.cd._hasSetF(146800640, 0.1 * this.cd.baseFps, false)) {
                this._level.fx.itemTierAura(this.spr.x, this.spr.y - this.hei * 0.5, this.item);
            }
            if (this.item.getUpgradeLevel() > 0 && !this.cd._hasSetF(627048448, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.itemUpgradeAura(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 8.0, this.item);
            }
        }
        if (this.price > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if (this.price <= 0 && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(this.isOnScreen);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.item.isUsefulFor(by)) {
            super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
        } else {
            if (this._level.game.data.money >= this.price) {
                if (!this.get_isMimic()) {
                    this.checkForMimic();
                }
                if (this.get_isMimic()) {
                    var itemDrop: en.inter.ItemDrop;
                    itemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, this.item, false, false);
                    itemDrop.init();
                    var itemDropCd: tool.Cooldown;
                    itemDropCd = itemDrop.cd;
                    itemDropCd._setF(425721856, 99999.0 * itemDrop.cd.baseFps, false);
                    this.mimicManager.itemToEat = itemDrop;
                    this.mimicManager.setItemReward(this.item, (this.item.isHealingOrFlask() ? 2 : 1));
                    this.mimicManager.triggerMimic();
                    this.buy(by, false);
                } else {
                    by.pickItem(this, this.item, (this_) -> {
        if (this_) {
            this.buy(by);
        }
        return;
    });
                }
            } else {
                if (!this.cd._hasSetF(629145600, this.cd.baseFps, false)) {
                    super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
                    this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
                }
            }
        }
    }

    public function buy(h: en.Hero, showFx: Bool = true): Void {
        h.substractMoney(this.price);
        h.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: this.price }), 16744448);
        if (showFx) {
            this._level.fx.buyItem((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.item);
        }
        var la: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playUIEvent((cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.item = null;
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        this._level.game.addScore(this, Std.int(cast 50));
        super.destroy();
    }

    public function replaceItem(newItem: tool.InventItem): Void {
        var var7: h2d.Tile = cast null;
        this.item = newItem;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam69):
                var7 = Assets.getItem(enumParam69);
            case Active(enumParam70):
                var7 = Assets.getItem(enumParam70);
            case Talisman(enumParam71):
                var7 = Assets.getItem(enumParam71);
            case BagItem(enumParam72):
                var7 = Assets.getItem(enumParam72);
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam73):
                var7 = Assets.getItem(enumParam73);
            case PreciousLoot(enumParam74):
                var7 = Assets.getItem(enumParam74);
            case Meta(enumParam75):
                var7 = Assets.getItem(enumParam75);
            case Perk(enumParam76):
                var7 = Assets.getItem(enumParam76);
            case Skin(enumParam77):
                var7 = Assets.getItem(enumParam77);
            case Head(enumParam78):
                var7 = Assets.getItem(enumParam78);
            case Aspect(enumParam79):
                var7 = Assets.getItem(enumParam79);
            case BossRushStatueUnlock(enumParam80):
                var7 = Assets.getItem(enumParam80);
        }
        this.icon.tile = var7;
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(iconTile.height);
        if (this.isOnScreen) {
            this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 12533951, null, null);
        }
    }

    public function patchUsingOptions(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.isWrongHealingKind()) {
            this.replaceItem(tool.InventItem.fixHealingKind(this.item));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.item != null && !this.cd._hasSetF(452984832, this.cd.baseFps, false)) {
            this.patchUsingOptions();
        }
    }

    public function checkForMimic(): Void {
        if (!Main.ME.options.assistMode.lockMimicSpawn) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6106) : Array<en.ShopMimicManager>)) {
                var var16: Room;
                if (e._level == null) {
                    var16 = null;
                } else {
                    var var17: LevelMap;
                    if (e._level == null) {
                        var17 = null;
                    } else {
                        var17 = e._level.map;
                    }
                    var16 = var17.getRoomAt(e.cx, e.cy);
                }
                var var18: Room;
                if (this._level == null) {
                    var18 = null;
                } else {
                    var var28: LevelMap;
                    if (this._level == null) {
                        var28 = null;
                    } else {
                        var28 = this._level.map;
                    }
                    var18 = var28.getRoomAt(this.cx, this.cy);
                }
                if (var16 == var18) {
                    this.mimicManager = e;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShopBooth.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ShopBooth.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var price2: Int = this.price;
        if (price2 >= 0 && price2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = price2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), price2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.mimicManager);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("price");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mimicManager");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.ShopMimicManager"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ShopBooth.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.oldMoney = -1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var var16: Int = __ctx.input.get(__ctx.inPos++);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.price = var16;
        this.mimicManager = (cast __ctx.getRef(en.ShopMimicManager, en.ShopMimicManager.__clid) : en.ShopMimicManager);
    }
}
