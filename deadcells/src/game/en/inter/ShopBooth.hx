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
        super.setAffectS(31, 99999.0, 0.0, null);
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
        var var9: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var128: LevelMap;
        var var16: LevelMap;
        var var37: Bool;
        var var214: LevelMap;
        var var216: Int;
        var var219: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var224: Int;
        var var230: LevelMap;
        var var35: LevelMap;
        var var43: Bool;
        var var321: LevelMap;
        var var323: Int;
        var var326: Int;
        var var44: Bool;
        var var331: SpotFlags;
        var var335: Int;
        var var340: Bool;
        var var350: Int;
        var var351: Int;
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
        var var60: ((Int, Int) -> Bool);
        var var605: Int;
        var var607: Int;
        var var632: Int;
        var var642: Int;
        if (super.canBeActivated(by) && this.item != null) {
            var61 = false;
            var4 = null;
            var5 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var13 = false;
            } else {
                if (by._level == null) {
                    var9 = null;
                } else {
                    var9 = by._level.map;
                }
                cx2 = this.cx;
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
            if (by._level == null) {
                var128 = null;
            } else {
                var128 = by._level.map;
            }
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
            if (!var37) {
                if (by._level == null) {
                    var214 = null;
                } else {
                    var214 = by._level.map;
                }
                var216 = cast(var4, Int);
                var219 = var94 + var105 * var214.wid;
                if (var219 >= var214.fastSpots.length) {
                    var40 = false;
                } else {
                    var41 = var214.fastSpots[var219];
                    if (var41 != null) {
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
            if (var40) {
                if (by._level == null) {
                    var230 = null;
                } else {
                    var230 = by._level.map;
                }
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
                if (!var43) {
                    if (by._level == null) {
                        var321 = null;
                    } else {
                        var321 = by._level.map;
                    }
                    var323 = cast(var4, Int);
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
                var350 = var126;
                var126 = var30;
                var30 = var350;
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
                var51 = var30 + 1;
                for (var361 in var126...var51) {
                    if (var5._level == null) {
                        var363 = null;
                    } else {
                        var363 = var5._level.map;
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
                    if (!var57) {
                        if (var5._level == null) {
                            var450 = null;
                        } else {
                            var450 = var5._level.map;
                        }
                        var452 = cast(var4, Int);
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
                var476 = var30 + 1;
                for (var477 in var126...var476) {
                    if (var5._level == null) {
                        var479 = null;
                    } else {
                        var479 = var5._level.map;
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
                    if (!var570) {
                        if (var5._level == null) {
                            var572 = null;
                        } else {
                            var572 = var5._level.map;
                        }
                        var574 = cast(var4, Int);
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
            return var360;
        }
        var var597: Int = var94;
        var var598: Int = var105;
        var var599: Int = var114;
        var var600: Int = var125;
        if (var61) {
            var60 = by.isPositionEmptyWithoutOneWay;
        } else {
            var60 = by.isPositionEmpty;
        }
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
        var var7: Null<Int>;
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.set_uMaxWid(200.0);
        e.clampInScreen = true;
        var item2: tool.InventItem = this.item;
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
        var pText2: Text;
        var var71: Int;
        var var27: Bool;
        var var87: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var119: Float;
        var var34: Bool;
        var var127: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var147: Bool;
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
                pText2 = this.pText;
                if (this._level.game.data.money >= this.price) {
                    var71 = cast(Text.COLORS.get("GO"), Int);
                } else {
                    var71 = cast(Text.COLORS.get("LO"), Int);
                }
                pText2.set_textColor(var71);
            }
            var cd2: tool.Cooldown = this.cd;
            var var80: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var27 = true;
            } else {
                var87 = Math.ffloor(var80 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var87 >= get2.frames || !false) {
                    if (var87 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var87;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var87);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var27 = false;
            }
            if (!var27) {
                this._level.fx.itemTierAura(this.spr.x, this.spr.y - this.hei * 0.5, this.item);
            }
            if (this.item.getUpgradeLevel() > 0) {
                cd3 = this.cd;
                var119 = 0.03 * this.cd.baseFps;
                if (cd3.fastCheck.exists(627048448)) {
                    var34 = true;
                } else {
                    var127 = Math.ffloor(var119 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(627048448);
                    if (get3 == null || var127 >= get3.frames || !false) {
                        if (var127 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var127;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(627048448, var127);
                                cd3.fastCheck.set(627048448, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var34 = false;
                }
                var147 = !var34;
            } else {
                var147 = false;
            }
            if (var147) {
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
        var itemDrop: en.inter.ItemDrop;
        var itemDropCd: tool.Cooldown;
        var var52: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown;
        var cdBaseFps: Float;
        var var34: Bool;
        var var84: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (!this.item.isUsefulFor(by)) {
            super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
        } else {
            if (this._level.game.data.money >= this.price) {
                if (!this.get_isMimic()) {
                    this.checkForMimic();
                }
                if (this.get_isMimic()) {
                    itemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, this.item, false, false);
                    itemDrop.init();
                    itemDropCd = itemDrop.cd;
                    var52 = Math.ffloor(99999.0 * itemDrop.cd.baseFps * 1000.0) / 1000.0;
                    get2 = itemDropCd.fastCheck.get(425721856);
                    if (get2 == null || var52 >= get2.frames || !false) {
                        if (var52 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                itemDropCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                itemDropCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var52;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(425721856, var52);
                                itemDropCd.fastCheck.set(425721856, cdInst);
                                itemDropCd.cdList.push(cdInst);
                            }
                        }
                    }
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
                cd2 = this.cd;
                cdBaseFps = this.cd.baseFps;
                if (cd2.fastCheck.exists(629145600)) {
                    var34 = true;
                } else {
                    var84 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(629145600);
                    if (get3 == null || var84 >= get3.frames || !false) {
                        if (var84 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var84;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(629145600, var84);
                                cd2.fastCheck.set(629145600, cdInst2);
                                cd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    var34 = false;
                }
                if (!var34) {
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
        var var9: Bool;
        var var19: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var35: Bool;
        super.fixedUpdate();
        if (this.item != null) {
            var cd2: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(452984832)) {
                var9 = true;
            } else {
                var19 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(452984832);
                if (get2 == null || var19 >= get2.frames || !false) {
                    if (var19 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var19;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(452984832, var19);
                            cd2.fastCheck.set(452984832, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var35 = !var9;
        } else {
            var35 = false;
        }
        if (var35) {
            this.patchUsingOptions();
        }
    }

    public function checkForMimic(): Void {
        var var16: Room;
        var var17: LevelMap;
        var var18: Room;
        var var28: LevelMap;
        if (!Main.ME.options.assistMode.lockMimicSpawn) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6106) : Array<en.ShopMimicManager>)) {
                if (e._level == null) {
                    var16 = null;
                } else {
                    if (e._level == null) {
                        var17 = null;
                    } else {
                        var17 = e._level.map;
                    }
                    var16 = var17.getRoomAt(e.cx, e.cy);
                }
                if (this._level == null) {
                    var18 = null;
                } else {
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var16: Int = input2.get(inPos2);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.price = var16;
        this.mimicManager = (cast __ctx.getRef(en.ShopMimicManager, en.ShopMimicManager.__clid) : en.ShopMimicManager);
    }
}
