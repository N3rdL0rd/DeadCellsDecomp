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
        cd2.setF("initDelay", 0.5 * this.cd.baseFps, false);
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
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag3: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n5: Int;
        var n6: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag5: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        if (super.canBeActivated(by) && this.visible) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = by;
            var hasColl: Bool;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                if (by._level == null) {
                    levelMap = null;
                } else {
                    levelMap = by._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var byCx: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var byCenterCy: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n16: Int = byCx;
                    var n17: Int = byCenterCy;
                    var n18: Int = cx;
                    var n19: Int = centerCy;
                    if (by._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = by._level.map;
                    }
                    var flag2: Bool;
                    if (!(byCx >= 0 && byCx < levelMap2.wid && byCenterCy >= 0 && byCenterCy < levelMap2.hei) || levelMap2.hasColl(byCx, byCenterCy) && levelMap2.collisions[byCx + byCenterCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            if (byCx >= 0 && byCx < levelMap3.wid && byCenterCy >= 0 && byCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[byCx + byCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(byCx, byCenterCy + 1)) {
                                        var rtIndex = byCenterCy - 1;
                                        flag2 = byCx >= 0 && byCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[byCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag4: Bool;
                    if (!flag2) {
                        if (by._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = by._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var cellIdx: Int = byCx + byCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag8: Bool;
                    if (flag4) {
                        if (by._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = by._level.map;
                        }
                        var flag9: Bool;
                        if (!(cx >= 0 && cx < levelMap5.wid && centerCy >= 0 && centerCy < levelMap5.hei) || levelMap5.hasColl(cx, centerCy) && levelMap5.collisions[cx + centerCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (by._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = by._level.map;
                                }
                                if (cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) {
                                    if (levelMap6.collisions[cx + centerCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag9 = cx >= 0 && cx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag9 = true;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = false;
                            }
                        } else {
                            flag9 = true;
                        }
                        var flag10: Bool;
                        if (!flag9) {
                            if (by._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = by._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = cx + centerCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag10 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                            }
                        } else {
                            flag10 = true;
                        }
                        flag8 = !flag10;
                    } else {
                        flag8 = true;
                    }
                    if (flag8) {
                        flag = false;
                    } else {
                        var diff: Int = centerCy - byCenterCy;
                        var diff2: Int = cx - byCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag11: Bool = absDiff > absDiff2;
                        if (flag11) {
                            n16 = byCenterCy;
                            n17 = byCx;
                            n18 = centerCy;
                            n19 = cx;
                        }
                        if (n18 < n16) {
                            var n26: Int = n16;
                            n16 = n18;
                            n18 = n26;
                            var n27: Int = n17;
                            n17 = n19;
                            n19 = n27;
                        }
                        var diff3: Int = n18 - n16;
                        var diff4: Int = n19 - n17;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n31: Int = Math.floor(diff3 / 2.0);
                        var n7: Int = n17;
                        var n32: Int = (n17 < n19 ? 1 : -1);
                        var flag12: Bool = true;
                        if (flag11) {
                            for (i in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag6: Bool;
                                if (!(n7 >= 0 && n7 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n7 >= 0 && n7 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n7 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n7 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n7 >= 0 && n7 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n7 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n7, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag6 = n7 >= 0 && n7 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n7 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag6 = true;
                                                }
                                            } else {
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                                var flag7: Bool;
                                if (!flag6) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = n7 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                    }
                                } else {
                                    flag7 = true;
                                }
                                if (!flag7) {
                                    flag12 = false;
                                    break;
                                }
                                var diff: Int = n31 - absDiff4;
                                n31 = diff;
                                if (diff < 0) {
                                    n7 += n32;
                                    n31 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n7 >= 0 && n7 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n7 >= 0 && n7 < levelMap11.hei ? levelMap11.collisions[i2 + n7 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n7 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n7 >= 0 && n7 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n7 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n7 + 1)) {
                                                    var rtIndex = n7 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = i2 + n7 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag12 = false;
                                    break;
                                }
                                var diff: Int = n31 - absDiff4;
                                n31 = diff;
                                if (diff < 0) {
                                    n7 += n32;
                                    n31 += diff3;
                                }
                            }
                        }
                        flag = flag12;
                    }
                } else {
                    var n37: Int = byCx;
                    var n38: Int = byCenterCy;
                    var n39: Int = cx;
                    var n40: Int = centerCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                        flag = false;
                    } else {
                        var diff: Int = centerCy - byCenterCy;
                        var diff2: Int = cx - byCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n37 = byCenterCy;
                            n38 = byCx;
                            n39 = centerCy;
                            n40 = cx;
                        }
                        if (n39 < n37) {
                            var n45: Int = n37;
                            n37 = n39;
                            n39 = n45;
                            var n46: Int = n38;
                            n38 = n40;
                            n40 = n46;
                        }
                        var diff3: Int = n39 - n37;
                        var diff4: Int = n40 - n38;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n50: Int = Math.floor(diff3 / 2.0);
                        var n51: Int = n38;
                        var n52: Int = (n38 < n40 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int = n50 - absDiff4;
                                n50 = diff;
                                if (diff < 0) {
                                    n51 += n52;
                                    n50 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int = n50 - absDiff4;
                                n50 = diff;
                                if (diff < 0) {
                                    n51 += n52;
                                    n50 += diff3;
                                }
                            }
                        }
                        flag = flag16;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            return !this.cd.has("initDelay");
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 30;
        e.pos = Position.Top;
        e.activate(Lang.t.get("Renouveler la boutique",null), null, true);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        {
            var icon: h2d.Bitmap = this.icon;
            icon.x = (this.cx + this.xr) * 24.0;
            icon.y = (this.cy + this.yr) * 24.0 - 55.0;
        }
        this.icon.set_visible(this.visible);
        if (this.visible && Std.int(cast 0) > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if ((!this.visible || Std.int(cast 0) <= 0) && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
        if (!this.cd.hasSetF("colorUpdate", 0.5 * this.cd.baseFps, false)) {
            var pText: Text = this.pText;
            pText.set_textColor(Std.int(cast 0) <= this._level.game.data.money ? cast(Text.COLORS.get("GO"), Int) : cast(Text.COLORS.get("LO"), Int));
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: h2d.Bitmap = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(this.visible && !this.isOutOfGame);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!lp) {
            super.popError(Lang.t.get("Maintenez pour renouveler la boutique",null), null);
            return;
        }
        if (this._level.game.data.money < Std.int(cast 0)) {
            super.popError(Lang.t.get("Pas assez d'or !",null), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
            return;
        }
        if (Std.int(cast 0) > 0) {
            by.substractMoney(Std.int(cast 0));
            var n2: Int = Std.int(cast 0);
            by.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: n2 }), 16744448);
        }
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_sell, cast 1, null, null);
        var e: en.inter.ShopBooth;
        var e: en.inter.ShopBooth;
        for (e2 in (cast this._level.entitiesByClass.get(65409) : Array<en.inter.ShopBooth>)) {
            e = e2;
            var n3: Int;
            if (e._level == null) {
                n3 = -1;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n3 = cellToRoom;
            }
            var n4: Int;
            if (this._level == null) {
                n4 = -1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n4 = cellToRoom2;
            }
            if (n3 == n4) {
                e.destroy();
            }
        }
        var x: Int = this.boothX;
        var n: Int = Std.int(cast 3);
        var i: Int = 0;
        var rerollAffixCount: Int = Std.int(cast 4) + 1 - this.remainUses;
        var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        while (n > 0) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap3.getRoomAt(this.cx, this.cy);
            }
            if (i >= roomAt.merchant.items.length) {
                break;
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            mi = roomAt2.merchant.items[i];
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
                var text: String = Lang.t.get("+::n:: {iconCoin@img}",{ _n: priceDiff });
                e.popText(text, 16711680);
                var fx2: Fx = this._level.fx;
                var eCx2: Int = e.cx;
                var eCx3: Float = e.cx;
                var eXr: Float = e.xr;
                var value: Float = eCx3 + e.xr;
                var eCy2: Int = e.cy;
                var eCy3: Float = e.cy;
                var eYr: Float = e.yr;
                var value2: Float = eCy3 + e.yr;
                var eHei: Float = e.hei;
                fx2.shopReroll(value * 24.0, value2 * 24.0 - e.hei * 0.5, 16754176);
                x += Std.int(cast 3);
                n--;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
                }
                roomAt3.merchant.items.splice(i, 1);
            } else {
                i++;
            }
        }
        this.remainUses--;
        var hasNext: Bool = false;
        var roomAt4: Room;
        if (this._level == null) {
            roomAt4 = null;
        } else {
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            roomAt4 = levelMap6.getRoomAt(this.cx, this.cy);
        }
        for (mi in roomAt4.merchant.items) {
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
