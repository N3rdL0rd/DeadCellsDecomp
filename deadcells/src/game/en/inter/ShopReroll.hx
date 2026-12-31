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

    @:s public var cat: String;
    @:s public var oldCat: Null<Int>;
    @:s public var boothX: Int;
    public var icon: h2d.Bitmap;
    @:s public var remainUses: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, bx: Int) {
        super(lvl, x, y);
        this.boothX = bx;
        this.xr = 0.5;
        super.disableAllPhysics();
        this.hei = 38.400000000000006;
        this.needsLongPress = true;
        super.setAffectS(31, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(622854144, 0.5 * this.cd.baseFps, false);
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
        this.icon = new h2d.Bitmap(Assets.gameElements.getTile("shopCatReroll"), null);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(0.5 * iconTile.height);
        super.setPermanentLightTip(Lang.t.untranslated(Std.int(cast 0) + "{iconCoin@img}"), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var8: LevelMap;
        var var90: Bool;
        var var131: LevelMap;
        var var15: LevelMap;
        var var217: LevelMap;
        var var40: SpotFlags;
        var var227: Int;
        var var233: LevelMap;
        var var34: LevelMap;
        var var324: LevelMap;
        var var334: SpotFlags;
        var var338: Int;
        var var356: Int;
        var var51: Int;
        var var366: LevelMap;
        var wid2: Int;
        var var385: Bool;
        var wid3: Int;
        var var399: LevelMap;
        var var453: LevelMap;
        var wid4: Int;
        var var463: SpotFlags;
        var var467: Int;
        var var479: Int;
        var var482: LevelMap;
        var wid5: Int;
        var var504: Bool;
        var wid6: Int;
        var var518: LevelMap;
        var var575: LevelMap;
        var wid7: Int;
        var var586: SpotFlags;
        var var590: Int;
        var var617: Int;
        var var631: Int;
        var var641: Int;
        if (super.canBeActivated(by) && this.visible) {
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = by;
            var var12: Bool;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                if (by._level == null) {
                    var8 = null;
                } else {
                    var8 = by._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var12 = var8.hasColl(cx2, cy2);
            } else {
                var12 = false;
            }
            if (var12) {
                var90 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var var97: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var var108: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var var117: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var128: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var129: Int = var97;
                    var var28: Int = var108;
                    var var29: Int = var117;
                    var var30: Int = var128;
                    if (by._level == null) {
                        var131 = null;
                    } else {
                        var131 = by._level.map;
                    }
                    var var36: Bool;
                    if (!(var97 >= 0 && var97 < var131.wid && var108 >= 0 && var108 < var131.hei) || var131.hasColl(var97, var108) && var131.collisions[var97 + var108 * var131.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if (by._level == null) {
                                var15 = null;
                            } else {
                                var15 = by._level.map;
                            }
                            if (var97 >= 0 && var97 < var15.wid && var108 >= 0 && var108 < var15.hei) {
                                if (var15.collisions[var97 + var108 * var15.wid] & 8 != 0) {
                                    if (var15.hasColl(var97, var108 + 1)) {
                                        var rtIndex = var108 - 1;
                                        var36 = var97 >= 0 && var97 < var15.wid && rtIndex >= 0 && rtIndex < var15.hei && var15.collisions[var97 + (rtIndex) * var15.wid] & 512 != 0;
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
                    var var39: Bool;
                    if (!var36) {
                        if (by._level == null) {
                            var217 = null;
                        } else {
                            var217 = by._level.map;
                        }
                        var var219: Int = cast(rtLimit0, Int);
                        var var222: Int = var97 + var108 * var217.wid;
                        if (var222 >= var217.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var217.fastSpots[var222];
                            if (var40 != null && (var219 > 31 ? var40.high : var40.low) & 1 << var219 != 0) { var39 = true; } else { var39 = false; }
                        }
                    } else {
                        var39 = true;
                    }
                    var var343: Bool;
                    if (var39) {
                        if (by._level == null) {
                            var233 = null;
                        } else {
                            var233 = by._level.map;
                        }
                        var var43: Bool;
                        if (!(var117 >= 0 && var117 < var233.wid && var128 >= 0 && var128 < var233.hei) || var233.hasColl(var117, var128) && var233.collisions[var117 + var128 * var233.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if (by._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = by._level.map;
                                }
                                if (var117 >= 0 && var117 < var34.wid && var128 >= 0 && var128 < var34.hei) {
                                    if (var34.collisions[var117 + var128 * var34.wid] & 8 != 0) {
                                        if (var34.hasColl(var117, var128 + 1)) {
                                            var rtIndex = var128 - 1;
                                            var43 = var117 >= 0 && var117 < var34.wid && rtIndex >= 0 && rtIndex < var34.hei && var34.collisions[var117 + (rtIndex) * var34.wid] & 512 != 0;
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
                        var var44: Bool;
                        if (!var43) {
                            if (by._level == null) {
                                var324 = null;
                            } else {
                                var324 = by._level.map;
                            }
                            var var326: Int = cast(rtLimit0, Int);
                            var var329: Int = var117 + var128 * var324.wid;
                            if (var329 >= var324.fastSpots.length) {
                                var44 = false;
                            } else {
                                var334 = var324.fastSpots[var329];
                                if (var334 != null && (var326 > 31 ? var334.high : var334.low) & 1 << var326 != 0) { var44 = true; } else { var44 = false; }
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
                        var var346: Int = var128 - var108;
                        var var347: Int = var117 - var97;
                        var var349: Int = (var346 < 0 ? -var346 : var346);
                        var var351: Int = (var347 < 0 ? -var347 : var347);
                        var var352: Bool = var349 > var351;
                        if (var352) {
                            var129 = var108;
                            var28 = var97;
                            var29 = var128;
                            var30 = var117;
                        }
                        if (var29 < var129) {
                            var var353: Int = var129;
                            var129 = var29;
                            var29 = var353;
                            var var354: Int = var28;
                            var28 = var30;
                            var30 = var354;
                        }
                        var var355: Int = var29 - var129;
                        var var356: Int = var30 - var28;
                        var var358T: Int = (var356 < 0 ? -var356 : var356);
                        var var358: Int = Math.floor(var358T);
                        var var362: Int = Math.floor(var355 / 2.0);
                        var var48: Int = var28;
                        var var49: Int = (var28 < var30 ? 1 : -1);
                        var var363: Bool = true;
                        if (var352) {
                            for (var364 in var129...(var29 + 1)) {
                                if (rtOwner0._level == null) {
                                    var366 = null;
                                } else {
                                    var366 = rtOwner0._level.map;
                                }
                                var var57: Bool;
                                if (!(var48 >= 0 && var48 < var366.wid && var364 >= 0 && var364 < var366.hei) || (var48 >= 0 && var48 < var366.wid && var364 >= 0 && var364 < var366.hei ? var366.collisions[var48 + var364 * var366.wid] & 1 != 0 : true) && var366.collisions[var48 + var364 * var366.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var399 = null;
                                        } else {
                                            var399 = rtOwner0._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var399.wid && var364 >= 0 && var364 < var399.hei) {
                                            if (var399.collisions[var48 + var364 * var399.wid] & 8 != 0) {
                                                if (var399.hasColl(var48, var364 + 1)) {
                                                    var rtIndex = var364 - 1;
                                                    var57 = var48 >= 0 && var48 < var399.wid && rtIndex >= 0 && rtIndex < var399.hei && var399.collisions[var48 + (rtIndex) * var399.wid] & 512 != 0;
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
                                var var59: Bool;
                                if (!var57) {
                                    if (rtOwner0._level == null) {
                                        var453 = null;
                                    } else {
                                        var453 = rtOwner0._level.map;
                                    }
                                    var var455: Int = cast(rtLimit0, Int);
                                    var var458: Int = var48 + var364 * var453.wid;
                                    if (var458 >= var453.fastSpots.length) {
                                        var59 = false;
                                    } else {
                                        var463 = var453.fastSpots[var458];
                                        if (var463 != null && (var455 > 31 ? var463.high : var463.low) & 1 << var455 != 0) { var59 = true; } else { var59 = false; }
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var363 = false;
                                    break;
                                }
                                var var473: Int = var362 - var358;
                                var362 = var473;
                                if (var473 < 0) {
                                    var48 += var49;
                                    var362 += var355;
                                }
                            }
                        } else {
                            for (var480 in var129...(var29 + 1)) {
                                if (rtOwner0._level == null) {
                                    var482 = null;
                                } else {
                                    var482 = rtOwner0._level.map;
                                }
                                var var573: Bool;
                                if (!(var480 >= 0 && var480 < var482.wid && var48 >= 0 && var48 < var482.hei) || (var480 >= 0 && var480 < var482.wid && var48 >= 0 && var48 < var482.hei ? var482.collisions[var480 + var48 * var482.wid] & 1 != 0 : true) && var482.collisions[var480 + var48 * var482.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var518 = null;
                                        } else {
                                            var518 = rtOwner0._level.map;
                                        }
                                        if (var480 >= 0 && var480 < var518.wid && var48 >= 0 && var48 < var518.hei) {
                                            if (var518.collisions[var480 + var48 * var518.wid] & 8 != 0) {
                                                if (var518.hasColl(var480, var48 + 1)) {
                                                    var rtIndex = var48 - 1;
                                                    var573 = var480 >= 0 && var480 < var518.wid && rtIndex >= 0 && rtIndex < var518.hei && var518.collisions[var480 + (rtIndex) * var518.wid] & 512 != 0;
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
                                var var583: Bool;
                                if (!var573) {
                                    if (rtOwner0._level == null) {
                                        var575 = null;
                                    } else {
                                        var575 = rtOwner0._level.map;
                                    }
                                    var var577: Int = cast(rtLimit0, Int);
                                    var var580: Int = var480 + var48 * var575.wid;
                                    if (var580 >= var575.fastSpots.length) {
                                        var583 = false;
                                    } else {
                                        var586 = var575.fastSpots[var580];
                                        if (var586 != null && (var577 > 31 ? var586.high : var586.low) & 1 << var577 != 0) { var583 = true; } else { var583 = false; }
                                    }
                                } else {
                                    var583 = true;
                                }
                                if (!var583) {
                                    var363 = false;
                                    break;
                                }
                                var var596: Int = var362 - var358;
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
                    var var600: Int = var97;
                    var var601: Int = var108;
                    var var602: Int = var117;
                    var var603: Int = var128;
                    var var60: ((Int, Int) -> Bool) = (rtFlag0 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(var60(var97, var108) && var60(var117, var128))) {
                        var90 = false;
                    } else {
                        var var607: Int = var128 - var108;
                        var var608: Int = var117 - var97;
                        var var610: Int = (var607 < 0 ? -var607 : var607);
                        var var612: Int = (var608 < 0 ? -var608 : var608);
                        var var613: Bool = var610 > var612;
                        if (var613) {
                            var600 = var108;
                            var601 = var97;
                            var602 = var128;
                            var603 = var117;
                        }
                        if (var602 < var600) {
                            var var614: Int = var600;
                            var600 = var602;
                            var602 = var614;
                            var var615: Int = var601;
                            var601 = var603;
                            var603 = var615;
                        }
                        var var616: Int = var602 - var600;
                        var var617: Int = var603 - var601;
                        var var621T: Int = (var617 < 0 ? -var617 : var617);
                        var var621: Int = Math.floor(var621T);
                        var var625: Int = Math.floor(var616 / 2.0);
                        var var626: Int = var601;
                        var var627: Int = (var601 < var603 ? 1 : -1);
                        var var628: Bool = true;
                        if (var613) {
                            for (var632 in var600...(var602 + 1)) {
                                if (!var60(var626, var632)) {
                                    var628 = false;
                                    break;
                                }
                                var var635: Int = var625 - var621;
                                var625 = var635;
                                if (var635 < 0) {
                                    var626 += var627;
                                    var625 += var616;
                                }
                            }
                        } else {
                            for (var642 in var600...(var602 + 1)) {
                                if (!var60(var642, var626)) {
                                    var628 = false;
                                    break;
                                }
                                var var645: Int = var625 - var621;
                                var625 = var645;
                                if (var645 < 0) {
                                    var626 += var627;
                                    var625 += var616;
                                }
                            }
                        }
                        var90 = var628;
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
        super.postUpdate();
        {
            var icon2: h2d.Bitmap = this.icon;
            icon2.x = (this.cx + this.xr) * 24.0;
            icon2.y = (this.cy + this.yr) * 24.0 - 55.0;
        }
        this.icon.set_visible(this.visible);
        if (this.visible && Std.int(cast 0) > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if ((!this.visible || Std.int(cast 0) <= 0) && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
        if (!this.cd._hasSetF(624951296, 0.5 * this.cd.baseFps, false)) {
            var pText2: Text = this.pText;
            pText2.set_textColor(Std.int(cast 0) <= this._level.game.data.money ? cast(Text.COLORS.get("GO"), Int) : cast(Text.COLORS.get("LO"), Int));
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
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        var e: en.inter.ShopBooth;
        var e: en.inter.ShopBooth;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 65409) : Array<en.inter.ShopBooth>)) {
            e = e_it;
            var var106: Int;
            if (e._level == null) {
                var106 = -1;
            } else {
                var var36: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var var115: Int = (eCx >= 0 && eCx < var36.wid && eCy >= 0 && eCy < var36.hei ? var36.cellToRoom[eCx + eCy * var36.wid] : -1);
                var106 = var115;
            }
            var var120: Int;
            if (this._level == null) {
                var120 = -1;
            } else {
                var var122: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var var134: Int = (cx2 >= 0 && cx2 < var122.wid && cy2 >= 0 && cy2 < var122.hei ? var122.cellToRoom[cx2 + cy2 * var122.wid] : -1);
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
        var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        while (n > 0) {
            var var45: Room;
            if (this._level == null) {
                var45 = null;
            } else {
                var var149: LevelMap = (this._level == null ? null : this._level.map);
                var45 = var149.getRoomAt(this.cx, this.cy);
            }
            if (i >= var45.merchant.items.length) {
                break;
            }
            var var156: Room;
            if (this._level == null) {
                var156 = null;
            } else {
                var var158: LevelMap = (this._level == null ? null : this._level.map);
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
                var var208: Room;
                if (this._level == null) {
                    var208 = null;
                } else {
                    var var210: LevelMap = (this._level == null ? null : this._level.map);
                    var208 = var210.getRoomAt(this.cx, this.cy);
                }
                var208.merchant.items.splice(i, 1);
            } else {
                i++;
            }
        }
        this.remainUses--;
        var hasNext: Bool = false;
        var var222: Room;
        if (this._level == null) {
            var222 = null;
        } else {
            var var224: LevelMap = (this._level == null ? null : this._level.map);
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
}
