// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class LegendaryAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [14296, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var locked: Bool;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        for (z in lvl.getEntities(en.inter.ZDoor)) {
            if (z.get_pf() == super.get_pf() && z.cx + 1 >= this.cx && this.cx >= z.cx - 1) {
                var wantedDir: Int;
                wantedDir = (z.cx < this.cx ? 1 : -1);
                var pf: Platform;
                pf = super.get_pf();
                var cx2: Int;
                cx2 = this.cx;
                var n: Int = (wantedDir == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
                if (n > 3) {
                    this.cx += 3 * wantedDir;
                } else {
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    var cx3: Int;
                    cx3 = this.cx;
                    var n2: Int = (-wantedDir == -1 ? cx3 - pf2.left : pf2.left + pf2.wid - 1 - cx3);
                    if (n2 > 3) {
                        this.cx -= 3 * wantedDir;
                    }
                }
                break;
            }
        }
        this.hasGravity = false;
        this.activationPriority = 5.0;
        this.item = i;
        this.xr = 0.5;
        this.hei = 38.400000000000006;
        this.onScreenPadding = 720;
        this.locked = true;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var itemData: Data.Item;
        var flag: Bool;
        var flag2: Bool;
        var affix: Data.Affix;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomWalls: Null<Int>;
        if (this.item == null) {
            dpRoomWalls = Const.DP_ROOM_WALLS;
        } else {
            dpRoomWalls = Const.DP_ROOM_MAIN_BACK;
        }
        super.initSprite(assetsGameElements, "steleLegendary", 0.5, cast 1, dpRoomWalls, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        if (this.item != null) {
            super.createConfLight("LegendaryAltar").offY = -5.0;
        }
        if (this.item != null) {
            super.setGlowColor(16776036, 16746266, null, null);
            var itemKind: tool.InventItemKind = this.item.kind;
            var str: String;
            switch (itemKind) {
                case Weapon(var73):
                    str = var73;
                case Active(var74):
                    str = var74;
                case Talisman(var75):
                    str = var75;
                case BagItem(var76):
                    str = var76;
                case __D_Passive:
                    str = null;
                case Consumable(var78):
                    str = var78;
                case PreciousLoot(var79):
                    str = var79;
                case Meta(var80):
                    str = var80;
                case Perk(var81):
                    str = var81;
                case Skin(var82):
                    str = var82;
                case Head(var83):
                    str = var83;
                case Aspect(var84):
                    str = var84;
                case BossRushStatueUnlock(var85):
                    str = var85;
            }
            this.icon = Icon.createItemIcon(str, null);
            this.icon.setCenterRatio(0.5, 0.5);
            var item4: tool.InventItem = this.item;
            var itemData2: Data.Item = (item4.getItemData());
            if (itemData2.group != Data.Item_group.Melee && itemData2.group != Data.Item_group.Ranged && itemData2.group != Data.Item_group.Shield) {
                var item3: tool.InventItem = this.item;
                itemData = (item3.getItemData());
                flag = itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power;
            } else {
                flag = true;
            }
            if (!flag) {
                var item5: tool.InventItem = this.item;
                flag2 = item5.getItemData().group == Data.Item_group.Talisman;
            } else {
                flag2 = true;
            }
            if (flag2) {
                var bmp: h2d.Bitmap = null;
                if (this.item.hasAffix("QuadDamage")) {
                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectQuad"), null);
                } else {
                    if (this.item.hasAffix("DoubleDamage")) {
                        bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectDouble"), null);
                    } else {
                        if (this.item.hasAffix("Leech")) {
                            bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectleech"), null);
                        } else {
                            for (a in this.item.affixes) {
                                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                                affix = dataAffix.byId.get(a);
                                if (affix.group == Data.Affix_group.Advanced && !cast(affix.commonProps.isBadAffix, Bool)) {
                                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectStar"), null);
                                    break;
                                }
                            }
                        }
                    }
                }
                if (bmp != null) {
                    var bmpTile: h2d.Tile = bmp.tile;
                    bmpTile.dx = -Std.int(0.0 * bmpTile.width);
                    bmpTile.dy = -Std.int(bmpTile.height);
                    bmp.x = -11.0;
                    bmp.y = 11.0;
                    this.icon.addChild(bmp);
                }
            }
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        } else {
            super.setGlowColor(12648734, 6096448, null, null);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.item != null) {
            var enumParam: String;
            var item: h2d.Tile;
            var minimap: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    enumParam = var9;
                    item = Assets.getItem(var9);
                case Active(var18):
                    enumParam = var18;
                    item = Assets.getItem(var18);
                case Talisman(var20):
                    enumParam = var20;
                    item = Assets.getItem(var20);
                case BagItem(var22):
                    enumParam = var22;
                    item = Assets.getItem(var22);
                case __D_Passive:
                    item = null;
                case Consumable(var25):
                    enumParam = var25;
                    item = Assets.getItem(var25);
                case PreciousLoot(var27):
                    enumParam = var27;
                    item = Assets.getItem(var27);
                case Meta(var29):
                    enumParam = var29;
                    item = Assets.getItem(var29);
                case Perk(var31):
                    enumParam = var31;
                    item = Assets.getItem(var31);
                case Skin(var33):
                    enumParam = var33;
                    item = Assets.getItem(var33);
                case Head(var35):
                    enumParam = var35;
                    item = Assets.getItem(var35);
                case Aspect(var37):
                    enumParam = var37;
                    item = Assets.getItem(var37);
                case BossRushStatueUnlock(var39):
                    enumParam = var39;
                    item = Assets.getItem(var39);
            }
            minimap.track(this, null, null, null, null, item, null, this.item.getKindId());
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item != null && !this.locked) {
            var e: Tooltip = super.createLargeTip(null);
            e.set_uMaxWid(200.0);
            e.clampInScreen = true;
            var item: tool.InventItem = this.item;
            var sellValue: Null<Int> = (this.item.canBeSold(null) && !this._level.game.isScoring() ? this.item.getSellValue(null) : null);
            e.newItem(item, null, sellValue);
            this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
        }
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.hideCanBeEquippedHighlight();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            if (by._level != null) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var belowByCy: Int;
                    belowByCy = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, belowByCy)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var hasColl: Bool;
        if (flag) {
            var flag2: Bool = false;
            var n2: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap4.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
        var flag3: Bool;
        if (hasColl) {
            flag3 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
        } else {
            var byCx: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var byCenterCy: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (n2 != null) {
                var n7: Int;
                n7 = byCx;
                var n8: Int;
                n8 = byCenterCy;
                var n9: Int;
                n9 = cx;
                var n10: Int;
                n10 = centerCy;
                var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap6: LevelMap;
                var flag4: Bool;
                if (!(byCx >= 0 && byCx < levelMap5.wid && byCenterCy >= 0 && byCenterCy < levelMap5.hei) || levelMap5.hasColl(byCx, byCenterCy) && levelMap5.collisions[byCx + byCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag2) {
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
                        }
                        if (byCx >= 0 && byCx < levelMap6.wid && byCenterCy >= 0 && byCenterCy < levelMap6.hei) {
                            if (levelMap6.collisions[byCx + byCenterCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(byCx, byCenterCy + 1)) {
                                    var rtIndex = byCenterCy - 1;
                                    flag4 = byCx >= 0 && byCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[byCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = true;
                }
                var flag5: Bool;
                if (!flag4) {
                    var levelMap8: LevelMap = (by._level == null ? null : by._level.map);
                    var n11: Int;
                    n11 = cast(n2, Int);
                    var cellIdx: Int;
                    cellIdx = byCx + byCenterCy * levelMap8.wid;
                    if (cellIdx >= levelMap8.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap8.fastSpots[cellIdx];
                        if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag5 = true; } else { flag5 = false; }
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (flag5) {
                    var levelMap9: LevelMap = (by._level == null ? null : by._level.map);
                    var levelMap7: LevelMap;
                    var flag7: Bool;
                    if (!(cx >= 0 && cx < levelMap9.wid && centerCy >= 0 && centerCy < levelMap9.hei) || levelMap9.hasColl(cx, centerCy) && levelMap9.collisions[cx + centerCy * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (by._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = by._level.map;
                            }
                            if (cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) {
                                if (levelMap7.collisions[cx + centerCy * levelMap7.wid] & 8 != 0) {
                                    if (levelMap7.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag7 = cx >= 0 && cx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[cx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = false;
                        }
                    } else {
                        flag7 = true;
                    }
                    var flag8: Bool;
                    if (!flag7) {
                        var levelMap10: LevelMap = (by._level == null ? null : by._level.map);
                        var n13: Int;
                        n13 = cast(n2, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                    } else {
                        flag8 = true;
                    }
                    flag6 = !flag8;
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    flag3 = false;
                } else {
                    var diff: Int;
                    diff = centerCy - byCenterCy;
                    var diff2: Int;
                    diff2 = cx - byCx;
                    var absDiff: Int;
                    absDiff = (diff < 0 ? -diff : diff);
                    var absDiff2: Int;
                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                    var flag9: Bool;
                    flag9 = absDiff > absDiff2;
                    if (flag9) {
                        n7 = byCenterCy;
                        n8 = byCx;
                        n9 = centerCy;
                        n10 = cx;
                    }
                    if (n9 < n7) {
                        var n19: Int;
                        n19 = n7;
                        n7 = n9;
                        n9 = n19;
                        var n20: Int;
                        n20 = n8;
                        n8 = n10;
                        n10 = n20;
                    }
                    var diff3: Int;
                    diff3 = n9 - n7;
                    var diff4: Int;
                    diff4 = n10 - n8;
                    var absDiff4: Int;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    absDiff4 = Math.floor(absDiff3);
                    var n25: Int;
                    n25 = Math.floor(diff3 / 2.0);
                    var n26: Int;
                    n26 = n8;
                    var n27: Int;
                    n27 = (n8 < n10 ? 1 : -1);
                    var flag10: Bool;
                    flag10 = true;
                    if (flag9) {
                        var n28: Int;
                        for (i in n7...(n9 + 1)) {
                            var levelMap11: LevelMap = (by2._level == null ? null : by2._level.map);
                            var levelMap12: LevelMap;
                            var flag11: Bool;
                            if (!(n26 >= 0 && n26 < levelMap11.wid && i >= 0 && i < levelMap11.hei) || (n26 >= 0 && n26 < levelMap11.wid && i >= 0 && i < levelMap11.hei ? levelMap11.collisions[n26 + i * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[n26 + i * levelMap11.wid] & 4 == 0) {
                                if (flag2) {
                                    if (by2._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = by2._level.map;
                                    }
                                    if (n26 >= 0 && n26 < levelMap12.wid && i >= 0 && i < levelMap12.hei) {
                                        if (levelMap12.collisions[n26 + i * levelMap12.wid] & 8 != 0) {
                                            if (levelMap12.hasColl(n26, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag11 = n26 >= 0 && n26 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[n26 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag12: Bool;
                            if (!flag11) {
                                var levelMap13: LevelMap = (by2._level == null ? null : by2._level.map);
                                var n29: Int;
                                n29 = cast(n2, Int);
                                var wid4: Int;
                                var cellIdx: Int;
                                cellIdx = n26 + i * levelMap13.wid;
                                if (cellIdx >= levelMap13.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap13.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            if (!flag12) {
                                flag10 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n25 - absDiff4;
                            n25 = diff;
                            if (diff < 0) {
                                n26 += n27;
                                n25 += diff3;
                            }
                        }
                    } else {
                        var n32: Int;
                        for (i2 in n7...(n9 + 1)) {
                            var levelMap14: LevelMap = (by2._level == null ? null : by2._level.map);
                            var levelMap15: LevelMap;
                            var flag13: Bool;
                            if (!(i2 >= 0 && i2 < levelMap14.wid && n26 >= 0 && n26 < levelMap14.hei) || (i2 >= 0 && i2 < levelMap14.wid && n26 >= 0 && n26 < levelMap14.hei ? levelMap14.collisions[i2 + n26 * levelMap14.wid] & 1 != 0 : true) && levelMap14.collisions[i2 + n26 * levelMap14.wid] & 4 == 0) {
                                if (flag2) {
                                    if (by2._level == null) {
                                        levelMap15 = null;
                                    } else {
                                        levelMap15 = by2._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap15.wid && n26 >= 0 && n26 < levelMap15.hei) {
                                        if (levelMap15.collisions[i2 + n26 * levelMap15.wid] & 8 != 0) {
                                            if (levelMap15.hasColl(i2, n26 + 1)) {
                                                var rtIndex = n26 - 1;
                                                flag13 = i2 >= 0 && i2 < levelMap15.wid && rtIndex >= 0 && rtIndex < levelMap15.hei && levelMap15.collisions[i2 + (rtIndex) * levelMap15.wid] & 512 != 0;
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
                                var levelMap16: LevelMap = (by2._level == null ? null : by2._level.map);
                                var n33: Int;
                                n33 = cast(n2, Int);
                                var wid7: Int;
                                var cellIdx: Int;
                                cellIdx = i2 + n26 * levelMap16.wid;
                                if (cellIdx >= levelMap16.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap16.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (n33 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n33 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            if (!flag14) {
                                flag10 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n25 - absDiff4;
                            n25 = diff;
                            if (diff < 0) {
                                n26 += n27;
                                n25 += diff3;
                            }
                        }
                    }
                    flag3 = flag10;
                }
            } else {
                var n36: Int;
                n36 = byCx;
                var n37: Int;
                n37 = byCenterCy;
                var n38: Int;
                n38 = cx;
                var n39: Int;
                n39 = centerCy;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                    flag3 = false;
                } else {
                    var diff: Int;
                    diff = centerCy - byCenterCy;
                    var diff2: Int;
                    diff2 = cx - byCx;
                    var absDiff: Int;
                    absDiff = (diff < 0 ? -diff : diff);
                    var absDiff2: Int;
                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                    var flag15: Bool;
                    flag15 = absDiff > absDiff2;
                    if (flag15) {
                        n36 = byCenterCy;
                        n37 = byCx;
                        n38 = centerCy;
                        n39 = cx;
                    }
                    if (n38 < n36) {
                        var n44: Int;
                        n44 = n36;
                        n36 = n38;
                        n38 = n44;
                        var n45: Int;
                        n45 = n37;
                        n37 = n39;
                        n39 = n45;
                    }
                    var diff3: Int;
                    diff3 = n38 - n36;
                    var diff4: Int;
                    diff4 = n39 - n37;
                    var absDiff4: Int;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    absDiff4 = Math.floor(absDiff3);
                    var n50: Int;
                    n50 = Math.floor(diff3 / 2.0);
                    var n51: Int;
                    n51 = n37;
                    var n52: Int;
                    n52 = (n37 < n39 ? 1 : -1);
                    var flag16: Bool;
                    flag16 = true;
                    if (flag15) {
                        var n53: Int;
                        for (i3 in n36...(n38 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                flag16 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n50 - absDiff4;
                            n50 = diff;
                            if (diff < 0) {
                                n51 += n52;
                                n50 += diff3;
                            }
                        }
                    } else {
                        var n55: Int;
                        for (i4 in n36...(n38 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                flag16 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n50 - absDiff4;
                            n50 = diff;
                            if (diff < 0) {
                                n51 += n52;
                                n50 += diff3;
                            }
                        }
                    }
                    flag3 = flag16;
                }
            }
        }
        var levelMap17: LevelMap;
        if (!flag3) {
            if (this._level == null) {
                levelMap17 = null;
            } else {
                levelMap17 = this._level.map;
            }
        } else {
            return true;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        var collision: Int;
        if (cx3 >= 0 && cx3 < levelMap17.wid && cy3 >= 0 && cy3 < levelMap17.hei) {
            collision = levelMap17.collisions[cx3 + cy3 * levelMap17.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.item == null) {
            return;
        }
        if (this.locked) {
            super.popError(Lang.t._("Eliminez les ennemis proches d'abord"), null);
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_sell, cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var _createMoney: ((Int) -> Void) = (v) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(v), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                var v: Int = this.item.getSellValue(null);
                super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
                var stacks: Int = (v < 6 ? v : 6);
                var value: Float = v / stacks;
                var stack: Int = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
                while (v > 0) {
                    _createMoney(v < stack ? v : stack);
                    var diff: Int;
                    diff = v - stack;
                    v = diff;
                    if (diff <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.onPick();
            } else {
                super.popError(Lang.t._("Impossible de vendre cet objet."), null);
            }
        } else {
            if (!this.item.isUsefulFor(by)) {
                super.popError(Lang.t._("Pas utile pour l'instant"), null);
            } else {
                this.removeLargeTip(true);
                if (this.item.hasTag("Key")) {
                    this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_key, 0.5, null, null);
                }
                by.pickItem(this, this.item, null);
            }
        }
    }

    public function onPick(): Void {
        if (this.item == null) {
            return;
        }
        if (!this.item.hasTag("TierUpgrade")) {
            this._level.fx.itemAltarPicked(super.get_headX(), super.get_headY(), this.item, 16760576);
        }
        for (is in this._level.getEntities(en.inter.ItemAltar)) {
            var cellToRoom2: Int;
            if (this._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (is._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = (is._level == null ? null : is._level.map);
                var isCx: Int;
                isCx = is.cx;
                var isCy: Int;
                isCy = is.cy;
                var cellToRoom2: Int = (isCx >= 0 && isCx < levelMap2.wid && isCy >= 0 && isCy < levelMap2.hei ? levelMap2.cellToRoom[isCx + isCy * levelMap2.wid] : -1);
                cellToRoom = cellToRoom2;
            }
            if (cellToRoom2 == cellToRoom) {
                is.disable(false);
            }
        }
        super.setGlowColor(7405585, 0, null, null);
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
            this.icon = null;
        }
        this.setDepth(Const.DP_ROOM_WALLS);
        this.item = null;
        super.removeAllLights(false);
        this.minimapTracking();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var y: Float = super.get_headY() - 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
            icon3.y = y;
            this.icon.alpha = (this.locked ? 0.5 : 1.0);
        }
        if (this.item != null && !this.locked) {
            if (!this.cd.hasSetS("auraFx", 0.09, false)) {
                this._level.fx.itemTierAura(this.icon.x, this.icon.y, this.item);
            }
            if (!this.cd.hasSetS("fxAura", 0.03, false)) {
                this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
            }
        }
        if (this.locked && !this.cd.hasSetS("bubbleFx", 0.06, false)) {
            this._level.fx.legendaryAltarBubble(super.get_headX(), super.get_headY() - 8.0, 16641932, 24.0);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var canRecycle: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            canRecycle = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var user: User = (this._level == null ? null : this._level.game.user);
            canRecycle = user.itemMeta.canRecycle();
        }
        this.needsLongPress = canRecycle;
        var noSetS: Bool = this.item != null && !this.cd.hasSetS("lockCheck", 0.12, false);
        if (noSetS) {
            this.locked = false;
            var d2: Float = cast Const.value0("LegendaryAltarRange");
            d2 *= d2;
            for (e in this._level.getEntities(en.Mob)) {
                var flag2: Bool;
                if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && !e.elite && e._team == this._level.teamMob && !e.hidden) {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                        var centerY: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    flag2 = distSq <= d2;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.locked = true;
                    this._level.fx.legendaryAltarLink(super.get_headX(), super.get_headY() - 8.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, Math.random() * 0.2, 15695888, 2107752);
                    e.setAffectS(120, 0.4, 0.33, null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LegendaryAltar.__eclids;
    }
}
