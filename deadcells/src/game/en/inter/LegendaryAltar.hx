// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class LegendaryAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [14296, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var locked: Bool;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        for (z in (cast pr.Level.inlineL41(lvl.entitiesByClass, 3929) : Array<en.inter.ZDoor>)) {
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
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var flag2: Bool;
        var affix: Rows.AffixRow;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomWalls: Null<Int>;
        if (this.item == null) {
            dpRoomWalls = Const.DP_ROOM_WALLS;
        } else {
            dpRoomWalls = Const.DP_ROOM_MAIN_BACK;
        }
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "steleLegendary", 0.5, cast 1, dpRoomWalls, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
            var enumParam: String;
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam245):
                        enumParam = enumParam245;
                    case Active(enumParam246):
                        enumParam = enumParam246;
                    case Talisman(enumParam247):
                        enumParam = enumParam247;
                    case BagItem(enumParam248):
                        enumParam = enumParam248;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam249):
                        enumParam = enumParam249;
                    case PreciousLoot(enumParam250):
                        enumParam = enumParam250;
                    case Meta(enumParam251):
                        enumParam = enumParam251;
                    case Perk(enumParam252):
                        enumParam = enumParam252;
                    case Skin(enumParam253):
                        enumParam = enumParam253;
                    case Head(enumParam254):
                        enumParam = enumParam254;
                    case Aspect(enumParam255):
                        enumParam = enumParam255;
                    case BossRushStatueUnlock(enumParam256):
                        enumParam = enumParam256;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = (cast item4._itemData);
            if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item3.kind;
                    switch (kind3) {
                        case Weapon(enumParam257):
                            enumParam = enumParam257;
                        case Active(enumParam258):
                            enumParam = enumParam258;
                        case Talisman(enumParam259):
                            enumParam = enumParam259;
                        case BagItem(enumParam260):
                            enumParam = enumParam260;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam261):
                            enumParam = enumParam261;
                        case PreciousLoot(enumParam262):
                            enumParam = enumParam262;
                        case Meta(enumParam263):
                            enumParam = enumParam263;
                        case Perk(enumParam264):
                            enumParam = enumParam264;
                        case Skin(enumParam265):
                            enumParam = enumParam265;
                        case Head(enumParam266):
                            enumParam = enumParam266;
                        case Aspect(enumParam267):
                            enumParam = enumParam267;
                        case BossRushStatueUnlock(enumParam268):
                            enumParam = enumParam268;
                    }
                    item3._itemData = dataItem2.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
                flag = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                flag = true;
            }
            if (!flag) {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam269):
                            enumParam = enumParam269;
                        case Active(enumParam270):
                            enumParam = enumParam270;
                        case Talisman(enumParam271):
                            enumParam = enumParam271;
                        case BagItem(enumParam272):
                            enumParam = enumParam272;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam273):
                            enumParam = enumParam273;
                        case PreciousLoot(enumParam274):
                            enumParam = enumParam274;
                        case Meta(enumParam275):
                            enumParam = enumParam275;
                        case Perk(enumParam276):
                            enumParam = enumParam276;
                        case Skin(enumParam277):
                            enumParam = enumParam277;
                        case Head(enumParam278):
                            enumParam = enumParam278;
                        case Aspect(enumParam279):
                            enumParam = enumParam279;
                        case BossRushStatueUnlock(enumParam280):
                            enumParam = enumParam280;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                flag2 = item5._itemData.group == 7;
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
                                if (affix.group == 3 && !cast(affix.commonProps.isBadAffix, Bool)) {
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
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam61):
                    enumParam = enumParam61;
                case Active(enumParam62):
                    enumParam = enumParam62;
                case Talisman(enumParam63):
                    enumParam = enumParam63;
                case BagItem(enumParam64):
                    enumParam = enumParam64;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam65):
                    enumParam = enumParam65;
                case PreciousLoot(enumParam66):
                    enumParam = enumParam66;
                case Meta(enumParam67):
                    enumParam = enumParam67;
                case Perk(enumParam68):
                    enumParam = enumParam68;
                case Skin(enumParam69):
                    enumParam = enumParam69;
                case Head(enumParam70):
                    enumParam = enumParam70;
                case Aspect(enumParam71):
                    enumParam = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    enumParam = enumParam72;
            }
            minimap.track(this, null, null, null, null, item, null, enumParam);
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
                    var n: Int;
                    n = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, n)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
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
            var n3: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var n4: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var n5: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var n6: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (n2 != null) {
                var n7: Int;
                n7 = n3;
                var n8: Int;
                n8 = n4;
                var n9: Int;
                n9 = n5;
                var n10: Int;
                n10 = n6;
                var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap6: LevelMap;
                var flag4: Bool;
                if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                    if (flag2) {
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
                        }
                        if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                            if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n3, n4 + 1)) {
                                    var rtIndex = n4 - 1;
                                    flag4 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                    var n12: Int;
                    n12 = n3 + n4 * levelMap8.wid;
                    if (n12 >= levelMap8.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap8.fastSpots[n12];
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
                    if (!(n5 >= 0 && n5 < levelMap9.wid && n6 >= 0 && n6 < levelMap9.hei) || levelMap9.hasColl(n5, n6) && levelMap9.collisions[n5 + n6 * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (by._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = by._level.map;
                            }
                            if (n5 >= 0 && n5 < levelMap7.wid && n6 >= 0 && n6 < levelMap7.hei) {
                                if (levelMap7.collisions[n5 + n6 * levelMap7.wid] & 8 != 0) {
                                    if (levelMap7.hasColl(n5, n6 + 1)) {
                                        var rtIndex = n6 - 1;
                                        flag7 = n5 >= 0 && n5 < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[n5 + (rtIndex) * levelMap7.wid] & 512 != 0;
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
                        var n14: Int;
                        n14 = n5 + n6 * levelMap10.wid;
                        if (n14 >= levelMap10.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap10.fastSpots[n14];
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
                    var n15: Int;
                    n15 = n6 - n4;
                    var n16: Int;
                    n16 = n5 - n3;
                    var n17: Int;
                    n17 = (n15 < 0 ? -n15 : n15);
                    var n18: Int;
                    n18 = (n16 < 0 ? -n16 : n16);
                    var flag9: Bool;
                    flag9 = n17 > n18;
                    if (flag9) {
                        n7 = n4;
                        n8 = n3;
                        n9 = n6;
                        n10 = n5;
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
                    var n21: Int;
                    n21 = n9 - n7;
                    var n22: Int;
                    n22 = n10 - n8;
                    var n23: Int;
                    var n24: Int = (n22 < 0 ? -n22 : n22);
                    n23 = Math.floor(n24);
                    var n25: Int;
                    n25 = Math.floor(n21 / 2.0);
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
                                var n30: Int;
                                n30 = n26 + i * levelMap13.wid;
                                if (n30 >= levelMap13.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap13.fastSpots[n30];
                                    if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            if (!flag12) {
                                flag10 = false;
                                break;
                            }
                            var n31: Int;
                            n31 = n25 - n23;
                            n25 = n31;
                            if (n31 < 0) {
                                n26 += n27;
                                n25 += n21;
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
                                var n34: Int;
                                n34 = i2 + n26 * levelMap16.wid;
                                if (n34 >= levelMap16.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap16.fastSpots[n34];
                                    if (fastSpot4 != null && (n33 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n33 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            if (!flag14) {
                                flag10 = false;
                                break;
                            }
                            var n35: Int;
                            n35 = n25 - n23;
                            n25 = n35;
                            if (n35 < 0) {
                                n26 += n27;
                                n25 += n21;
                            }
                        }
                    }
                    flag3 = flag10;
                }
            } else {
                var n36: Int;
                n36 = n3;
                var n37: Int;
                n37 = n4;
                var n38: Int;
                n38 = n5;
                var n39: Int;
                n39 = n6;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                if (!(isPositionEmptyWithoutOneWay(n3, n4) && isPositionEmptyWithoutOneWay(n5, n6))) {
                    flag3 = false;
                } else {
                    var n40: Int;
                    n40 = n6 - n4;
                    var n41: Int;
                    n41 = n5 - n3;
                    var n42: Int;
                    n42 = (n40 < 0 ? -n40 : n40);
                    var n43: Int;
                    n43 = (n41 < 0 ? -n41 : n41);
                    var flag15: Bool;
                    flag15 = n42 > n43;
                    if (flag15) {
                        n36 = n4;
                        n37 = n3;
                        n38 = n6;
                        n39 = n5;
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
                    var n46: Int;
                    n46 = n38 - n36;
                    var n47: Int;
                    n47 = n39 - n37;
                    var n48: Int;
                    var n49: Int = (n47 < 0 ? -n47 : n47);
                    n48 = Math.floor(n49);
                    var n50: Int;
                    n50 = Math.floor(n46 / 2.0);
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
                            var n54: Int;
                            n54 = n50 - n48;
                            n50 = n54;
                            if (n54 < 0) {
                                n51 += n52;
                                n50 += n46;
                            }
                        }
                    } else {
                        var n55: Int;
                        for (i4 in n36...(n38 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                flag16 = false;
                                break;
                            }
                            var n56: Int;
                            n56 = n50 - n48;
                            n50 = n56;
                            if (n56 < 0) {
                                n51 += n52;
                                n50 += n46;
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
            super.popError(GetText.inlineL113(Lang.t, "Eliminez les ennemis proches d'abord", null), null);
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var _createMoney: ((Int) -> Void) = (this_) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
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
                    var n: Int;
                    n = v - stack;
                    v = n;
                    if (n <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.onPick();
            } else {
                super.popError(GetText.inlineL113(Lang.t, "Impossible de vendre cet objet.", null), null);
            }
        } else {
            if (!this.item.isUsefulFor(by)) {
                super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
            } else {
                this.removeLargeTip(true);
                if (this.item.hasTag("Key")) {
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_key.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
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
        for (is in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56468) : Array<en.inter.ItemAltar>)) {
            var n: Int;
            if (this._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (is._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (is._level == null ? null : is._level.map);
                var isCx: Int;
                isCx = is.cx;
                var isCy: Int;
                isCy = is.cy;
                var cellToRoom2: Int = (isCx >= 0 && isCx < levelMap2.wid && isCy >= 0 && isCy < levelMap2.hei ? levelMap2.cellToRoom[isCx + isCy * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2) {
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
            if (!this.cd._hasSetF(608174080, 0.09 * this.cd.baseFps, false)) {
                this._level.fx.itemTierAura(this.icon.x, this.icon.y, this.item);
            }
            if (!this.cd._hasSetF(610271232, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
            }
        }
        if (this.locked && !this.cd._hasSetF(612368384, 0.06 * this.cd.baseFps, false)) {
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
        var flag: Bool = this.item != null && !this.cd._hasSetF(614465536, 0.12 * this.cd.baseFps, false);
        if (flag) {
            this.locked = false;
            var d2: Float = cast 14;
            d2 *= d2;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                var flag2: Bool;
                if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && !e.elite && e._team == this._level.teamMob && !e.hidden) {
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var value2: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value3: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        value = value2 * value2 + value3 * value3;
                    }
                    flag2 = value <= d2;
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
